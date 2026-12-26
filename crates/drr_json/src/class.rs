//! One class with `@JsonSerializable`. Ported from
//! `lib/src/generator_helper.dart`, `helper_core.dart` and `mergeConfig` of
//! `utils.dart`.

use std::cell::RefCell;

use anyhow::{Context, Result, bail};
use dartr_ast::{ParameterKind, RecordLiteral, RecordLiteralNamedField};
use dartr_constant::InstanceState;
use dartr_element::{
    ConstructorElement, Ctx, EId, ElementId, FormalParameterElement, InterfaceElement, TypeId,
    TypeKind,
};
use dartr_link::dump;
use dartr_link::outline::super_constructor_parameter;
use dartr_typesystem::{TypeExt, lookup};
use drr_core::constants::{Constants, Value, peek, peek_string};
use drr_core::element::default_value_code;

use crate::config::{ClassConfig, Options, flags};
use crate::fields::{Field, Key};
use crate::literal::{Literal, escape, non_private};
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
    /// `ctorParams`.
    pub params: Vec<EId<FormalParameterElement>>,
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
    // As `getNamedConstructor`.
    let name = if name == "new" { "" } else { name };
    ctx.interface(class).constructors.iter().copied().find(|c| {
        let found = match ctx.element_name(c.raw()) {
            None | Some("new") => "",
            Some(found) => found,
        };
        found == name
    })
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
    /// [class], from its annotation. Without one, `None`.
    pub fn annotated<'a>(
        constants: &'c Constants<'a>,
        ctx: &'c Ctx<'c>,
        version: Version,
        defaults: &Options,
        element: EId<InterfaceElement>,
    ) -> Result<Option<Class<'c, 'a>>> {
        let annotation = meta::first(
            constants,
            element.raw(),
            "json_serializable",
            "JsonSerializable",
        )?;
        let Some(annotation) = annotation else {
            return Ok(None);
        };
        let config = merge_config(version, defaults.class, &annotation)?;
        let constructor = peek_string(&annotation, "constructor")?
            .unwrap_or_else(|| defaults.constructor.clone());
        let converters = peek(&annotation, "converters")
            .and_then(|v| v.to_list_value())
            .map(<[Value]>::to_vec)
            .unwrap_or_default();
        let options = Options {
            class: config,
            constructor,
            ..*defaults
        };
        let mut class = Class::with_config(constants, ctx, version, options, element)?;
        class.converters = converters;
        Ok(Some(class))
    }

    pub fn with_config<'a>(
        constants: &'c Constants<'a>,
        ctx: &'c Ctx<'c>,
        version: Version,
        options: Options,
        element: EId<InterfaceElement>,
    ) -> Result<Class<'c, 'a>> {
        let types = Types {
            ctx,
            version,
            library: ctx.element_data(element.raw()).and_then(|d| d.library),
        };
        let name = types.name(element.raw()).to_owned();
        let constructor = options.constructor.clone();
        let mut params = Vec::new();
        let mut param_defaults = Vec::new();
        if let Some(found) = constructor_by_name(ctx, element, &constructor) {
            params.clone_from(&ctx.get(found).formal_params);
            for &parameter in &params {
                if let Some(mut code) = default_value_code(ctx, parameter, options.old_analyzer)? {
                    code = record_default(constants, types, &options, parameter, code)?;
                    let name = types.name(parameter.raw()).to_owned();
                    param_defaults.push((name, code));
                }
            }
        }
        Ok(Class {
            constants,
            types,
            element,
            name,
            config: options.class,
            constructor,
            params,
            param_defaults,
            converters: Vec::new(),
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

        // The fields with `includeToJson: true` and a getter.
        let mut explicit: Vec<(Field, Key)> = Vec::new();
        for field in &sorted {
            let key = self.key(field)?;
            let included = can_include && key.include_to_json == Some(true);
            if included && (!self.types.is_6_15() || field.getter(self.types.ctx).is_some()) {
                explicit.push((field.clone(), key));
            }
        }

        let mut out = Vec::new();
        let mut used = accessible.clone();
        if self.config.create_factory {
            let allowed: &[(Field, Key)] = if self.types.is_6_15() && self.config.create_to_json {
                &explicit
            } else {
                &[]
            };
            let (factory, names) = self.factory(&accessible, &unavailable, allowed)?;
            out.push(factory);
            used.retain(|(f, _)| names.contains(&f.name));
            // 6.15.0 and 6.15.1 also check before fields are dropped.
            if self.types.version == Version::V6_15_0 {
                check_duplicates(&used)?;
            }
        }
        // `includeToJson: true` brings a field back; before 6.15.0 only
        // with a factory.
        if self.config.create_factory || self.types.is_6_15() {
            for (field, key) in explicit {
                if !used.iter().any(|(f, _)| f.id == field.id) {
                    used.push((field, key));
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
        check_duplicates(&used)?;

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
        if self.config.create_json_schema {
            out.push(self.json_schema()?);
        }
        out.extend(self.members.take());
        Ok(out)
    }
}

fn check_duplicates(fields: &[(Field, Key)]) -> Result<()> {
    for (i, (_, key)) in fields.iter().enumerate() {
        if fields[..i].iter().any(|(_, other)| other.name == key.name) {
            bail!(
                "More than one field has the JSON key for name \"{}\".",
                key.name
            );
        }
    }
    Ok(())
}

/// The record literals of a default value that `toSource` of dartr does not
/// write as new analyzers do.
#[derive(Default)]
struct Records {
    /// The whole value is a `const` record.
    is_const: bool,
    /// A record inside of it is `const`.
    has_const_inside: bool,
    /// One has a single positional field.
    has_single: bool,
}

fn records_of(ctx: &Ctx<'_>, parameter: EId<FormalParameterElement>) -> Records {
    let Some(initializer) = dump::constant_initializer2(ctx, parameter.raw()) else {
        let inherited = super_constructor_parameter(ctx, parameter);
        return inherited.map_or_else(Records::default, |p| records_of(ctx, p));
    };
    let Some(ast) = ctx.store(initializer.fragment.store()).const_ast.try_get() else {
        return Records::default();
    };
    let ast = ast.ast();
    let top = initializer.expression.0;
    let is_const = |node| {
        ast.cast::<RecordLiteral>(node)
            .is_some_and(|r| ast[r].const_keyword.is_some())
    };
    let is_single = |node| {
        ast.cast::<RecordLiteral>(node).is_some_and(|r| {
            let fields = ast.list(ast[r].fields);
            fields.len() == 1 && !ast.is::<RecordLiteralNamedField>(fields[0])
        })
    };
    let mut out = Records {
        is_const: is_const(top),
        has_const_inside: false,
        has_single: is_single(top),
    };
    let mut nodes = ast.children(top);
    while let Some(node) = nodes.pop() {
        out.has_const_inside |= is_const(node);
        out.has_single |= is_single(node);
        nodes.extend(ast.children(node));
    }
    out
}

/// The code of a default value with records. Since 6.15.0
/// (`_ctorParamDefault`), one with a record of one positional field is written
/// from its value.
fn record_default(
    constants: &Constants<'_>,
    types: Types<'_, '_>,
    options: &Options,
    parameter: EId<FormalParameterElement>,
    code: String,
) -> Result<String> {
    let records = records_of(types.ctx, parameter);
    let is_const = options.record_const && records.is_const || code.starts_with("const ");
    let formatted = constants
        .value_of(parameter.raw())
        .filter(|value| {
            let ty = dump::formal_parameter_type(types.ctx, parameter);
            types.is_6_15() && has_single_record(types, Some(ty), Some(value))
        })
        .and_then(|value| format_value(types, &value));
    let out = match formatted {
        Some(formatted) => formatted,
        None if options.record_const && records.has_const_inside => {
            bail!("a `const` record inside of a default value is not supported")
        }
        None if options.record_comma && records.has_single => {
            bail!("a record with one field in a default value is not supported")
        }
        None => code,
    };
    Ok(if is_const && !out.starts_with("const ") {
        format!("const {out}")
    } else {
        out
    })
}

/// `_containsSinglePositionalRecord`.
fn has_single_record(types: Types<'_, '_>, ty: Option<TypeId>, value: Option<&Value>) -> bool {
    let ctx = types.ctx;
    if let Some(ty) = ty {
        match *ctx.ty(ty) {
            TypeKind::Record {
                positional, named, ..
            } => {
                let positional = ctx.list(positional).to_vec();
                let named = ctx.list(named).iter().map(|f| f.ty).collect::<Vec<_>>();
                if positional.len() == 1 && named.is_empty() {
                    return true;
                }
                let mut fields = positional.into_iter().chain(named);
                if fields.any(|f| has_single_record(types, Some(f), None)) {
                    return true;
                }
            }
            TypeKind::Interface { .. } => {
                let mut args = types.args(ty).into_iter();
                if args.any(|a| has_single_record(types, Some(a), None)) {
                    return true;
                }
            }
            _ => {}
        }
    }
    let Some(value) = value.filter(|v| !v.is_null()) else {
        return false;
    };
    let any = |values: Vec<&Value>| {
        let mut values = values.into_iter();
        values.any(|v| has_single_record(types, Some(v.ty), Some(v)))
    };
    if let InstanceState::Record(record) = &value.state {
        if record.positional_fields.len() == 1 && record.named_fields.is_empty() {
            return true;
        }
        let values = record.positional_fields.iter();
        return any(values.chain(record.named_fields.values()).collect());
    }
    if let Some(list) = value.to_list_value() {
        return any(list.iter().collect());
    }
    if let Some(set) = value.to_set_value() {
        return any(set.iter().collect());
    }
    value
        .to_map_value()
        .is_some_and(|map| any(map.iter().flat_map(|(k, v)| [k, v]).collect()))
}

/// `_formatConstantValueWithRecords`.
fn format_value(types: Types<'_, '_>, value: &Value) -> Option<String> {
    let ctx = types.ctx;
    if value.is_null() {
        return Some("null".to_owned());
    }
    let literal = match &value.state {
        InstanceState::Bool(_) => value.to_bool_value().map(Literal::Bool),
        InstanceState::Int(_) => value.to_int_value().map(Literal::Int),
        InstanceState::Double(_) => value.to_double_value().map(Literal::Double),
        InstanceState::String(_) => {
            (value.to_string_value()).map(|s| Literal::String(s.to_owned()))
        }
        _ => None,
    };
    if let Some(literal) = literal {
        return literal.to_dart().ok();
    }
    let join = |values: Vec<&Value>| -> Option<Vec<String>> {
        values.into_iter().map(|v| format_value(types, v)).collect()
    };
    if types.is_enum(value.ty) {
        let class = drr_core::element::interface_of(ctx, value.ty)?;
        let index = usize::try_from(peek(value, "index")?.to_int_value()?).ok()?;
        let constant = enums::constants_of(ctx, class).into_iter().nth(index)?;
        return Some(format!(
            "{}.{}",
            types.name(class.raw()),
            types.name(constant.raw())
        ));
    }
    if let InstanceState::Record(record) = &value.state {
        let mut parts = join(record.positional_fields.iter().collect())?;
        for (name, value) in &record.named_fields {
            parts.push(format!("{name}: {}", format_value(types, value)?));
        }
        let single = record.positional_fields.len() == 1 && record.named_fields.is_empty();
        let comma = if single { "," } else { "" };
        return Some(format!("({}{comma})", parts.join(", ")));
    }
    if let Some(list) = value.to_list_value() {
        return Some(format!("[{}]", join(list.iter().collect())?.join(", ")));
    }
    if let Some(set) = value.to_set_value() {
        return Some(format!("{{{}}}", join(set.iter().collect())?.join(", ")));
    }
    let map = value.to_map_value()?;
    let entries = map
        .iter()
        .map(|(k, v)| {
            Some(format!(
                "{}: {}",
                format_value(types, k)?,
                format_value(types, v)?
            ))
        })
        .collect::<Option<Vec<_>>>()?;
    Some(format!("{{{}}}", entries.join(", ")))
}

pub fn generate(
    constants: &Constants<'_>,
    version: Version,
    defaults: &Options,
    element: EId<InterfaceElement>,
) -> Result<Vec<String>> {
    let ctx = constants.ctx();
    Class::annotated(constants, &ctx, version, defaults, element)?
        .context("@JsonSerializable has no value")?
        .generate()
}
