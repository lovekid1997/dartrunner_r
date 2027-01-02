//! Questions about elements and types that several generators ask.

use anyhow::{Context, Result, bail};
use dartr_ast::to_source::to_source;
use dartr_ast::{Ast, NodeId, SimpleIdentifier};
use dartr_element::diagnostics::declaring_formal_parameter;
use dartr_element::{
    Ctx, DisplayOptions, EId, ElementId, FormalParameterElement, InterfaceElement, LibraryElement,
    MixinElement, Nullability, PropertyAccessorElement, Tag, TypeId, TypeKind,
    type_display_string_with,
};
use dartr_link::{dump, outline};
use dartr_resolver::element_metadata::{AnnotationRef, annotation_element, element_annotations};
use dartr_typesystem::TypeExt;

use crate::constants::Constants;
use crate::source::{Writes, source};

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

/// The element with the metadata and the doc comment of [element]: for a field that a primary constructor
/// declares, the parameter.
pub fn annotated(ctx: &Ctx<'_>, element: ElementId) -> ElementId {
    let is_declared =
        element.tag() == Tag::Field && dump::is_origin_declaring_formal_parameter(ctx, element);
    let parameter = is_declared.then(|| declaring_formal_parameter(ctx, element));
    parameter.flatten().unwrap_or(element)
}

/// The annotations of [element] with their elements. dartr looks for a name only
/// in the library, but `@key` can also be a constant of the class around it.
pub fn annotations<'a>(ctx: &Ctx<'a>, element: ElementId) -> Vec<AnnotationRef<'a>> {
    let element = annotated(ctx, element);
    let mut out = element_annotations(ctx, element, None);
    if out.is_empty() {
        return out;
    }
    let enclosing = |e: ElementId| ctx.element_data(e).and_then(|d| d.enclosing);
    // The class of a member, or of a parameter of a member.
    let class = std::iter::successors(enclosing(element), |&e| enclosing(e))
        .find_map(|e| e.cast::<InterfaceElement>());
    let Some(class) = class else {
        return out;
    };
    for annotation in &mut out {
        let node = &annotation.ast[annotation.node];
        let name = annotation.ast.cast::<SimpleIdentifier>(node.name.raw());
        let Some(name) = name.filter(|_| node.arguments.is_none()) else {
            continue;
        };
        let name = annotation.ast.tokens.lexeme(annotation.ast[name].token);
        let mut getters = ctx.interface(class).getters.iter().map(|e| e.raw());
        if let Some(own) = getters.find(|&e| ctx.element_name(e) == Some(name)) {
            annotation.element = Some(own);
        }
    }
    out
}

/// `Element.metadata`. A field or accessor that only stands for another
/// declaration has none; dartr gives it the metadata of that one.
pub fn metadata<'a>(ctx: &Ctx<'a>, element: ElementId) -> Vec<AnnotationRef<'a>> {
    let synthetic = match element.tag() {
        Tag::Field => dump::is_origin_getter_setter(ctx, element),
        Tag::Getter | Tag::Setter => dump::is_origin_variable(ctx, element),
        _ => false,
    };
    if synthetic {
        return Vec::new();
    }
    annotations(ctx, element)
}

/// The class that declares the value of an annotation: `Default` for
/// `@Default(1)`, `Freezed` for `@freezed`.
pub fn annotation_class(ctx: &Ctx<'_>, a: &AnnotationRef<'_>) -> Option<EId<InterfaceElement>> {
    class_of_annotation(ctx, a.element?)
}

fn class_of_annotation(ctx: &Ctx<'_>, element: ElementId) -> Option<EId<InterfaceElement>> {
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

/// `accessors` of analyzer 5 and 6: those of fields first, then the declared
/// ones.
pub fn accessors(ctx: &Ctx<'_>, class: EId<InterfaceElement>) -> Vec<ElementId> {
    let data = ctx.interface(class);
    let (mut implicit, mut declared): (Vec<_>, Vec<_>) = (data.getters.iter().map(|e| e.raw()))
        .chain(data.setters.iter().map(|e| e.raw()))
        .partition(|&e| dump::is_origin_variable(ctx, e));
    let field = |accessor: ElementId| {
        let name = ctx.element_name(accessor);
        let mut fields = data.fields.iter();
        fields.position(|f| ctx.element_name(f.raw()) == name)
    };
    // Both are stable: a getter stays before its setter.
    implicit.sort_by_key(|&e| (field(e), e.tag() == Tag::Setter));
    declared.sort_by_key(|&e| dump::fragment_offset(ctx, dump::first_fragment(ctx, e)));
    implicit.append(&mut declared);
    implicit
}

/// `lookUpGetter` and `lookUpSetter` for code in [library]: of the class, its
/// mixins and its super classes, not of interfaces.
pub fn look_up_accessor(
    ctx: &Ctx<'_>,
    class: EId<InterfaceElement>,
    name: &str,
    tag: Tag,
    library: EId<LibraryElement>,
) -> Option<ElementId> {
    let own = |class: EId<InterfaceElement>| {
        let is_visible = |e: ElementId| {
            !name.starts_with('_') || ctx.element_data(e).and_then(|d| d.library) == Some(library)
        };
        let data = ctx.interface(class);
        let getters = data.getters.iter().map(|e| e.raw());
        let mut all = getters.chain(data.setters.iter().map(|e| e.raw()));
        all.find(|&e| e.tag() == tag && ctx.element_name(e) == Some(name) && is_visible(e))
    };
    let mut seen = Vec::new();
    let mut current = Some(class);
    while let Some(class) = current.filter(|c| !seen.contains(c)) {
        seen.push(class);
        let mixins = ctx.element_mixins(class).iter().rev();
        let mixins = mixins.filter_map(|&t| interface_of(ctx, t));
        if let Some(found) = std::iter::once(class).chain(mixins).find_map(own) {
            return Some(found);
        }
        let parent = ctx.element_supertype(class);
        current = parent.and_then(|t| interface_of(ctx, t));
    }
    None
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
        let annotations = annotations(ctx, element);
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
    if other_annotation_classes(ctx, library)
        .into_iter()
        .any(is_wanted)
    {
        bail!("@{name} is only for classes");
    }
    Ok(out)
}

/// `library.exportNamespace.get(name)`.
pub fn exported(ctx: &Ctx<'_>, library: EId<LibraryElement>, name: &str) -> Option<ElementId> {
    let namespace = ctx.get(library).export_namespace.try_get()?;
    namespace.defined_names.get(&ctx.name(name)).copied()
}

/// Whether an annotation of something that is not in [top_level_elements] has no
/// element: of the library, an accessor or a directive. source_gen then fails
/// for the library.
pub fn has_unresolved_annotation(ctx: &Ctx<'_>, library: EId<LibraryElement>) -> bool {
    let data = ctx.get(library);
    let elements = std::iter::once(library.raw())
        .chain(data.getters.iter().map(|e| e.raw()))
        .chain(data.setters.iter().map(|e| e.raw()));
    let is_unresolved = |e| (annotations(ctx, e).iter()).any(|a| a.element.is_none());
    if { elements }.any(is_unresolved) {
        return true;
    }
    directive_annotations(ctx, library)
        .iter()
        .any(Option::is_none)
}

/// The elements of the annotations of imports, exports and parts.
fn directive_annotations(ctx: &Ctx<'_>, library: EId<LibraryElement>) -> Vec<Option<ElementId>> {
    let Some(ast) = ctx.store(library.store()).const_ast.try_get() else {
        return Vec::new();
    };
    let ast = ast.ast();
    let fragment = ctx.fragment(ctx.get(library).first_fragment());
    let imports = fragment.library_imports.iter().map(|d| &d.directive);
    let exports = fragment.library_exports.iter().map(|d| &d.directive);
    let parts = fragment.parts.iter().map(|d| &d.directive);
    let annotations = (imports.chain(exports).chain(parts)).flat_map(|d| &d.metadata.annotations);
    { annotations }
        .filter_map(|a| {
            let node = ast.cast::<dartr_ast::Annotation>(a.annotation_ast.0)?;
            Some(annotation_element(ctx, ast, node, a.library_fragment))
        })
        .collect()
}

/// The classes of the annotations of what is not in [top_level_elements]: the
/// library, accessors and directives.
pub fn other_annotation_classes(
    ctx: &Ctx<'_>,
    library: EId<LibraryElement>,
) -> Vec<EId<InterfaceElement>> {
    let data = ctx.get(library);
    let accessors = (data.getters.iter().map(|e| e.raw()))
        .chain(data.setters.iter().map(|e| e.raw()))
        .filter(|&e| !dump::is_origin_variable(ctx, e));
    let mut elements: Vec<Option<ElementId>> = (std::iter::once(library.raw()).chain(accessors))
        .flat_map(|e| annotations(ctx, e))
        .map(|a| a.element)
        .collect();
    elements.extend(directive_annotations(ctx, library));
    (elements.into_iter().flatten())
        .filter_map(|e| class_of_annotation(ctx, e))
        .collect()
}

/// The place of the file of [element] in its library: 0, or that of a part.
pub fn unit_of(ctx: &Ctx<'_>, library: EId<LibraryElement>, element: ElementId) -> usize {
    let fragment = (ctx.element_data(element))
        .and_then(|data| dartr_element::diagnostics::library_fragment_of(ctx, data.first_fragment));
    let units = dump::library_fragments(ctx, library);
    units.iter().position(|&u| Some(u) == fragment).unwrap_or(0)
}

/// Whether an annotation of a declaration of [library] has no value.
/// `TypeChecker.firstAnnotationOf` then fails, for the whole library. It stops
/// at the annotation that it looks for: at one of a class in [own].
pub fn check_annotations(
    constants: &Constants<'_>,
    library: EId<LibraryElement>,
    own: &[&str],
) -> Result<()> {
    let ctx = constants.ctx();
    for element in top_level_elements(&ctx, library) {
        let annotations = annotations(&ctx, element);
        for (i, annotation) in annotations.iter().enumerate() {
            let class = annotation_class(&ctx, annotation);
            let class = class.and_then(|c| ctx.element_name(c.raw()));
            if class.is_some_and(|c| own.contains(&c)) {
                break;
            }
            if annotation.element.is_none() || constants.annotation(element, i).is_err() {
                let name = ctx.element_name(element).unwrap_or_default();
                bail!("cannot resolve an annotation of `{name}`");
            }
        }
    }
    Ok(())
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

/// `ParameterElement.defaultValueCode`. [is_old]: as before analyzer 6.5.0, where
/// also `required super.x` has the value of the other parameter.
pub fn default_value_code(
    ctx: &Ctx<'_>,
    parameter: EId<FormalParameterElement>,
    is_old: bool,
) -> Result<Option<String>> {
    default_value(ctx, parameter, is_old, &|ast, node| to_source(ast, node))
}

/// As [default_value_code], of the locked analyzer, 6.5.0 or later.
pub fn default_value_source(
    ctx: &Ctx<'_>,
    parameter: EId<FormalParameterElement>,
    writes: Writes,
) -> Result<Option<String>> {
    default_value(ctx, parameter, false, &|ast, node| {
        source(ast, node, writes)
    })
}

fn default_value(
    ctx: &Ctx<'_>,
    parameter: EId<FormalParameterElement>,
    is_old: bool,
    write: &dyn Fn(&Ast, NodeId) -> String,
) -> Result<Option<String>> {
    let Some(initializer) = dump::constant_initializer2(ctx, parameter.raw()) else {
        if parameter.raw().tag() == Tag::SuperFormalParameter
            && (is_old || !ctx.get(parameter).kind.is_required())
            && let Some(inherited) = outline::super_constructor_parameter(ctx, parameter)
        {
            return default_value(ctx, inherited, is_old, write);
        }
        return Ok(None);
    };
    let ast = ctx
        .store(initializer.fragment.store())
        .const_ast
        .try_get()
        .context("a default value has no syntax tree")?
        .ast();
    Ok(Some(write(ast, initializer.expression.0)))
}
