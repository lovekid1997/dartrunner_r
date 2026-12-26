//! Questions about elements and types. Ported from freezed 2.5.2:
//! `lib/src/tools/type.dart`, `lib/src/tools/recursive_import_locator.dart`
//! and `IsDartCollection` of `lib/src/templates/properties.dart`.

use std::collections::HashSet;

use dartr_ast::{Ast, NodeId, to_source::to_source};
use dartr_element::{
    Ctx, DirectiveUri, EId, ElementId, InterfaceElement, LibraryElement, Name, NamespaceCombinator,
    Nullability, TypeId, TypeKind,
};
use dartr_link::dump;
use dartr_resolver::element_metadata::AnnotationRef;
use dartr_typesystem::TypeExt;
pub use drr_core::element::*;

use crate::Version;
use crate::model::TypeFlags;

pub const FREEZED_ANNOTATION: &str = "package:freezed_annotation/freezed_annotation.dart";

/// `TypeChecker.isExactlyType` for a class of `package:freezed_annotation`.
pub fn is_freezed_annotation(ctx: &Ctx<'_>, a: &AnnotationRef<'_>, name: &str) -> bool {
    annotation_class(ctx, a).is_some_and(|c| is_named(ctx, c.raw(), FREEZED_ANNOTATION, name))
}

/// `TypeChecker.hasAnnotationOf` for a class of `package:json_annotation`.
pub fn is_json_annotation(ctx: &Ctx<'_>, a: &AnnotationRef<'_>, file: &str, name: &str) -> bool {
    let library = format!("package:json_annotation/src/{file}");
    annotation_class(ctx, a).is_some_and(|c| {
        is_named(ctx, c.raw(), &library, name)
            || all_supertypes(ctx, c)
                .iter()
                .any(|s| is_named(ctx, s.raw(), &library, name))
    })
}

/// `DartTypeX.isNullable`.
pub fn is_nullable(ctx: &Ctx<'_>, ty: TypeId, version: Version) -> bool {
    if version < Version::V2_3_0 {
        return has_question(ctx, ty);
    }
    let is_null = interface_of(ctx, ty).is_some_and(|c| is_dart_core(ctx, c, "Null"));
    if version >= Version::V3_1_0 && is_null {
        return true;
    }
    // Before 2.5.2, only the bound of a type parameter counts, not its `?`.
    let is_parameter = matches!(ctx.ty(ty), TypeKind::TypeParameter { .. });
    if (version >= Version::V2_5_2 || !is_parameter)
        && (is_dynamic(ctx, ty) || has_question(ctx, ty))
    {
        return true;
    }
    match *ctx.ty(ty) {
        // A type parameter without a bound has the bound `Object?`.
        TypeKind::TypeParameter { param, .. } => ctx
            .get(param)
            .bound
            .get()
            .is_none_or(|b| is_nullable(ctx, b, version)),
        _ => false,
    }
}

pub fn type_flags(ctx: &Ctx<'_>, ty: TypeId, version: Version) -> TypeFlags {
    let class = interface_of(ctx, ty);
    let is = |name: &str| class.is_some_and(|c| is_dart_core(ctx, c, name));
    let is_collection = |c: EId<InterfaceElement>| {
        ["List", "Map", "Set", "Iterable"]
            .iter()
            .any(|name| is_dart_core(ctx, c, name))
    };
    TypeFlags {
        is_nullable: is_nullable(ctx, ty, version),
        is_dart_object: is("Object"),
        is_dart_list: is("List"),
        is_dart_map: is("Map"),
        is_dart_set: is("Set"),
        is_possibly_dart_collection: is_dynamic(ctx, ty)
            || matches!(ctx.ty(ty), TypeKind::TypeParameter { .. })
            || is("Object")
            || class.is_some_and(|c| {
                is_collection(c) || all_supertypes(ctx, c).into_iter().any(is_collection)
            }),
    }
}

fn exported_libraries(ctx: &Ctx<'_>, library: EId<LibraryElement>) -> Vec<EId<LibraryElement>> {
    let fragment = ctx.fragment(ctx.get(library).first_fragment());
    fragment
        .library_exports
        .iter()
        .filter_map(|e| library_of(&e.directive.uri))
        .collect()
}

fn library_of(uri: &DirectiveUri) -> Option<EId<LibraryElement>> {
    match uri {
        DirectiveUri::Library { library, .. } => Some(*library),
        _ => None,
    }
}

/// The import prefixes of a library, each with every library that it can
/// reach through exports (`show` and `hide` are ignored, as in freezed).
pub struct Prefixes(Vec<(String, HashSet<ElementId>)>);

impl Prefixes {
    pub fn of(ctx: &Ctx<'_>, library: EId<LibraryElement>) -> Prefixes {
        let mut out: Vec<(String, HashSet<ElementId>)> = Vec::new();
        for import in &ctx
            .fragment(ctx.get(library).first_fragment())
            .library_imports
        {
            let Some(name) = import
                .prefix
                .and_then(|p| ctx.fragment(p).name)
                .map(|n| ctx.name_str(n).to_owned())
            else {
                continue;
            };
            let index = out.iter().position(|(n, _)| *n == name).unwrap_or_else(|| {
                out.push((name, HashSet::new()));
                out.len() - 1
            });
            let mut pending: Vec<_> = library_of(&import.directive.uri).into_iter().collect();
            while let Some(current) = pending.pop() {
                if out[index].1.insert(current.raw()) {
                    pending.extend(exported_libraries(ctx, current));
                }
            }
        }
        Prefixes(out)
    }

    fn owner(&self, library: ElementId) -> Option<&str> {
        self.0
            .iter()
            .find(|(_, reachable)| reachable.contains(&library))
            .map(|(name, _)| name.as_str())
    }
}

/// `resolveFullTypeStringFrom` with `withNullability: true`.
/// [fix_invalid]: 2.3.5 writes unresolved type arguments as `dynamic`.
pub fn resolve_full_type_string(
    ctx: &Ctx<'_>,
    prefixes: &Prefixes,
    ty: TypeId,
    fix_invalid: bool,
) -> String {
    let mut text = display(ctx, ty);
    let element: Option<ElementId> = match *ctx.ty(ty) {
        TypeKind::Interface {
            element,
            args,
            nullability,
            ..
        } => {
            // Only direct arguments: a deeper unresolved type stays
            // `InvalidType`.
            if fix_invalid && ctx.list(args).contains(&TypeId::INVALID) {
                let args: Vec<TypeId> = ctx
                    .list(args)
                    .iter()
                    .map(|&t| {
                        if t == TypeId::INVALID {
                            TypeId::DYNAMIC
                        } else {
                            t
                        }
                    })
                    .collect();
                let fixed = ctx.intern(TypeKind::Interface {
                    element,
                    args: ctx.intern_list(&args),
                    nullability,
                    alias: None,
                });
                text = display(ctx, fixed);
            }
            Some(element.raw())
        }
        TypeKind::Function(f) => f.alias.map(|alias| {
            let alias = ctx.alias(alias);
            text = ctx
                .element_name(alias.element.raw())
                .unwrap_or_default()
                .to_owned();
            let args = ctx.list(alias.args);
            if !args.is_empty() {
                let args: Vec<String> = args.iter().map(|&t| display(ctx, t)).collect();
                text.push_str(&format!("<{}>", args.join(", ")));
            }
            if f.nullability == Nullability::Question {
                text.push('?');
            }
            alias.element.raw()
        }),
        _ => None,
    };
    let owner = element
        .and_then(|e| ctx.element_data(e)?.library)
        .and_then(|l| prefixes.owner(l.raw()));
    match owner {
        Some(prefix) => format!("{prefix}.{text}"),
        None => text,
    }
}

/// `findAllAvailableTopLevelElements().any(...)`: whether class or mixin
/// [name] of [package] is available in [library].
pub fn is_available(
    ctx: &Ctx<'_>,
    library: EId<LibraryElement>,
    package: &str,
    name: &str,
) -> bool {
    Search {
        ctx,
        prefix: format!("package:{package}/"),
        name: ctx.name(name),
        visited: HashSet::new(),
    }
    .finds(library, false)
}

/// The key of a visited directive: `_LibraryKey`.
type DirectiveKey = (ElementId, Vec<String>, Vec<String>);

struct Search<'c, 'a> {
    ctx: &'c Ctx<'a>,
    prefix: String,
    name: Name,
    visited: HashSet<DirectiveKey>,
}

impl Search<'_, '_> {
    fn finds(&mut self, library: EId<LibraryElement>, check_exports: bool) -> bool {
        let ctx = self.ctx;
        let data = ctx.get(library);
        let declares = |e: ElementId| {
            ctx.element_data(e)
                .is_some_and(|d| d.name == Some(self.name))
        };
        if dump::library_uri(ctx, library).starts_with(&self.prefix)
            && (data.classes.iter().any(|c| declares(c.raw()))
                || data.mixins.iter().any(|m| declares(m.raw())))
        {
            return true;
        }
        let fragment = ctx.fragment(data.first_fragment());
        let directives: Vec<(&DirectiveUri, &[NamespaceCombinator])> = if check_exports {
            let exports = fragment.library_exports.iter();
            exports
                .map(|e| (&e.directive.uri, e.combinators.as_slice()))
                .collect()
        } else {
            let imports = fragment.library_imports.iter();
            imports
                .map(|i| (&i.directive.uri, i.combinators.as_slice()))
                .collect()
        };
        for (uri, combinators) in directives {
            let Some(target) = library_of(uri) else {
                continue;
            };
            let (mut hide, mut show) = (Vec::new(), Vec::new());
            for c in combinators {
                match c {
                    NamespaceCombinator::Hide { hidden_names, .. } => hide.extend(hidden_names),
                    NamespaceCombinator::Show { shown_names, .. } => show.extend(shown_names),
                }
            }
            let sorted = |names: &[Name]| {
                let mut v: Vec<String> =
                    names.iter().map(|n| ctx.name_str(*n).to_owned()).collect();
                v.sort();
                v.dedup();
                v
            };
            if !self
                .visited
                .insert((target.raw(), sorted(&hide), sorted(&show)))
            {
                continue;
            }
            let visible = (show.is_empty() && hide.is_empty())
                || (!hide.is_empty() && !hide.contains(&self.name))
                || show.contains(&self.name);
            // Always descend: a visit under a hiding directive marks its
            // exports as visited.
            if self.finds(target, true) && visible {
                return true;
            }
        }
        false
    }
}

/// `ElementAnnotation.toSource()`.
pub fn source_of(ast: &Ast, node: impl Into<NodeId>) -> String {
    to_source(ast, node)
}
