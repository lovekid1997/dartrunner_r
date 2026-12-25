//! Questions about elements and types that several generators ask.

use anyhow::{Result, bail};
use dartr_element::{
    Ctx, DisplayOptions, EId, ElementId, InterfaceElement, LibraryElement, MixinElement,
    Nullability, PropertyAccessorElement, Tag, TypeId, TypeKind, type_display_string_with,
};
use dartr_link::dump;
use dartr_resolver::element_metadata::{AnnotationRef, element_annotations};
use dartr_typesystem::TypeExt;

/// `getDisplayString(withNullability: true)`.
pub fn display(ctx: &Ctx<'_>, ty: TypeId) -> String {
    type_display_string_with(ctx, ty, DisplayOptions::default())
}

/// Whether [e] is the element [name] of the library with URI [library].
pub fn is_named(ctx: &Ctx<'_>, e: ElementId, library: &str, name: &str) -> bool {
    ctx.element_name(e) == Some(name)
        && ctx
            .element_data(e)
            .and_then(|d| d.library)
            .is_some_and(|l| dump::library_uri(ctx, l) == library)
}

/// The class that declares the value of an annotation: `Default` for
/// `@Default(1)`, `Freezed` for `@freezed`.
pub fn annotation_class(ctx: &Ctx<'_>, a: &AnnotationRef<'_>) -> Option<EId<InterfaceElement>> {
    let element = a.element?;
    match element.tag() {
        Tag::Constructor => ctx.element_data(element)?.enclosing?.cast(),
        Tag::Getter => {
            let getter = element.cast::<PropertyAccessorElement>()?;
            let variable = ctx.property_accessor(getter).variable.get()?;
            interface_of(ctx, dump::variable_type(ctx, variable))
        }
        _ => None,
    }
}

pub fn interface_of(ctx: &Ctx<'_>, ty: TypeId) -> Option<EId<InterfaceElement>> {
    match *ctx.ty(ty) {
        TypeKind::Interface { element, .. } => Some(element),
        _ => None,
    }
}

/// `InterfaceElement.allSupertypes`, as elements.
pub fn all_supertypes(ctx: &Ctx<'_>, class: EId<InterfaceElement>) -> Vec<EId<InterfaceElement>> {
    let mut out: Vec<EId<InterfaceElement>> = Vec::new();
    let mut pending = vec![class];
    while let Some(current) = pending.pop() {
        let data = ctx.interface(current);
        let mut parents: Vec<TypeId> = data.supertype.get().into_iter().collect();
        for list in [data.mixins.get(), data.interfaces.get()]
            .into_iter()
            .flatten()
        {
            parents.extend_from_slice(ctx.list(list));
        }
        if let Some(mixin) = current.raw().cast::<MixinElement>()
            && let Some(list) = ctx.get(mixin).superclass_constraints.get()
        {
            parents.extend_from_slice(ctx.list(list));
        }
        for parent in parents.into_iter().filter_map(|t| interface_of(ctx, t)) {
            if parent != class && !out.contains(&parent) {
                out.push(parent);
                pending.push(parent);
            }
        }
    }
    out
}

pub fn is_dart_core(ctx: &Ctx<'_>, class: EId<InterfaceElement>, name: &str) -> bool {
    is_named(ctx, class.raw(), "dart:core", name)
}

/// `isDynamic2`.
pub fn is_dynamic(ctx: &Ctx<'_>, ty: TypeId) -> bool {
    matches!(ctx.ty(ty), TypeKind::Dynamic | TypeKind::Invalid)
}

pub fn has_question(ctx: &Ctx<'_>, ty: TypeId) -> bool {
    let nullability = match *ctx.ty(ty) {
        TypeKind::Interface { nullability, .. }
        | TypeKind::Record { nullability, .. }
        | TypeKind::TypeParameter { nullability, .. }
        | TypeKind::Never(nullability) => nullability,
        TypeKind::Function(f) => f.nullability,
        TypeKind::Void | TypeKind::Dynamic | TypeKind::Invalid | TypeKind::Unknown => {
            Nullability::None
        }
    };
    nullability == Nullability::Question
}

/// What generated parts write after `part of`: `uriOfPartial`, or
/// `nameOfPartial` when [uses_name] is set. [file_name] is the name of the
/// library file.
pub fn part_of(
    ctx: &Ctx<'_>,
    library: EId<LibraryElement>,
    file_name: &str,
    uses_name: bool,
) -> String {
    match ctx.element_name(library.raw()) {
        Some(name) if uses_name && !name.is_empty() => name.to_owned(),
        _ => format!("'{file_name}'"),
    }
}

/// The classes of [library] with an annotation of class [name] of
/// `package:[package]/[file]`, in source order. Fails when something else has
/// the annotation, as the generators for classes do.
pub fn annotated_classes(
    ctx: &Ctx<'_>,
    library: EId<LibraryElement>,
    package: &str,
    file: &str,
    name: &str,
) -> Result<Vec<EId<InterfaceElement>>> {
    let uri = format!("package:{package}/{file}");
    let is_wanted = |c: EId<InterfaceElement>| {
        is_named(ctx, c.raw(), &uri, name)
            || all_supertypes(ctx, c)
                .iter()
                .any(|s| is_named(ctx, s.raw(), &uri, name))
    };
    let mut out = Vec::new();
    for element in top_level_elements(ctx, library) {
        let annotations = element_annotations(ctx, element, None);
        let mut classes = annotations.iter().filter_map(|a| annotation_class(ctx, a));
        if !classes.any(is_wanted) {
            continue;
        }
        if element.tag() != Tag::Class {
            let found = ctx.element_name(element).unwrap_or_default();
            bail!("@{name} is only for classes, not for `{found}`");
        }
        out.extend(element.cast::<InterfaceElement>());
    }
    Ok(out)
}

/// The declarations of [library]: classes first, each kind in source order.
pub fn top_level_elements(ctx: &Ctx<'_>, library: EId<LibraryElement>) -> Vec<ElementId> {
    let data = ctx.get(library);
    (data.classes.iter().map(|e| e.raw()))
        .chain(data.enums.iter().map(|e| e.raw()))
        .chain(data.mixins.iter().map(|e| e.raw()))
        .chain(data.extensions.iter().map(|e| e.raw()))
        .chain(data.extension_types.iter().map(|e| e.raw()))
        .chain(data.type_aliases.iter().map(|e| e.raw()))
        .chain(data.top_level_functions.iter().map(|e| e.raw()))
        .chain(data.top_level_variables.iter().map(|e| e.raw()))
        .collect()
}
