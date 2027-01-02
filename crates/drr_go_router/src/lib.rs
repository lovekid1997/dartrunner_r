//! Port of go_router_builder 4.0.0 to 4.5.5.

mod path;
mod route;
mod types;

use anyhow::{Context, Result, bail, ensure};
use dartr_element::{EId, ElementId, InterfaceElement, Tag};
use dartr_typesystem::TypeExt;
use drr_core::constants::{Constants, Value, class_of};
use drr_core::element::{
    all_supertypes, annotation_class, is_named, metadata, other_annotation_classes,
    top_level_elements,
};
use drr_core::generator::{Generator, Input, Kind};
use drr_core::output;
use drr_core::package::{BuilderConfig, Package};
use drr_core::source::Writes;

use crate::route::{Route, Writer};
use crate::types::Types;

/// The behaviors of `package:go_router_builder`.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum Version {
    V4_0_0,
    /// No empty lines in the call for a relative route.
    V4_0_1,
    /// `CustomParameterCodec`, and classes with `toJson`.
    V4_1_0,
    V4_1_1,
    /// The name of a type loses only its last `?`.
    V4_1_2,
    /// `TypedQueryParameter.name`.
    V4_2_0,
    /// `TypedQueryParameter.encoder`, `decoder` and `compare`.
    V4_3_0,
    /// `hasOverriddenOnExit`.
    V4_4_0,
    /// The option `duplicate_route_paths`.
    V4_5_0,
    /// Groups inside of the constraint of a path parameter.
    V4_5_4,
    /// A child path with a `/` at the start belongs to its parent.
    V4_5_5,
}

pub const VERSIONS: &[(&str, Version)] = &[
    ("4.0.0", Version::V4_0_0),
    ("4.0.1", Version::V4_0_1),
    ("4.1.0", Version::V4_1_0),
    ("4.1.1", Version::V4_1_1),
    ("4.1.2", Version::V4_1_2),
    ("4.1.3", Version::V4_1_2),
    ("4.2.0", Version::V4_2_0),
    ("4.2.1", Version::V4_2_0),
    ("4.3.0", Version::V4_3_0),
    ("4.3.1", Version::V4_3_0),
    ("4.4.0", Version::V4_4_0),
    ("4.4.1", Version::V4_4_0),
    ("4.5.0", Version::V4_5_0),
    ("4.5.2", Version::V4_5_0),
    ("4.5.3", Version::V4_5_0),
    ("4.5.4", Version::V4_5_4),
    ("4.5.5", Version::V4_5_5),
];

const NAME: &str = "go_router_builder";

/// All annotations and their classes are in this library.
const ROUTE_DATA: &str = "package:go_router/src/route_data.dart";

/// `_annotations`: what the class with the annotation must extend.
const ANNOTATIONS: [(&str, &str); 5] = [
    ("TypedGoRoute", "GoRouteData"),
    ("TypedRelativeGoRoute", "RelativeGoRouteData"),
    ("TypedShellRoute", "ShellRouteData"),
    ("TypedStatefulShellBranch", "StatefulShellBranchData"),
    ("TypedStatefulShellRoute", "StatefulShellRouteData"),
];

/// The generator, when [package] uses a supported version of
/// go_router_builder. With another one, it counts as a builder that is not
/// ported: only the libraries with its annotations are refused.
pub fn load(package: &Package) -> Result<Option<Box<dyn Generator>>> {
    let locked = package.locked_version(NAME);
    let Some(&(_, version)) = VERSIONS.iter().find(|(v, _)| Some(*v) == locked) else {
        return Ok(None);
    };
    let builder = package.builder_config(NAME, NAME)?;
    let refuses_duplicates = match builder.options.get("duplicate_route_paths") {
        Some(value) if version >= Version::V4_5_0 && !value.is_null() => match value.as_str() {
            Some("error") => true,
            Some("ignore" | "warning") => false,
            _ => bail!(
                "build.yaml: `duplicate_route_paths` of {NAME} must be one of ignore, warning, \
                 error"
            ),
        },
        _ => false,
    };
    Ok(Some(Box::new(GoRouter {
        builder,
        version,
        refuses_duplicates,
        writes: Writes::of(package),
    })))
}

struct GoRouter {
    builder: BuilderConfig,
    version: Version,
    refuses_duplicates: bool,
    writes: Writes,
}

impl Generator for GoRouter {
    fn builder(&self) -> &BuilderConfig {
        &self.builder
    }

    fn kind(&self) -> Kind {
        Kind::Shared("go_router")
    }

    fn annotations(&self) -> &'static [&'static str] {
        &[
            "TypedGoRoute<",
            "TypedRelativeGoRoute<",
            "TypedShellRoute<",
            "TypedStatefulShellBranch<",
            "TypedStatefulShellRoute<",
        ]
    }

    fn generate(&self, input: &Input<'_, '_>) -> Result<Option<String>> {
        input.with_constants(|constants| {
            let found = annotated(constants, input)?;
            if found.is_empty() {
                return Ok(None);
            }
            let types = Types {
                constants,
                version: self.version,
                writes: self.writes,
            };
            let writer = Writer::new(types, input);
            let mut routes = Vec::new();
            for (class, annotation) in &found {
                let ctx = constants.ctx();
                let name = ctx.element_name(class.raw()).unwrap_or_default();
                let route = Route::read(&types, annotation, *class);
                routes.push(route.with_context(|| format!("class `{name}`"))?);
            }
            if self.refuses_duplicates {
                route::refuse_duplicates(&routes, &types)?;
            }
            // Two sets.
            let (mut getters, mut members) = (Vec::new(), Vec::new());
            let add = |list: &mut Vec<String>, text: String| {
                if !list.contains(&text) {
                    list.push(text);
                }
            };
            for route in &routes {
                for member in writer.members(route)? {
                    add(&mut members, member);
                }
                add(&mut getters, types::getter_name(route.class_name(&types)));
            }
            let getters: String = getters.iter().map(|g| format!("{g},\n")).collect();
            let code = format!(
                "List<RouteBase> get $appRoutes => [\n{getters}];\n\n\n{}",
                members.join("\n\n")
            );
            output::shared_part("GoRouterGenerator", &code, input.release).map(Some)
        })
    }
}

/// The classes with a route, and the value of the first annotation of each.
fn annotated(
    constants: &Constants<'_>,
    input: &Input<'_, '_>,
) -> Result<Vec<(EId<InterfaceElement>, Value)>> {
    let ctx = constants.ctx();
    let library = input.library.element;
    let is = |class: ElementId, name: &str| is_named(&ctx, class, ROUTE_DATA, name);
    let is_route = |class: EId<InterfaceElement>| {
        let all = all_supertypes(&ctx, class);
        let mut all = std::iter::once(class).chain(all);
        all.any(|c| ANNOTATIONS.iter().any(|(name, _)| is(c.raw(), name)))
    };
    let mut out = Vec::new();
    for element in top_level_elements(&ctx, library) {
        let annotations = metadata(&ctx, element);
        let classes = annotations.iter().map(|a| annotation_class(&ctx, a));
        let found = { classes }.position(|c| c.is_some_and(is_route));
        if let Some(index) = found {
            out.push((element, index));
        }
    }
    let others = other_annotation_classes(&ctx, library);
    ensure!(
        !others.into_iter().any(is_route),
        "the annotation of a route can only be applied to classes"
    );
    if out.is_empty() {
        return Ok(Vec::new());
    }
    let class = |(element, index): (ElementId, usize)| {
        let value = constants.annotation(element, index)?;
        let found = class_of(&ctx, &value);
        let found = ANNOTATIONS
            .iter()
            .find(|(name, _)| found.is_some_and(|c| is(c.raw(), name)));
        let (annotation, data) = found.context("a subclass of the annotation of a route")?;
        let class = (element.tag() == Tag::Class)
            .then(|| element.cast::<InterfaceElement>())
            .flatten()
            .with_context(|| {
                format!("The @{annotation} annotation can only be applied to classes.")
            })?;
        ensure!(
            (all_supertypes(&ctx, class).iter()).any(|c| is(c.raw(), data)),
            "The @{annotation} annotation can only be applied to classes that extend or \
             implement `{data}`."
        );
        Ok((class, value))
    };
    out.into_iter().map(class).collect()
}
