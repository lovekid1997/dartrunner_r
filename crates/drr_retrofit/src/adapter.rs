//! `CallAdapter`: `getCallAdapterInterface`, `getAdaptedReturnType`,
//! `extractWrappedResultType` and `findMatchingTypeArgument` of
//! `retrofit_generator/lib/src/generator.dart`.

use anyhow::{Context, Result, bail, ensure};
use dartr_element::{EId, InterfaceElement, TypeId, TypeKind};
use dartr_typesystem::TypeExt;
use dartr_typesystem::type_algebra::MapSubstitution;
use drr_core::constants::{Value, peek, type_value};
use drr_core::element::display;

use crate::Version::*;
use crate::types::Types;

/// How a method with an adapter is called.
pub struct Adapter {
    /// `MockAdapter<Entry>`.
    pub call: String,
    /// The type that the private method returns.
    pub original: TypeId,
}

/// The type arguments of the class that [class] extends, for its own [args].
fn superclass_arguments(
    types: Types<'_, '_, '_>,
    class: EId<InterfaceElement>,
    args: &[TypeId],
) -> Result<Vec<TypeId>> {
    let ctx = types.ctx;
    let data = ctx.interface(class);
    let parent = data
        .supertype
        .get()
        .context("a CallAdapter without a superclass")?;
    let substitution = MapSubstitution::from_pairs(&data.type_params, args);
    Ok(types.args(substitution.substitute_type(ctx, parent)))
}

/// The adapter of a method that returns [returns]. [annotation]: that of the
/// method, or else that of the class.
pub fn read(
    types: Types<'_, '_, '_>,
    annotation: &Value,
    returns: TypeId,
) -> Result<Option<Adapter>> {
    let ctx = types.ctx;
    let Some(value) = peek(annotation, "callAdapter") else {
        return Ok(None);
    };
    let ty =
        type_value(ctx, value, !types.in_order_of_call).context("a CallAdapter is not a type")?;
    let TypeKind::Interface { element, args, .. } = *ctx.ty(ty) else {
        bail!("a CallAdapter is not a class");
    };
    let mut args = ctx.list(args).to_vec();
    ensure!(
        !args.is_empty(),
        "your CallAdapter subclass must accept a generic type parameter"
    );
    if types.version >= V10_3_4 {
        // Without the bounds.
        args.fill(TypeId::DYNAMIC);
    }
    let adapted = superclass_arguments(types, element, &args)?.last().copied();
    let adapted = adapted.filter(|&t| matches!(ctx.ty(t), TypeKind::Interface { .. }));
    let template = types.plain(adapted.context("a CallAdapter must return a class")?);

    let group = if types.version >= V10_0_6 {
        r"([0-9A-Za-z_<>?]+)"
    } else {
        r"([0-9A-Za-z_<>]+)"
    };
    let pattern = regex::escape(&template).replace("dynamic", group);
    let actual = types.plain(returns);
    let found = regex::Regex::new(&pattern)?;
    let found = found.captures(&actual).and_then(|c| c.get(1));
    let found = found.map(|m| m.as_str()).filter(|t| !t.is_empty());
    // The original writes code that is not valid.
    let mismatch =
        || format!("`{actual}` does not match the CallAdapter, which returns `{template}`");
    let result = found.with_context(mismatch)?;
    let argument = find_argument(types, returns, result).with_context(mismatch)?;
    ensure!(
        args.len() == 1,
        "a CallAdapter with more than one type parameter"
    );
    let original = superclass_arguments(types, element, &[argument])?
        .first()
        .copied();
    let original = original.filter(|&t| matches!(ctx.ty(t), TypeKind::Interface { .. }));
    let name = ctx.element_name(element.raw()).unwrap_or_default();
    Ok(Some(Adapter {
        call: format!("{name}<{result}>"),
        original: original.context("a CallAdapter must adapt a class")?,
    }))
}

/// `findMatchingTypeArgument`.
fn find_argument(types: Types<'_, '_, '_>, ty: TypeId, text: &str) -> Option<TypeId> {
    if display(types.ctx, ty) == text {
        return Some(ty);
    }
    let mut args = types.args(ty).into_iter();
    args.find_map(|arg| find_argument(types, arg, text))
}
