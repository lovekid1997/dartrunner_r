//! `reviveInstance` of source_gen: the code that makes a constant.

use anyhow::{Context, Result};
use dartr_element::{Ctx, EId, ElementId, InterfaceElement, Tag};
use dartr_link::dump;
use dartr_typesystem::{TypeExt, TypeSystem, member};

use crate::constants::{Constants, Value, class_of};
use crate::element::display;

fn name_of<'a>(ctx: &Ctx<'a>, element: ElementId) -> &'a str {
    ctx.element_name(element).unwrap_or_default()
}

fn is_private(name: &str) -> bool {
    name.starts_with('_')
}

/// `Revivable`.
pub struct Revived {
    /// The class of a constructor call. `None`: [accessor] is the whole code.
    pub class: Option<EId<InterfaceElement>>,
    pub accessor: String,
    /// With the name of a named argument.
    pub arguments: Vec<(Option<String>, Value)>,
}

impl Revived {
    pub fn is_private(&self, ctx: &Ctx<'_>) -> bool {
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

/// `reviveInstance`. [all_units]: since source_gen 3, the constants in parts
/// count too.
pub fn revive(c: &Constants<'_>, value: &Value, all_units: bool) -> Result<Revived> {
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
    let main = Some(ctx.get(library).first_fragment());
    let is_read = |e: ElementId| all_units || unit(e) == main;
    for &other in data.classes.iter().filter(|c| is_read(c.raw())) {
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
        .filter(|v| is_read(v.raw()))
        .find_map(|v| is_same(v.raw()).filter(|n| !is_private(n)));
    if let Some(name) = variable {
        return Ok(Revived::accessor(name.to_owned()));
    }
    let first = all.into_iter().next();
    first.with_context(|| format!("cannot write a {}", display(&ctx, value.ty)))
}
