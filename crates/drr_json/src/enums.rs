//! Ported from `lib/src/enum_utils.dart`.

use anyhow::{Context, Result, bail};
use dartr_constant::DeclaredVariables;
use dartr_element::{Ctx, EId, ElementId, FieldElement, InterfaceElement, Tag, TypeId};
use dartr_link::dump;
use dartr_resolver::constant::evaluation::ConstantEvaluationEngine;
use dartr_resolver::library_analyzer::ExternalUnitCache;
use dartr_resolver::options::AnalysisOptions;
use dartr_typesystem::TypeExt;
use drr_core::constants::{Constants, Value, peek, peek_string};
use drr_core::element::interface_of;

use crate::literal::{Literal, Rename};
use crate::{Version, meta};

/// The values of an enum, in order.
pub fn constants_of(ctx: &Ctx<'_>, class: EId<InterfaceElement>) -> Vec<EId<FieldElement>> {
    let fields = &ctx.interface(class).fields;
    fields
        .iter()
        .copied()
        .filter(|f| dump::is_enum_constant(ctx, f.raw()))
        .collect()
}

pub fn map_name(ctx: &Ctx<'_>, class: EId<InterfaceElement>) -> String {
    format!(
        "_${}EnumMap",
        ctx.element_name(class.raw()).unwrap_or_default()
    )
}

/// `JsonEnum`.
struct JsonEnum {
    always_create: bool,
    field_rename: Rename,
    value_field: Option<String>,
}

fn json_enum(constants: &Constants<'_>, class: EId<InterfaceElement>) -> Result<JsonEnum> {
    let mut out = JsonEnum {
        always_create: false,
        field_rename: Rename::None,
        value_field: None,
    };
    let Some(value) = meta::first(constants, class.raw(), "json_enum", "JsonEnum")? else {
        return Ok(out);
    };
    out.always_create = peek(&value, "alwaysCreate").and_then(|v| v.to_bool_value()) == Some(true);
    out.field_rename = rename(&value)?.context("`@JsonEnum` has no `fieldRename`")?;
    out.value_field = peek_string(&value, "valueField")?;
    Ok(out)
}

/// The `fieldRename` of an annotation.
pub fn rename(annotation: &Value) -> Result<Option<Rename>> {
    let Some(value) = peek(annotation, "fieldRename") else {
        return Ok(None);
    };
    let index = peek(value, "index")
        .and_then(|v| v.to_int_value())
        .context("`fieldRename` is not a FieldRename")?;
    let rename = Rename::ALL.get(usize::try_from(index)?);
    Ok(Some(rename.context("unknown FieldRename")?.1))
}

/// The encoded value of every enum value: `_enumMap`.
pub fn entries(
    constants: &Constants<'_>,
    version: Version,
    class: EId<InterfaceElement>,
) -> Result<Vec<(String, Literal)>> {
    let ctx = &constants.ctx();
    let annotation = json_enum(constants, class)?;
    constants_of(ctx, class)
        .into_iter()
        .enumerate()
        .map(|(index, field)| {
            let name = ctx.element_name(field.raw()).unwrap_or_default().to_owned();
            let value = entry(constants, version, class, &annotation, field, index)
                .with_context(|| format!("enum value {name}"))?;
            Ok((name, value))
        })
        .collect()
}

fn entry(
    constants: &Constants<'_>,
    version: Version,
    class: EId<InterfaceElement>,
    annotation: &JsonEnum,
    field: EId<FieldElement>,
    index: usize,
) -> Result<Literal> {
    let ctx = &constants.ctx();
    let name = ctx.element_name(field.raw()).unwrap_or_default();
    let json_value = meta::first_exact(constants, field.raw(), "json_value", "JsonValue")?;
    if let Some(json_value) = json_value {
        return valid_value(peek(&json_value, "value"))
            .context("`JsonValue` does not have a value of type String, int, or null.");
    }
    let Some(value_field) = &annotation.value_field else {
        return Ok(Literal::String(annotation.field_rename.apply(name)));
    };
    let found = ctx
        .interface(class)
        .fields
        .iter()
        .copied()
        .find(|f| ctx.element_name(f.raw()) == Some(value_field.as_str()));
    if found.is_some_and(|f| dump::is_origin_declaring_formal_parameter(ctx, f.raw())) {
        bail!("`valueField` of a primary constructor is not supported");
    }
    match found {
        // Since 6.6.0.
        None if value_field == "index" && version >= Version::V6_6_0 => {
            Ok(Literal::Int(i64::try_from(index)?))
        }
        // Since 6.15.0.
        None if value_field == "name" && version >= Version::V6_15_0 => {
            Ok(Literal::String(name.to_owned()))
        }
        Some(found)
            if !dump::is_static(ctx, found.raw())
                && !(version >= Version::V6_15_0
                    && dump::is_origin_getter_setter(ctx, found.raw())) =>
        {
            let value = constant_of(ctx, field.raw()).context("an enum value has no constant")?;
            // A getter has no value: `null`.
            valid_value(peek(&value, value_field)).context(
                "the field of `JsonEnum.valueField` does not have a type of String, int, or null.",
            )
        }
        _ => bail!(
            "`JsonEnum.valueField` was set to \"{value_field}\", but that is not a valid, \
             instance field"
        ),
    }
}

/// `computeConstantValue` of a variable.
fn constant_of(ctx: &Ctx<'_>, element: ElementId) -> Option<Value> {
    static VARIABLES: std::sync::LazyLock<DeclaredVariables> =
        std::sync::LazyLock::new(DeclaredVariables::new);
    let library = ctx.element_data(element)?.library?;
    let external = ExternalUnitCache::new_lazy(
        ctx.world,
        ctx.tp,
        AnalysisOptions::default(),
        Default::default(),
    );
    let engine =
        ConstantEvaluationEngine::new(ctx.world, ctx.tp, library, &VARIABLES, &[], Some(&external));
    engine.compute_constant_value_of(element)
}

/// `validValueType`: a string, an int or null.
fn valid_value(value: Option<&Value>) -> Option<Literal> {
    let Some(value) = value else {
        return Some(Literal::Null);
    };
    value
        .to_string_value()
        .map(|s| Literal::String(s.to_owned()))
        .or_else(|| value.to_int_value().map(Literal::Int))
}

/// `enumValueForNull`: the constant that is written as `null`.
pub fn value_for_null(
    constants: &Constants<'_>,
    version: Version,
    class: EId<InterfaceElement>,
) -> Result<Option<String>> {
    let ctx = &constants.ctx();
    let name = ctx.element_name(class.raw()).unwrap_or_default();
    Ok(entries(constants, version, class)?
        .into_iter()
        .find(|(_, value)| *value == Literal::Null)
        .map(|(constant, _)| format!("{name}.{constant}")))
}

/// The enum element of [t].
pub fn enum_of(ctx: &Ctx<'_>, t: TypeId) -> Option<EId<InterfaceElement>> {
    interface_of(ctx, t).filter(|c| c.raw().tag() == Tag::Enum)
}

/// `const _$XEnumMap = {...};`.
pub fn map_code(
    constants: &Constants<'_>,
    version: Version,
    class: EId<InterfaceElement>,
) -> Result<String> {
    let ctx = &constants.ctx();
    let name = ctx.element_name(class.raw()).unwrap_or_default();
    let items = entries(constants, version, class)?
        .into_iter()
        .map(|(value, literal)| Ok(format!("  {name}.{value}: {},", literal.to_dart()?)))
        .collect::<Result<String>>()?;
    Ok(format!("const {} = {{\n{items}\n}};", map_name(ctx, class)))
}

/// The output of `JsonEnumGenerator` for one enum.
pub fn standalone_map(
    constants: &Constants<'_>,
    version: Version,
    class: EId<InterfaceElement>,
) -> Result<Option<String>> {
    if !json_enum(constants, class)?.always_create {
        return Ok(None);
    }
    map_code(constants, version, class).map(Some)
}
