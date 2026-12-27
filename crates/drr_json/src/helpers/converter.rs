//! Ported from `lib/src/type_helpers/json_converter_helper.dart` and
//! `reviveInstance` of source_gen.

use anyhow::{Context, Result, bail};
use dartr_ast::to_source::to_source;
use dartr_constant::InstanceState;
use dartr_element::{Ctx, EId, ElementId, InterfaceElement, Tag, TypeId};
use dartr_link::dump;
use dartr_typesystem::TypeExt;
use drr_core::constants::Value;
use drr_core::element::{interface_of, is_named};

use crate::Version;
use crate::helpers::Helper;
use crate::helpers::collections::KEY;
use crate::meta;
use crate::types::{Code, if_null};

const JSON_CONVERTER: &str = "package:json_annotation/src/json_converter.dart";

pub struct Converter {
    /// The expression of the instance.
    access: String,
    pub json_type: TypeId,
    pub field_type: TypeId,
    is_generic: bool,
}

/// A converter whose types fit.
struct Match {
    /// The element of the annotation; `None` for `converters`.
    element: Option<ElementId>,
    /// The element with the annotation, and which one it is.
    annotated: Option<ElementId>,
    index: usize,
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
        at: Option<(ElementId, usize)>,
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
            annotated: at.map(|a| a.0),
            index: at.map_or(0, |a| a.1),
            element,
            value: value.clone(),
            field_type,
            json_type,
            type_argument: None,
        };
        if ctx.dart_eq(field_type, target) || ctx.dart_eq(field_type, types.non_null(target)) {
            return Ok(Some(found));
        }
        if types.is_6_15() {
            return self.compatible_generic(target, found, class);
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

    /// The rest of `_compatibleMatch` since 6.15.0, for a generic converter.
    fn compatible_generic(
        &self,
        target: TypeId,
        mut found: Match,
        class: EId<InterfaceElement>,
    ) -> Result<Option<Match>> {
        let types = self.class.types;
        let ctx = types.ctx;
        let type_params = ctx.interface(class).type_params.clone();
        if !type_params.is_empty() && self.has_type_arguments(&found)? {
            let value_type = found.value.ty;
            if let Some(&[field_type, json_type]) = self.converter_of(value_type).as_deref()
                && (ctx.dart_eq(field_type, target)
                    || ctx.dart_eq(field_type, types.non_null(target)))
            {
                found.field_type = field_type;
                found.json_type = json_type;
                return Ok(Some(found));
            }
        }
        let field_type = found.field_type;
        let Some(matched) = self.match_parameter(field_type, target) else {
            return Ok(None);
        };
        if types.is_nullable(field_type) && !types.is_nullable(target) {
            return Ok(None);
        }
        let &[parameter] = type_params.as_slice() else {
            bail!(
                "`JsonConverter` implementations can have no more than one type argument. \
                 `{}` has {}.",
                types.name(class.raw()),
                type_params.len()
            );
        };
        let can_be_null = ctx
            .type_parameter_bound(parameter)
            .is_none_or(|b| types.is_nullable(b));
        let question =
            if types.is_nullable(matched) && !types.is_nullable(field_type) && can_be_null {
                "?"
            } else {
                ""
            };
        let name = types
            .type_parameter(matched)
            .map(|p| types.name(p.raw()))
            .context("no type parameter")?;
        let instance = ctx.interface_type(
            class,
            &[types.non_null(matched)],
            ctx.nullability_suffix(found.value.ty),
        );
        let Some(&[substituted, json_type]) = self.converter_of(instance).as_deref() else {
            return Ok(None);
        };
        found.field_type = if types.is_nullable(field_type) {
            substituted
        } else {
            types.non_null(substituted)
        };
        found.json_type = json_type;
        found.type_argument = Some(format!("{name}{question}"));
        Ok(Some(found))
    }

    /// The type arguments of `JsonConverter` as a supertype of [t].
    fn converter_of(&self, t: TypeId) -> Option<Vec<TypeId>> {
        let ctx = self.class.types.ctx;
        let supertype = ctx.all_supertypes(t).into_iter().find(|&s| {
            interface_of(ctx, s)
                .is_some_and(|c| is_named(ctx, c.raw(), JSON_CONVERTER, "JsonConverter"))
        })?;
        Some(self.class.types.args(supertype))
    }

    /// Whether the type arguments of a converter are written, or inferred
    /// without `dynamic`.
    fn has_type_arguments(&self, found: &Match) -> Result<bool> {
        let types = self.class.types;
        let inferred = || {
            let args = types.args(found.value.ty);
            !args.into_iter().any(|a| types.is_dynamic(a))
        };
        let Some(element) = found.element else {
            return Ok(inferred());
        };
        if element.tag() == Tag::Getter {
            return Ok(inferred());
        }
        let annotated = found
            .annotated
            .context("an annotation without its element")?;
        let sources = self.class.constants.annotation_sources(annotated);
        let source = sources
            .get(found.index)
            .context("cannot read an annotation")?;
        Ok(to_source(source.ast(), source.node()).contains('<'))
    }

    /// `_matchGenericTypeParam`.
    fn match_parameter(&self, field: TypeId, target: TypeId) -> Option<TypeId> {
        let types = self.class.types;
        let ctx = types.ctx;
        if types.type_parameter(field).is_some() && types.type_parameter(target).is_some() {
            return Some(target);
        }
        let class = interface_of(ctx, field)?;
        if interface_of(ctx, target) != Some(class) {
            return None;
        }
        let mut found: Option<TypeId> = None;
        for (field, target) in types.args(field).into_iter().zip(types.args(target)) {
            if ctx.dart_eq(field, target) {
                continue;
            }
            let inner = self.match_parameter(field, target)?;
            if found.is_some_and(|f| types.type_parameter(f) != types.type_parameter(inner)) {
                return None;
            }
            found = Some(inner);
        }
        found
    }

    fn matches(&self, target: TypeId, element: ElementId) -> Result<Vec<Match>> {
        let mut out = Vec::new();
        let annotations = meta::annotations(self.class.constants, element)?;
        for (index, (annotation, value)) in annotations.into_iter().enumerate() {
            let at = Some((element, index));
            out.extend(self.compatible(target, annotation, at, &value)?);
        }
        Ok(out)
    }

    /// `_typeConverter`: of the field, its getter, the class or `converters`.
    pub fn converter(&self, target: TypeId) -> Result<Option<Converter>> {
        let ctx = self.class.types.ctx;
        let mut places = Vec::new();
        // Since 6.15.0 also of the fields that this one overrides.
        for &field in &self.field.hierarchy {
            let getter = ctx.property_inducing(field.upcast()).getter;
            let mut both = vec![Some(field.raw()), getter.map(|g| g.raw())];
            if self.class.types.version >= Version::V6_10_0 {
                both.reverse();
            }
            places.extend(both);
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
                found.extend(self.compatible(target, None, None, value)?);
            }
        }
        // Since 6.15.0 the ones with the same nullability win.
        let types = self.class.types;
        if types.is_6_15() && found.len() > 1 {
            let is_exact = |m: &Match| types.is_nullable(m.field_type) == types.is_nullable(target);
            if found.iter().any(is_exact) {
                found.retain(is_exact);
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
        let accessor = found
            .element
            .filter(|e| e.tag() == Tag::Getter && found.type_argument.is_none());
        let (access, is_generic) = match accessor {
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
                    // Since 6.15.0 with the type arguments.
                    None if types.is_6_15() => (
                        format!("const {}{accessor}()", types.code(found.value.ty)?),
                        false,
                    ),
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

    /// Whether there is a converter for a map key: to a `String`.
    fn is_key_converter(&self, t: TypeId) -> Result<bool> {
        let types = self.class.types;
        Ok(self.converter(t)?.is_some_and(|c| {
            types.is_core(c.json_type, "String") && !types.is_nullable(c.json_type)
        }))
    }

    pub(super) fn key_converter_serialize(&self, t: TypeId) -> Result<Option<Code>> {
        if !self.is_key_converter(t)? {
            return Ok(None);
        }
        self.converter_serialize(t, KEY)
    }

    pub(super) fn key_converter_deserialize(&self, t: TypeId) -> Result<Option<Code>> {
        if !self.is_key_converter(t)? {
            return Ok(None);
        }
        self.converter_deserialize(t, KEY)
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
            // Since 6.15.0 an integer may stand for a `double`.
            let expression = if types.is_6_15() && types.is_core(converter.json_type, "double") {
                &format!("({expression} as num?)?.toDouble()")
            } else {
                expression
            };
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
        let mut field = if converter.is_generic {
            target
        } else {
            converter.field_type
        };
        if types.is_6_15() {
            field = types.non_null(field);
        }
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
