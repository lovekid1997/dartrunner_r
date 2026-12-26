//! Ported from `lib/src/type_helpers/json_converter_helper.dart` and
//! `reviveInstance` of source_gen.

use anyhow::{Context, Result, bail};
use dartr_constant::InstanceState;
use dartr_element::{Ctx, ElementId, Tag, TypeId};
use dartr_link::dump;
use dartr_typesystem::TypeExt;
use drr_core::constants::Value;
use drr_core::element::{interface_of, is_named};

use crate::Version;
use crate::helpers::Helper;
use crate::meta;
use crate::types::{Code, if_null};

const JSON_CONVERTER: &str = "package:json_annotation/src/json_converter.dart";

pub struct Converter {
    /// The expression of the instance.
    access: String,
    pub json_type: TypeId,
    field_type: TypeId,
    is_generic: bool,
}

/// A converter whose types fit.
struct Match {
    /// The element of the annotation; `None` for `converters`.
    element: Option<ElementId>,
    value: Value,
    field_type: TypeId,
    json_type: TypeId,
    /// The type argument of a generic converter.
    type_argument: Option<String>,
}

impl Helper<'_, '_, '_> {
    /// `_compatibleMatch`.
    fn compatible(
        &self,
        target: TypeId,
        element: Option<ElementId>,
        value: &Value,
    ) -> Result<Option<Match>> {
        let types = self.class.types;
        let ctx = types.ctx;
        let Some(class) = interface_of(ctx, value.ty) else {
            return Ok(None);
        };
        if class.raw().tag() != Tag::Class {
            bail!("json_serializable fails for an enum value as an annotation");
        }
        let this = dump::this_type(ctx, class);
        let supertype = ctx.all_supertypes(this).into_iter().find(|&s| {
            interface_of(ctx, s)
                .is_some_and(|c| is_named(ctx, c.raw(), JSON_CONVERTER, "JsonConverter"))
        });
        let Some([field_type, json_type]) = supertype
            .map(|s| types.args(s))
            .as_deref()
            .and_then(|args| <[TypeId; 2]>::try_from(args).ok())
        else {
            return Ok(None);
        };
        let mut found = Match {
            element,
            value: value.clone(),
            field_type,
            json_type,
            type_argument: None,
        };
        if ctx.dart_eq(field_type, target) || ctx.dart_eq(field_type, types.non_null(target)) {
            return Ok(Some(found));
        }
        if let (Some(_), Some(parameter)) = (
            types.type_parameter(field_type),
            types.type_parameter(target),
        ) {
            let count = ctx.interface(class).type_params.len();
            if count > 1 {
                bail!(
                    "`JsonConverter` implementations can have no more than one type argument. \
                     `{}` has {count}.",
                    types.name(class.raw())
                );
            }
            let question = if types.is_nullable(target) { "?" } else { "" };
            found.type_argument = Some(format!("{}{question}", types.name(parameter.raw())));
            return Ok(Some(found));
        }
        Ok(None)
    }

    fn matches(&self, target: TypeId, element: ElementId) -> Result<Vec<Match>> {
        let mut out = Vec::new();
        for (annotation, value) in meta::annotations(self.class.constants, element)? {
            out.extend(self.compatible(target, annotation, &value)?);
        }
        Ok(out)
    }

    /// `_typeConverter`: of the field, its getter, the class or `converters`.
    pub fn converter(&self, target: TypeId) -> Result<Option<Converter>> {
        let getter = self.field.getter(self.class.types.ctx);
        let mut places = vec![Some(self.field.id.raw()), getter];
        if self.class.types.version >= Version::V6_10_0 {
            places.reverse();
        }
        let mut found = Vec::new();
        for place in places.into_iter().flatten() {
            if found.is_empty() {
                found = self.matches(target, place)?;
            }
        }
        if found.is_empty() {
            found = self.matches(target, self.class.element.raw())?;
        }
        if found.is_empty() {
            for value in &self.class.converters {
                found.extend(self.compatible(target, None, value)?);
            }
        }
        if found.len() > 1 {
            bail!(
                "Found more than one matching converter for `{}`.",
                self.class.types.display(target)
            );
        }
        found.pop().map(|m| self.converter_from(m)).transpose()
    }

    fn converter_from(&self, found: Match) -> Result<Converter> {
        let types = self.class.types;
        let ctx = types.ctx;
        let (access, is_generic) = match found.element.filter(|e| e.tag() == Tag::Getter) {
            Some(getter) => {
                let enclosing = ctx.element_data(getter).and_then(|d| d.enclosing);
                let name = types.name(getter);
                let access = match enclosing.filter(|e| e.tag() == Tag::Class) {
                    Some(class) => format!("{}.{name}", types.name(class)),
                    None => name.to_owned(),
                };
                (access, false)
            }
            None => {
                let (class, accessor) = revive(ctx, &found.value)?;
                let accessor = match accessor.as_str() {
                    "" => String::new(),
                    name => format!(".{name}"),
                };
                let name = types.name(class);
                match &found.type_argument {
                    Some(argument) => (format!("{name}<{argument}>{accessor}()"), true),
                    None => (format!("const {name}{accessor}()"), false),
                }
            }
        };
        Ok(Converter {
            access,
            json_type: found.json_type,
            field_type: found.field_type,
            is_generic,
        })
    }

    pub(super) fn converter_serialize(&self, t: TypeId, expression: &str) -> Result<Option<Code>> {
        let Some(converter) = self.converter(t)? else {
            return Ok(None);
        };
        let types = self.class.types;
        let callback = format!("{}.toJson", converter.access);
        if !types.is_nullable(converter.field_type) && types.is_nullable(t) {
            self.class.add_member(format!(
                "Json? _$JsonConverterToJson<Json, Value>(\n  Value? value,\n  \
                 Json? Function(Value value) toJson,\n) => {};",
                if_null("value", "null", "toJson(value)")
            ));
            return self
                .nullable_call(
                    "_$JsonConverterToJson",
                    &converter,
                    t,
                    expression,
                    &callback,
                )
                .map(Some);
        }
        Ok(Some(Code::lambda(expression, &callback)))
    }

    pub(super) fn converter_deserialize(
        &self,
        t: TypeId,
        expression: &str,
    ) -> Result<Option<Code>> {
        let Some(converter) = self.converter(t)? else {
            return Ok(None);
        };
        let types = self.class.types;
        let callback = format!("{}.fromJson", converter.access);
        if !types.is_nullable(converter.json_type) && types.is_nullable(t) {
            self.class.add_member(format!(
                "Value? _$JsonConverterFromJson<Json, Value>(\n  Object? json,\n  \
                 Value? Function(Json json) fromJson,\n) => {};",
                if_null("json", "null", "fromJson(json as Json)")
            ));
            return self
                .nullable_call(
                    "_$JsonConverterFromJson",
                    &converter,
                    t,
                    expression,
                    &callback,
                )
                .map(Some);
        }
        Ok(Some(Code::Lambda {
            argument: types.cast(expression, converter.json_type)?,
            expression: expression.to_owned(),
            lambda: callback,
        }))
    }

    /// `_nullableJsonConverterLambdaResult`.
    fn nullable_call(
        &self,
        helper: &str,
        converter: &Converter,
        target: TypeId,
        expression: &str,
        callback: &str,
    ) -> Result<Code> {
        let types = self.class.types;
        let field = if converter.is_generic {
            target
        } else {
            converter.field_type
        };
        Ok(Code::Text(format!(
            "{helper}<{}, {}>({expression}, {callback})",
            types.code(converter.json_type)?,
            types.code(field)?
        )))
    }
}

/// The class and the name of the constructor of a converter instance.
fn revive(ctx: &Ctx<'_>, value: &Value) -> Result<(ElementId, String)> {
    let class = interface_of(ctx, value.ty).context("a converter is not a class")?;
    let InstanceState::Generic(state) = &value.state else {
        bail!("a converter is not an instance");
    };
    let invocation = state
        .invocation
        .as_ref()
        .context("a converter without a constructor call")?;
    if !invocation.positional_arguments.is_empty() || !invocation.named_arguments.is_empty() {
        bail!("Generators with constructor arguments are not supported.");
    }
    // source_gen prefers a constant that is equal, which is not ported.
    let library = ctx.element_data(class.raw()).and_then(|d| d.library);
    let classes = library
        .map(|l| ctx.get(l).classes.clone())
        .unwrap_or_default();
    for owner in classes {
        for &field in &ctx.get(owner).fields {
            if dump::is_const(ctx, field.raw())
                && interface_of(ctx, dump::variable_type(ctx, field.upcast())) == Some(class)
            {
                bail!(
                    "a converter with a constant of its own type in its library is not supported"
                );
            }
        }
    }
    let constructor = dartr_typesystem::member::base_element(ctx, invocation.constructor);
    let name = match ctx.element_name(constructor) {
        None | Some("new") => "",
        Some(name) => name,
    };
    // Then it may use a top level constant instead.
    let variables = library.map(|l| ctx.get(l).top_level_variables.clone());
    if name.starts_with('_')
        && variables.unwrap_or_default().iter().any(|&v| {
            dump::is_const(ctx, v.raw())
                && interface_of(ctx, dump::variable_type(ctx, v.upcast())) == Some(class)
        })
    {
        bail!("a converter with a private constructor and a top level constant is not supported");
    }
    Ok((class.raw(), name.to_owned()))
}
