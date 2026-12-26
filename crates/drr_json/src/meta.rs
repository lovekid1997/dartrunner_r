//! Annotations of `package:json_annotation`, as `TypeChecker` of source_gen
//! finds them.

use anyhow::{Context, Result};
use dartr_element::{Ctx, EId, ElementId, InterfaceElement, Tag};
use dartr_link::dump;
use dartr_resolver::element_metadata::{AnnotationRef, element_annotations};
use dartr_typesystem::TypeExt;
use drr_core::constants::{Constants, Value, class_of};
use drr_core::element::{all_supertypes, annotation_class, is_named};

/// Whether [class] is, or extends, the class [name] of
/// `package:json_annotation/src/[file].dart`.
pub fn is_json_class(ctx: &Ctx<'_>, class: EId<InterfaceElement>, file: &str, name: &str) -> bool {
    let uri = format!("package:json_annotation/src/{file}.dart");
    is_named(ctx, class.raw(), &uri, name)
        || all_supertypes(ctx, class)
            .iter()
            .any(|s| is_named(ctx, s.raw(), &uri, name))
}

/// `Element.metadata`. A field or accessor that only stands for another
/// declaration has none; dartr gives it the metadata of that one.
fn metadata<'a>(ctx: &Ctx<'a>, element: ElementId) -> Vec<AnnotationRef<'a>> {
    let synthetic = match element.tag() {
        Tag::Field => dump::is_origin_getter_setter(ctx, element),
        Tag::Getter | Tag::Setter => dump::is_origin_variable(ctx, element),
        _ => false,
    };
    if synthetic {
        return Vec::new();
    }
    element_annotations(ctx, element, None)
}

/// The classes of the annotations of [element].
pub fn classes_of(ctx: &Ctx<'_>, element: ElementId) -> Vec<EId<InterfaceElement>> {
    metadata(ctx, element)
        .iter()
        .filter_map(|a| annotation_class(ctx, a))
        .collect()
}

/// The values of all annotations of [element] with their elements.
pub fn annotations(
    constants: &Constants<'_>,
    element: ElementId,
) -> Result<Vec<(Option<ElementId>, Value)>> {
    let ctx = constants.ctx();
    let elements: Vec<Option<ElementId>> =
        metadata(&ctx, element).iter().map(|a| a.element).collect();
    if elements.is_empty() {
        return Ok(Vec::new());
    }
    let values = constants.annotations(element)?;
    let name = ctx.element_name(element).unwrap_or_default();
    (values.len() == elements.len())
        .then(|| elements.into_iter().zip(values).collect())
        .with_context(|| format!("cannot read the annotations of `{name}`"))
}

/// `firstAnnotationOf` for a class of `package:json_annotation`.
pub fn first(
    constants: &Constants<'_>,
    element: ElementId,
    file: &str,
    name: &str,
) -> Result<Option<Value>> {
    let ctx = constants.ctx();
    if !classes_of(&ctx, element)
        .into_iter()
        .any(|c| is_json_class(&ctx, c, file, name))
    {
        return Ok(None);
    }
    let values = annotations(constants, element)?;
    Ok(values
        .into_iter()
        .map(|(_, value)| value)
        .find(|v| class_of(&ctx, v).is_some_and(|c| is_json_class(&ctx, c, file, name))))
}

/// `firstAnnotationOfExact`: without subclasses.
pub fn first_exact(
    constants: &Constants<'_>,
    element: ElementId,
    file: &str,
    name: &str,
) -> Result<Option<Value>> {
    let ctx = constants.ctx();
    let uri = format!("package:json_annotation/src/{file}.dart");
    let is_exact = |c: EId<InterfaceElement>| is_named(&ctx, c.raw(), &uri, name);
    if !classes_of(&ctx, element).into_iter().any(is_exact) {
        return Ok(None);
    }
    let values = annotations(constants, element)?;
    Ok((values.into_iter().map(|(_, value)| value))
        .find(|v| class_of(&ctx, v).is_some_and(is_exact)))
}
