//! Constants of annotations as code. Ported from `literal` of code_builder
//! and from `_generateExtra`, `_getFieldValue` and `revivedLiteral` of
//! `retrofit_generator/lib/src/generator.dart`.

use anyhow::{Context, Result, bail};
use dartr_element::{ElementId, FieldElement, Tag};
use dartr_link::dump;
use dartr_typesystem::TypeExt;
use drr_core::constants::{Source, Value, class_of, peek};
use drr_core::element::display;
use drr_core::emit::{map, string};

use crate::Version::*;
use crate::types::Types;

/// The text of a `double` in Dart.
pub fn double(value: f64) -> Result<String> {
    if !value.is_finite() || value != 0.0 && !(1e-6..1e21).contains(&value.abs()) {
        bail!("the number {value:e} is not supported in an annotation");
    }
    Ok(if value.fract() == 0.0 {
        format!("{value:.1}")
    } else {
        value.to_string()
    })
}

/// `literalList` or `literalSet`.
fn sequence(open: char, items: &[String], close: char) -> String {
    let comma = if items.len() > 1 { ", " } else { "" };
    format!("{open}{}{comma}{close}", items.join(", "))
}

/// A `bool`, number or `String`.
fn primitive(value: &Value) -> Result<Option<String>> {
    Ok(if let Some(b) = value.to_bool_value() {
        Some(b.to_string())
    } else if let Some(i) = value.to_int_value() {
        Some(i.to_string())
    } else if let Some(d) = value.to_double_value() {
        Some(double(d)?)
    } else {
        value.to_string_value().map(string)
    })
}

/// A value of `@Headers`. Before 5.0.0+1 only strings count.
pub fn header(types: Types<'_, '_, '_>, value: &Value) -> Result<String> {
    let code = if types.version < V5_0_0P1 {
        value.to_string_value().map(string)
    } else {
        primitive(value)?
    };
    Ok(code.unwrap_or_else(|| "null".to_owned()))
}

/// A value of the map of `@Extra`, and its code when that is known.
pub fn extra(
    types: Types<'_, '_, '_>,
    value: &Value,
    source: Option<&Source<'_>>,
) -> Result<String> {
    if let Some(code) = primitive(value)? {
        return Ok(code);
    }
    let empty = |is_empty: bool, code: &str| {
        if !is_empty {
            // The original cannot write the elements and fails.
            bail!("a list, map or set in @Extra must be empty");
        }
        Ok(code.to_owned())
    };
    if let Some(list) = value.to_list_value() {
        empty(list.is_empty(), "[]")
    } else if let Some(entries) = value.to_map_value() {
        empty(entries.is_empty(), "{}")
    } else if let Some(set) = value.to_set_value() {
        empty(set.is_empty(), "{}")
    } else if let Some(symbol) = value.to_symbol_value() {
        Ok(string(symbol))
    } else {
        revive(types, value, source)
    }
}

/// `revivedLiteral`: the code that creates the constant [value] again.
fn revive(types: Types<'_, '_, '_>, value: &Value, source: Option<&Source<'_>>) -> Result<String> {
    let ctx = types.ctx;
    let unsupported = || format!("the constant `{}` is not supported", display(ctx, value.ty));
    if value.is_null() || value.to_type_value().is_some() {
        bail!("{}", unsupported());
    }
    if let Some(function) = value.to_function_value().map(|f| f.raw()) {
        let name = ctx.element_name(function).unwrap_or_default();
        return match function.tag() {
            Tag::TopLevelFunction => Ok(name.to_owned()),
            Tag::Method => {
                let class = ctx.element_data(function).and_then(|d| d.enclosing);
                let class = class.and_then(|c| ctx.element_name(c)).unwrap_or_default();
                Ok(format!("{class}.{name}"))
            }
            _ => bail!("{}", unsupported()),
        };
    }
    let class = class_of(ctx, value).with_context(unsupported)?;
    let name = ctx.element_name(class.raw()).unwrap_or_default();
    if class.raw().tag() == Tag::Enum {
        // Not `value.variable`: that can be a constant with this value.
        let index = value.get_field("index").and_then(Value::to_int_value);
        let index = index.and_then(|i| usize::try_from(i).ok());
        let fields = &ctx.interface(class).fields;
        let mut constants = fields
            .iter()
            .filter(|f| dump::is_enum_constant(ctx, f.raw()));
        let constant = index
            .and_then(|i| constants.nth(i))
            .with_context(unsupported)?;
        return Ok(format!(
            "{name}.{}",
            ctx.element_name(constant.raw()).unwrap_or_default()
        ));
    }
    let invocation = value.constructor_invocation().with_context(unsupported)?;
    let constructor = dartr_typesystem::member::base_element(ctx, invocation.constructor);
    // Not the class of the value: the constructor can redirect to it.
    let called = ctx.element_data(constructor).and_then(|d| d.enclosing);
    let called = called
        .and_then(|c| ctx.element_name(c))
        .with_context(unsupported)?;
    let is_private = called.starts_with('_')
        || ctx
            .element_name(constructor)
            .is_some_and(|n| n.starts_with('_'));
    // The original writes the name of a public constant with the same value,
    // if the library of the class has one, and for a private constructor also
    // that of a private one. That is not ported.
    let library = ctx.element_data(class.raw()).and_then(|d| d.library);
    let has_constants = library.is_some_and(|l| {
        let data = ctx.get(l);
        let is_public = |e: ElementId| {
            let name = ctx.element_name(e).unwrap_or_default();
            dump::is_const(ctx, e) && (is_private || !name.starts_with('_'))
        };
        data.top_level_variables.iter().any(|v| is_public(v.raw()))
            || data.classes.iter().any(|&c| {
                let fields = &ctx.interface(c.upcast()).fields;
                fields.iter().any(|f| is_public(f.raw()))
            })
    });
    if has_constants {
        bail!(
            "{}: the library of `{name}` has public constants",
            unsupported()
        );
    }
    let mut out = called.to_owned();
    match ctx.element_name(constructor) {
        None | Some("new") | Some("") => {}
        Some(constructor) => out.push_str(&format!(".{constructor}")),
    }
    let sources = source.and_then(Source::arguments).unwrap_or_default();
    let mut positional = sources.iter().filter(|a| a.0.is_none()).map(|a| &a.1);
    let mut arguments = String::new();
    for argument in &invocation.positional_arguments {
        let code = argument_code(types, argument, positional.next())?;
        arguments.push_str(&format!("{code},"));
    }
    let source_of = |name: &str| {
        let is_named = |a: &&(Option<String>, _)| a.0.as_deref() == Some(name);
        sources.iter().find(is_named).map(|a| &a.1)
    };
    // Before analyzer 10.2, the original writes them in the order of the call.
    // The value only has the order of the declaration.
    let mut names: Vec<&str> = invocation.named_arguments.keys().map(|n| &**n).collect();
    if names.len() > 1 && types.in_order_of_call {
        if !names.iter().all(|n| source_of(n).is_some()) {
            bail!(
                "{}: it has more than one named argument and is not created in the annotation",
                unsupported()
            );
        }
        names.sort_by_key(|n| sources.iter().position(|a| a.0.as_deref() == Some(*n)));
    }
    let mut named = String::new();
    for name in names {
        let code = argument_code(types, &invocation.named_arguments[name], source_of(name))?;
        named.push_str(&format!("{name}:{code},"));
    }
    Ok(format!("{out}({arguments} {named})"))
}

/// `objectToSpec` of `revivedLiteral`.
fn argument_code(
    types: Types<'_, '_, '_>,
    value: &Value,
    source: Option<&Source<'_>>,
) -> Result<String> {
    if value.is_null() {
        return Ok("null".to_owned());
    }
    if let Some(code) = primitive(value)? {
        return Ok(code);
    }
    if let Some(list) = value.to_list_value() {
        let sources = source.and_then(Source::list_values);
        let sources = sources.filter(|s| s.len() == list.len());
        let item = |(i, v)| argument_code(types, v, sources.as_ref().map(|s| &s[i]));
        let items = list
            .iter()
            .enumerate()
            .map(item)
            .collect::<Result<Vec<_>>>()?;
        Ok(sequence('[', &items, ']'))
    } else if let Some(entries) = value.to_map_value() {
        let sources = source.and_then(Source::map_values);
        let sources = sources.filter(|s| s.len() == entries.len());
        let mut out = Vec::new();
        for (i, (key, value)) in entries.iter().enumerate() {
            let source = sources.as_ref().map(|s| &s[i]);
            out.push((
                argument_code(types, key, None)?,
                argument_code(types, value, source)?,
            ));
        }
        Ok(map("", &out))
    } else if let Some(symbol) = value.to_symbol_value() {
        Ok(format!("Symbol(Symbol(\"{symbol}\"))"))
    } else if let Some(ty) = value.to_type_value() {
        Ok(types.plain(ty))
    } else {
        revive(types, value, source)
    }
}

/// `_getFieldValue` of `@TypedExtras`: `None` leaves the field out.
pub fn typed(types: Types<'_, '_, '_>, value: &Value) -> Result<Option<String>> {
    if value.is_null() {
        // Only inside a list or map. From 9.1.2 the original fails.
        if types.version >= V9_1_2 {
            bail!("a null inside a list or map of @TypedExtras is not supported");
        }
        return Ok(None);
    }
    if let Some(code) = primitive(value)? {
        return Ok(Some(code));
    }
    let ctx = types.ctx;
    let is_enum = class_of(ctx, value).is_some_and(|c| c.raw().tag() == Tag::Enum);
    if types.version >= V9_1_2 && is_enum {
        let name = value.variable.and_then(|v| ctx.element_name(v.raw()));
        return Ok(name.map(string));
    }
    // A missing value inside a collection is written as `null`.
    let item = |v: &Value| Ok(typed(types, v)?.unwrap_or_else(|| "null".to_owned()));
    if let Some(list) = value.to_list_value() {
        let items = list.iter().map(item).collect::<Result<Vec<_>>>()?;
        return Ok(Some(sequence('[', &items, ']')));
    }
    if let Some(entries) = value.to_map_value() {
        // Values that are equal after the conversion are one key.
        let mut found: Vec<(String, String)> = Vec::new();
        for (key, value) in entries.iter() {
            let is_simple = is_simple(types, key);
            let (key, value) = (item(key)?, item(value)?);
            match found.iter_mut().find(|e| is_simple && e.0 == key) {
                Some(entry) => entry.1 = value,
                None => found.push((key, value)),
            }
        }
        let entries = found;
        return Ok(Some(map("", &entries)));
    }
    if let Some(set) = value.to_set_value() {
        let mut items = Vec::new();
        for value in set.iter() {
            let code = item(value)?;
            if !is_simple(types, value) || !items.contains(&code) {
                items.push(code);
            }
        }
        return Ok(Some(sequence('{', &items, '}')));
    }
    if types.version < V9_1_5 {
        return Ok(None);
    }
    let mut entries = Vec::new();
    // Records and functions have no fields.
    let class = class_of(ctx, value);
    for &field in class.iter().flat_map(|&c| &ctx.interface(c).fields) {
        if let Some((name, value)) = field_value(types, value, field)? {
            entries.push((string(&name), value.unwrap_or_else(|| "null".to_owned())));
        }
    }
    Ok(Some(map("", &entries)))
}

/// Whether the original converts [value] to something that is equal to another
/// one with the same code: not to a list, set or map.
fn is_simple(types: Types<'_, '_, '_>, value: &Value) -> bool {
    let is_collection = value.to_list_value().is_some()
        || value.to_map_value().is_some()
        || value.to_set_value().is_some();
    let class = class_of(types.ctx, value);
    let is_enum = class.is_some_and(|c| c.raw().tag() == Tag::Enum);
    let is_primitive = value.is_null() || matches!(primitive(value), Ok(Some(_)));
    !is_collection && (is_primitive || is_enum || types.version < V9_1_5)
}

/// The name and value of an instance field of [object].
pub fn field_value(
    types: Types<'_, '_, '_>,
    object: &Value,
    field: dartr_element::EId<FieldElement>,
) -> Result<Option<(String, Option<String>)>> {
    let ctx = types.ctx;
    if dump::is_static(ctx, field.raw()) {
        return Ok(None);
    }
    let name = ctx.element_name(field.raw()).unwrap_or_default().to_owned();
    let value = match peek(object, &name) {
        Some(value) => typed(types, value)?,
        None => None,
    };
    Ok(Some((name, value)))
}
