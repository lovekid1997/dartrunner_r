//! One class with `@JsonSerializable`. Ported from
//! `lib/src/generator_helper.dart`, `helper_core.dart` and `mergeConfig` of
//! `utils.dart`.

use std::cell::RefCell;

use anyhow::{Context, Result, bail};
use dartr_ast::{ParameterKind, to_source::to_source};
use dartr_element::{
    ConstructorElement, Ctx, EId, ElementId, FormalParameterElement, InterfaceElement, TypeId,
};
use dartr_link::{dump, outline};
use dartr_typesystem::{TypeExt, lookup};
use drr_core::constants::{Constants, Value, peek, peek_string};

use crate::config::{ClassConfig, Options, flags};
use crate::fields::{Field, Key};
use crate::literal::{escape, non_private};
use crate::types::Types;
use crate::{Version, enums, meta};

pub struct Class<'c, 'a> {
    pub constants: &'c Constants<'a>,
    pub types: Types<'c, 'c>,
    pub element: EId<InterfaceElement>,
    pub name: String,
    pub config: ClassConfig,
    /// The name of the constructor for `fromJson`.
    constructor: String,
    /// The defaults of its parameters.
    param_defaults: Vec<(String, String)>,
    /// `converters` of the annotation.
    pub converters: Vec<Value>,
    /// Top level members that type helpers need.
    members: RefCell<Vec<String>>,
}

/// `mergeConfig` without the parts that come from the constructor.
pub fn merge_config(
    version: Version,
    base: ClassConfig,
    annotation: &Value,
) -> Result<ClassConfig> {
    let mut config = base;
    for (_, name, field) in flags(version) {
        if let Some(value) = peek(annotation, name) {
            *field(&mut config) = value
                .to_bool_value()
                .with_context(|| format!("`{name}` is not a bool"))?;
        }
    }
    if let Some(rename) = enums::rename(annotation)? {
        config.field_rename = rename;
    }
    Ok(config)
}

/// The constructor with [name], or the unnamed one for an empty name.
fn constructor_by_name(
    ctx: &Ctx<'_>,
    class: EId<InterfaceElement>,
    name: &str,
) -> Option<EId<ConstructorElement>> {
    ctx.interface(class).constructors.iter().copied().find(|c| {
        let found = match ctx.element_name(c.raw()) {
            None | Some("new") => "",
            Some(found) => found,
        };
        found == name
    })
}

/// `ParameterElement.defaultValueCode`.
fn default_code(ctx: &Ctx<'_>, parameter: EId<FormalParameterElement>) -> Result<Option<String>> {
    let Some(initializer) = dump::constant_initializer2(ctx, parameter.raw()) else {
        if parameter.raw().tag() == dartr_element::Tag::SuperFormalParameter
            && !ctx.get(parameter).kind.is_required()
            && let Some(inherited) = outline::super_constructor_parameter(ctx, parameter)
        {
            return default_code(ctx, inherited);
        }
        return Ok(None);
    };
    let ast = ctx
        .store(initializer.fragment.store())
        .const_ast
        .try_get()
        .context("a default value has no syntax tree")?
        .ast();
    Ok(Some(to_source(ast, initializer.expression.0)))
}

pub struct Parameter {
    pub name: String,
    pub ty: TypeId,
    pub kind: ParameterKind,
}

pub fn parameters(ctx: &Ctx<'_>, executable: ElementId) -> Vec<Parameter> {
    let Some(executable) = executable.cast::<dartr_element::ExecutableElement>() else {
        return Vec::new();
    };
    ctx.executable(executable)
        .formal_params
        .iter()
        .map(|&p| Parameter {
            name: ctx.element_name(p.raw()).unwrap_or_default().to_owned(),
            ty: dump::formal_parameter_type(ctx, p),
            kind: ctx.get(p).kind,
        })
        .collect()
}

impl<'c> Class<'c, '_> {
    fn new<'a>(
        constants: &'c Constants<'a>,
        ctx: &'c Ctx<'c>,
        version: Version,
        defaults: &Options,
        element: EId<InterfaceElement>,
    ) -> Result<Class<'c, 'a>> {
        let types = Types { ctx, version };
        let name = types.name(element.raw()).to_owned();
        let annotation = meta::first(
            constants,
            element.raw(),
            "json_serializable",
            "JsonSerializable",
        )?
        .context("@JsonSerializable has no value")?;
        let config = merge_config(version, defaults.class, &annotation)?;
        let constructor = peek_string(&annotation, "constructor")?
            .unwrap_or_else(|| defaults.constructor.clone());
        let mut param_defaults = Vec::new();
        if let Some(found) = constructor_by_name(ctx, element, &constructor) {
            for &parameter in &ctx.get(found).formal_params {
                if let Some(code) = default_code(ctx, parameter)? {
                    let name = types.name(parameter.raw()).to_owned();
                    param_defaults.push((name, code));
                }
            }
        }
        let converters = peek(&annotation, "converters")
            .and_then(|v| v.to_list_value())
            .map(<[Value]>::to_vec)
            .unwrap_or_default();
        Ok(Class {
            constants,
            types,
            element,
            name,
            config,
            constructor,
            param_defaults,
            converters,
            members: RefCell::default(),
        })
    }

    pub fn param_default(&self, name: &str) -> Option<String> {
        let found = self.param_defaults.iter().find(|d| d.0 == name);
        found.map(|d| d.1.clone())
    }

    pub fn add_member(&self, member: String) {
        self.members.borrow_mut().push(member);
    }

    /// `_$Name`.
    pub fn prefix(&self) -> String {
        format!("_${}", non_private(&self.name))
    }

    /// `genericClassArguments`.
    pub fn type_arguments(&self, with_bounds: bool) -> Result<String> {
        let ctx = self.types.ctx;
        let parameters = &ctx.interface(self.element).type_params;
        if parameters.is_empty() {
            return Ok(String::new());
        }
        let mut out = Vec::new();
        for &p in parameters {
            let name = self.types.name(p.raw()).to_owned();
            out.push(match ctx.type_parameter_bound(p) {
                Some(bound) if with_bounds => {
                    format!("{name} extends {}", self.types.code(bound)?)
                }
                _ => name,
            });
        }
        Ok(format!("<{}>", out.join(", ")))
    }

    pub fn type_parameter_names(&self) -> Vec<String> {
        let parameters = &self.types.ctx.interface(self.element).type_params;
        parameters
            .iter()
            .map(|p| self.types.name(p.raw()).to_owned())
            .collect()
    }

    pub fn has_setter(&self, name: &str) -> bool {
        let ctx = self.types.ctx;
        let library = ctx.element_data(self.element.raw()).and_then(|d| d.library);
        library.is_some_and(|library| {
            lookup::look_up_setter(ctx, self.element.upcast(), name, library).is_some()
        })
    }

    /// `constructorByName`.
    pub fn constructor(&self) -> Result<EId<ConstructorElement>> {
        let name = &self.constructor;
        constructor_by_name(self.types.ctx, self.element, name).with_context(|| {
            if name.is_empty() {
                format!("The class `{}` has no default constructor.", self.name)
            } else {
                format!(
                    "The class `{}` does not have a constructor with the name `{name}`.",
                    self.name
                )
            }
        })
    }

    pub fn constructor_suffix(&self) -> String {
        match self.constructor.as_str() {
            "" => String::new(),
            name => format!(".{name}"),
        }
    }

    pub fn safe_name(&self, key: &Key) -> String {
        escape(&key.name)
    }

    /// `GeneratorHelper.generate`.
    fn generate(&self) -> Result<Vec<String>> {
        let sorted = self.sorted_fields()?;
        // `includeFromJson` and `includeToJson` are new in 6.6.0.
        let can_include = self.types.version >= Version::V6_6_0;
        let mut accessible: Vec<(Field, Key)> = Vec::new();
        let mut unavailable: Vec<(String, &str)> = Vec::new();
        for field in &sorted {
            let key = self.key(field)?;
            let included = can_include && key.include_from_json == Some(true);
            let reason = if field.name.starts_with('_') && !included {
                "It is assigned to a private field."
            } else if field.getter(self.types.ctx).is_none() {
                "Setter-only properties are not supported."
            } else if key.include_from_json == Some(false) {
                "It is assigned to a field not meant to be used in fromJson."
            } else {
                accessible.push((field.clone(), key));
                continue;
            };
            unavailable.push((field.name.clone(), reason));
        }

        let mut out = Vec::new();
        let mut used = accessible.clone();
        if self.config.create_factory {
            let (factory, names) = self.factory(&accessible, &unavailable)?;
            out.push(factory);
            used.retain(|(f, _)| names.contains(&f.name));
            // `includeToJson: true` brings a field back.
            for field in &sorted {
                let key = self.key(field)?;
                let included = can_include && key.include_to_json == Some(true);
                if included && !used.iter().any(|(f, _)| f.id == field.id) {
                    used.push((field.clone(), key));
                }
            }
            used.sort_by_key(|(f, _)| sorted.iter().position(|s| s.id == f.id));
        }
        used.retain(|(_, key)| {
            // 6.6.0 looks at the wrong option here.
            let excluded = if self.types.version == Version::V6_6_0 {
                key.include_from_json
            } else {
                key.include_to_json
            };
            excluded != Some(false)
        });
        for (i, (_, key)) in used.iter().enumerate() {
            if used[..i].iter().any(|(_, other)| other.name == key.name) {
                bail!(
                    "More than one field has the JSON key for name \"{}\".",
                    key.name
                );
            }
        }

        if self.config.create_field_map {
            out.push(self.field_map(&used));
        }
        if self.config.create_json_keys {
            out.push(self.json_keys(&used));
        }
        if self.config.create_per_field_to_json {
            out.push(self.per_field_to_json(&used)?);
        }
        if self.config.create_to_json {
            out.push(self.to_json(&used)?);
        }
        out.extend(self.members.take());
        Ok(out)
    }
}

pub fn generate(
    constants: &Constants<'_>,
    version: Version,
    defaults: &Options,
    element: EId<InterfaceElement>,
) -> Result<Vec<String>> {
    let ctx = constants.ctx();
    Class::new(constants, &ctx, version, defaults, element)?.generate()
}
