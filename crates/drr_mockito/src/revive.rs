//! Constants as code: `_expressionFromDartObject` of `lib/src/builder.dart`.

use anyhow::{Result, bail};
use dartr_element::{ElementId, Tag};
use drr_core::constants::{Constants, Source, Value, class_of};
use drr_core::element::display;
use drr_core::emit;
use drr_core::revive::revive;

use crate::Version::*;
use crate::code::{call, reference, sequence};
use crate::targets::name_of;
use crate::uris::Uris;

/// `_expressionFromDartObject`. [parameter]: the class of the type of the
/// parameter with this default value. [is_nested]: after a `const`.
pub fn expression(
    c: &Constants<'_>,
    uris: &mut Uris<'_, '_>,
    value: &Value,
    source: Option<&Source<'_>>,
    parameter: Option<Option<ElementId>>,
    is_nested: bool,
) -> Result<String> {
    let ctx = c.ctx();
    if value.is_null() {
        return Ok("null".to_owned());
    } else if let Some(v) = value.to_bool_value() {
        return Ok(v.to_string());
    } else if let Some(v) = value.to_double_value() {
        return Ok(emit::double(v));
    } else if let Some(v) = value.to_int_value() {
        return Ok(v.to_string());
    } else if let Some(v) = value.to_string_value() {
        return if uris.version >= V5_4_5 {
            Ok(emit::string(&v.replace('$', "\\$")))
        } else {
            uris.style.raw_string(v)
        };
    }
    let prefix = if is_nested { "" } else { "const " };
    if let Some(list) = value.to_list_value() {
        let sources = source.and_then(Source::list_values);
        let sources = sources.filter(|s| s.len() == list.len());
        let mut items = Vec::new();
        for (i, item) in list.iter().enumerate() {
            let source = sources.as_ref().map(|s| &s[i]);
            items.push(expression(c, uris, item, source, None, true)?);
        }
        return Ok(format!("{prefix}{}", sequence('[', &items, ']')));
    } else if let Some(map) = value.to_map_value() {
        let mut items = Vec::new();
        let sources = source.and_then(Source::map_entries);
        let sources = sources.filter(|s| s.len() == map.iter().count());
        for (i, (key, value)) in map.iter().enumerate() {
            let source = sources.as_ref().map(|s| &s[i]);
            items.push((
                expression(c, uris, key, source.map(|s| &s.0), None, true)?,
                expression(c, uris, value, source.map(|s| &s.1), None, true)?,
            ));
        }
        return Ok(emit::map(prefix, &items));
    } else if let Some(set) = value.to_set_value() {
        let mut items = Vec::new();
        let sources = source.and_then(Source::set_values);
        let sources = sources.filter(|s| s.len() == set.iter().count());
        for (i, item) in set.iter().enumerate() {
            let source = sources.as_ref().map(|s| &s[i]);
            items.push(expression(c, uris, item, source, None, true)?);
        }
        return Ok(format!("{prefix}{}", sequence('{', &items, '}')));
    } else if let Some(ty) = value.to_type_value() {
        bail!("default value is a Type: {}", display(&ctx, ty));
    }

    let revived = revive(c, value, uris.engine.reads_parts)?;
    if revived.is_private(&ctx) {
        bail!("default value has a private type: {}", revived.accessor);
    }
    let imported = |uris: &mut Uris<'_, '_>, symbol: &str, element: Option<ElementId>| {
        let uri = match element {
            None => None,
            Some(element) => uris.of(&ctx, element)?,
        };
        anyhow::Ok(uri.map_or_else(|| symbol.to_owned(), |u| reference(symbol, &u)))
    };
    if let Some(function) = value.to_function_value() {
        if function.raw().tag() == Tag::Constructor {
            bail!("mockito cannot write a constructor tear-off");
        }
        return imported(uris, &revived.accessor, Some(function.raw()));
    }
    let own = class_of(&ctx, value).map(|c| c.raw());
    let Some(class) = revived.class else {
        return imported(uris, &revived.accessor, own);
    };
    let name = name_of(&ctx, class.raw());
    let element = match parameter {
        Some(parameter) if own.is_some_and(|o| name_of(&ctx, o) != name) => parameter,
        _ => own,
    };
    let mut target = imported(uris, name, element)?;
    if !revived.accessor.is_empty() {
        target = format!("{target}.{}", revived.accessor);
    }
    let sources = source.and_then(Source::arguments).unwrap_or_default();
    let mut arguments: Vec<(Option<String>, Value)> = revived.arguments;
    // Before analyzer 10.2, named arguments are in the order of the call. The value
    // only has the order of the declaration.
    let place = |name: &Option<String>| sources.iter().position(|a| a.0 == *name);
    let named = arguments.iter().filter(|a| a.0.is_some());
    if { named }.count() > 1 && !uris.engine.is_10_2 {
        if !arguments
            .iter()
            .all(|a| a.0.is_none() || place(&a.0).is_some())
        {
            bail!(
                "a default value with more than one named argument is only supported when it is \
                 created in the parameter list"
            );
        }
        arguments.sort_by_key(|a| a.0.as_ref().map(|_| place(&a.0)));
    }
    let mut positional = Vec::new();
    let mut named = Vec::new();
    let mut code = sources.iter().filter(|a| a.0.is_none());
    for (name, value) in &arguments {
        let source = match name {
            None => code.next(),
            Some(_) => sources.iter().find(|a| a.0 == *name),
        };
        let written = expression(c, uris, value, source.map(|a| &a.1), None, true)?;
        match name {
            None => positional.push(written),
            Some(name) => named.push((name.clone(), written)),
        }
    }
    Ok(format!(
        "{prefix}{}",
        call(&target, &[], &positional, &named)
    ))
}
