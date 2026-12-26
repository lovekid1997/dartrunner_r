//! Constants as code: `reviveInstance` of source_gen and
//! `_expressionFromDartObject` of `lib/src/builder.dart`.

use anyhow::{Context, Result, bail};
use dartr_element::{Ctx, EId, ElementId, InterfaceElement, Tag};
use dartr_link::dump;
use dartr_typesystem::{TypeSystem, member};
use drr_core::constants::{Constants, Source, Value, class_of};
use drr_core::element::display;
use drr_core::emit;

use crate::code::{call, reference, sequence};
use crate::targets::{is_private, name_of};
use crate::uris::Uris;

/// `Revivable`.
pub struct Revived {
    /// The class of a constructor call. `None`: [accessor] is the whole code.
    pub class: Option<EId<InterfaceElement>>,
    pub accessor: String,
    /// With the name of a named argument.
    pub arguments: Vec<(Option<String>, Value)>,
}

impl Revived {
    fn is_private(&self, ctx: &Ctx<'_>) -> bool {
        is_private(&self.accessor)
            || self
                .class
                .is_some_and(|c| is_private(name_of(ctx, c.raw())))
    }

    fn accessor(accessor: String) -> Revived {
        Revived {
            class: None,
            accessor,
            arguments: Vec::new(),
        }
    }
}

/// `reviveInstance`.
pub fn revive(c: &Constants<'_>, value: &Value) -> Result<Revived> {
    let ctx = c.ctx();
    if let Some(function) = value.to_function_value() {
        let function = function.raw();
        let name = name_of(&ctx, function);
        let class = ctx.element_data(function).and_then(|d| d.enclosing);
        return Ok(Revived::accessor(match (function.tag(), class) {
            (Tag::Method, Some(class)) => format!("{}.{name}", name_of(&ctx, class)),
            _ => name.to_owned(),
        }));
    }
    let class = class_of(&ctx, value);
    let class = class.with_context(|| format!("cannot write a {}", display(&ctx, value.ty)))?;
    let types = TypeSystem::new(ctx);
    let is_same = |e: ElementId| {
        let is_value =
            dump::is_const(&ctx, e) && c.value_of(e).is_some_and(|v| v.dart_eq(value, &types));
        is_value.then(|| name_of(&ctx, e))
    };
    let mut fields = ctx.interface(class).fields.iter();
    let public = fields.find_map(|f| is_same(f.raw()).filter(|n| !is_private(n)));
    if let Some(field) = public {
        let name = name_of(&ctx, class.raw());
        return Ok(Revived::accessor(format!("{name}.{field}")));
    }

    let mut all: Vec<Revived> = Vec::new();
    let library = ctx.element_data(class.raw()).and_then(|d| d.library);
    let library = library.context("a constant without a library")?;
    let data = ctx.get(library);
    let unit = |e| dump::fragment_library_fragment(&ctx, dump::first_fragment(&ctx, e));
    let main = unit_of_library(&ctx, library);
    for &other in data.classes.iter().filter(|c| unit(c.raw()) == main) {
        for field in &ctx.interface(other.upcast()).fields {
            if let Some(field) = is_same(field.raw()) {
                let name = name_of(&ctx, other.raw());
                all.push(Revived::accessor(format!("{name}.{field}")));
                if !is_private(name) {
                    return Ok(all.pop().expect("a constant"));
                }
            }
        }
    }
    if let Some(invocation) = value.constructor_invocation() {
        let constructor = member::base_element(&ctx, invocation.constructor);
        let class = ctx.element_data(constructor).and_then(|d| d.enclosing);
        let class = class.and_then(|c| c.cast::<InterfaceElement>());
        let positional = invocation.positional_arguments.iter();
        let named = invocation.named_arguments.iter();
        let revived = Revived {
            class: Some(class.context("a constructor without a class")?),
            accessor: match name_of(&ctx, constructor) {
                "new" => String::new(),
                name => name.to_owned(),
            },
            arguments: (positional.map(|v| (None, v.clone())))
                .chain(named.map(|(n, v)| (Some(n.to_string()), v.clone())))
                .collect(),
        };
        if !revived.is_private(&ctx) {
            return Ok(revived);
        }
        all.push(revived);
    }
    let mut variables = data.top_level_variables.iter();
    let variable = variables
        .by_ref()
        .filter(|v| unit(v.raw()) == main)
        .find_map(|v| is_same(v.raw()).filter(|n| !is_private(n)));
    if let Some(name) = variable {
        return Ok(Revived::accessor(name.to_owned()));
    }
    let first = all.into_iter().next();
    first.with_context(|| format!("cannot write a {}", display(&ctx, value.ty)))
}

fn unit_of_library(
    ctx: &Ctx<'_>,
    library: EId<dartr_element::LibraryElement>,
) -> Option<dartr_element::FId<dartr_element::LibraryFragment>> {
    Some(ctx.get(library).first_fragment())
}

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
        return emit::raw_string(v);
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

    let revived = revive(c, value)?;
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
    // The original writes named arguments in the order of the call. The value
    // only has the order of the declaration.
    let place = |name: &Option<String>| sources.iter().position(|a| a.0 == *name);
    let named = arguments.iter().filter(|a| a.0.is_some());
    if { named }.count() > 1 {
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
