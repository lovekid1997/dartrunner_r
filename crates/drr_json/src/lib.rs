//! Port of json_serializable 6.5.4 to 6.15.2: `lib/src/json_part_builder.dart`,
//! `json_serializable_generator.dart`, `json_enum_generator.dart` and
//! `json_literal_generator.dart`.
//!
//! The modules name the source of 6.9.0; what older versions do differently
//! is marked where it happens.

mod class;
mod config;
mod decode;
mod encode;
mod enums;
mod fields;
mod helpers;
mod literal;
mod meta;
mod schema;
mod types;

use std::path::Path;

use anyhow::{Context, Result, bail};
use dartr_element::{Ctx, EId, ElementId, InterfaceElement};
use dartr_typesystem::TypeExt;
use drr_core::constants::{Constants, peek, peek_string};
use drr_core::element::{other_annotation_classes, unit_of};
use drr_core::generator::{Generator, Input, Kind};
use drr_core::output;
use drr_core::package::{BuilderConfig, Package, from_os, normalized, to_os};

use crate::config::ClassConfig;

/// The behaviors of `package:json_serializable`.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum Version {
    V6_5_4,
    V6_6_0,
    V6_6_1,
    V6_6_2,
    /// Also 6.7.1.
    V6_7_0,
    V6_8_0,
    /// To 6.9.3.
    V6_9_0,
    /// Also 6.9.5.
    V6_9_4,
    V6_10_0,
    /// Also 6.11.1.
    V6_11_0,
    /// Also 6.11.3 and 6.11.4.
    V6_11_2,
    V6_12_0,
    V6_13_0,
    /// Also 6.13.2.
    V6_13_1,
    /// Also 6.14.1.
    V6_14_0,
    /// Also 6.15.1.
    V6_15_0,
    V6_15_2,
}

pub const VERSIONS: &[(&str, Version)] = &[
    ("6.5.4", Version::V6_5_4),
    ("6.6.0", Version::V6_6_0),
    ("6.6.1", Version::V6_6_1),
    ("6.6.2", Version::V6_6_2),
    ("6.7.0", Version::V6_7_0),
    ("6.7.1", Version::V6_7_0),
    ("6.8.0", Version::V6_8_0),
    ("6.9.0", Version::V6_9_0),
    ("6.9.1", Version::V6_9_0),
    ("6.9.2", Version::V6_9_0),
    ("6.9.3", Version::V6_9_0),
    ("6.9.4", Version::V6_9_4),
    ("6.9.5", Version::V6_9_4),
    ("6.10.0", Version::V6_10_0),
    ("6.11.0", Version::V6_11_0),
    ("6.11.1", Version::V6_11_0),
    ("6.11.2", Version::V6_11_2),
    ("6.11.3", Version::V6_11_2),
    ("6.11.4", Version::V6_11_2),
    ("6.12.0", Version::V6_12_0),
    ("6.13.0", Version::V6_13_0),
    ("6.13.1", Version::V6_13_1),
    ("6.13.2", Version::V6_13_1),
    ("6.14.0", Version::V6_14_0),
    ("6.14.1", Version::V6_14_0),
    ("6.15.0", Version::V6_15_0),
    ("6.15.1", Version::V6_15_0),
    ("6.15.2", Version::V6_15_2),
];

/// The generator, when [package] uses json_serializable.
pub fn load(package: &Package) -> Result<Option<Box<dyn Generator>>> {
    let name = "json_serializable";
    if package.locked_version(name).is_none() {
        return Ok(None);
    }
    let version = package.require_version(name, VERSIONS)?;
    let builder = package.builder_config(name, name)?;
    let mut defaults = ClassConfig::from_options(&builder.options, version)?;
    defaults.old_analyzer = package.is_older("analyzer", [6, 5, 0]);
    defaults.record_const = !package.is_older("analyzer", [14, 7, 0]);
    defaults.record_comma = !package.is_older("analyzer", [14, 8, 0]);
    Ok(Some(Box::new(JsonSerializable {
        builder,
        version,
        defaults,
    })))
}

struct JsonSerializable {
    builder: BuilderConfig,
    version: Version,
    /// From `build.yaml`.
    defaults: config::Options,
}

impl Generator for JsonSerializable {
    fn builder(&self) -> &BuilderConfig {
        &self.builder
    }

    fn kind(&self) -> Kind {
        Kind::Shared("json_serializable")
    }

    fn annotations(&self) -> &'static [&'static str] {
        &["JsonSerializable("]
    }

    fn generate(&self, input: &Input<'_, '_>) -> Result<Option<String>> {
        if input.language_override().is_some_and(|v| v < (2, 12)) {
            bail!("a library without null safety is not supported");
        }
        input.with_constants(|constants| self.library(constants, input))
    }
}

/// The elements of a library that have an annotation of one generator.
struct Annotated {
    element: ElementId,
    name: String,
}

impl JsonSerializable {
    fn library(&self, constants: &Constants<'_>, input: &Input<'_, '_>) -> Result<Option<String>> {
        let ctx = &constants.ctx();
        let library = ctx.get(input.library.element);
        let classes = library.classes.iter().map(|e| e.raw());
        let enums = library.enums.iter().map(|e| e.raw());
        let others: Vec<ElementId> = (library.mixins.iter().map(|e| e.raw()))
            .chain(library.extensions.iter().map(|e| e.raw()))
            .chain(library.type_aliases.iter().map(|e| e.raw()))
            .chain(library.top_level_variables.iter().map(|e| e.raw()))
            .chain(library.extension_types.iter().map(|e| e.raw()))
            .chain(library.top_level_functions.iter().map(|e| e.raw()))
            .collect();
        // The original accepts this annotation on everything.
        let extensions = || library.extensions.iter().map(|e| e.raw());
        let extension_types = || library.extension_types.iter().map(|e| e.raw());
        let functions = || library.top_level_functions.iter().map(|e| e.raw());
        let variables = || library.top_level_variables.iter().map(|e| e.raw());
        let mixins = || library.mixins.iter().map(|e| e.raw());
        let aliases = || library.type_aliases.iter().map(|e| e.raw());
        let getters = || library.getters.iter().map(|e| e.raw());
        // `allElements` of source_gen, which is different since 3.0.0.
        let is_new = self.version >= Version::V6_10_0;
        let all: Vec<ElementId> = if is_new {
            (classes.clone().chain(enums.clone()))
                .chain(extensions().chain(extension_types()))
                .chain(getters().chain(mixins()))
                .chain(library.setters.iter().map(|e| e.raw()))
                .chain(functions().chain(variables()).chain(aliases()))
                .collect()
        } else {
            (getters().chain(classes.clone()).chain(enums.clone()))
                .chain(extensions().chain(extension_types()))
                .chain(functions().chain(mixins()))
                .chain(variables().chain(aliases()))
                .collect()
        };
        let serializable = |e| annotated(ctx, e, "json_serializable", "JsonSerializable");
        let json_enum = |e| annotated(ctx, e, "json_enum", "JsonEnum");

        for element in enums.clone().chain(others.iter().copied()) {
            if serializable(element) {
                bail!("`@JsonSerializable` can only be used on classes.");
            }
        }
        for element in classes.clone().chain(others.iter().copied()) {
            if json_enum(element) {
                bail!("`@JsonEnum` can only be used on enum elements.");
            }
        }

        for class in other_annotation_classes(ctx, input.library.element) {
            if meta::is_json_class(ctx, class, "json_serializable", "JsonSerializable") {
                bail!("`@JsonSerializable` can only be used on classes.");
            }
            if meta::is_json_class(ctx, class, "json_enum", "JsonEnum") {
                bail!("`@JsonEnum` can only be used on enum elements.");
            }
        }

        // The sections of both generators go into one set.
        let mut values: Vec<String> = Vec::new();
        let mut add = |value: String| {
            let value = value.trim().to_owned();
            if !value.is_empty() && !values.contains(&value) {
                values.push(value);
            }
        };
        for element in classes.filter(|&e| serializable(e)) {
            let class: EId<InterfaceElement> = element.cast().context("not a class")?;
            let name = ctx.element_name(element).unwrap_or_default();
            let outputs = class::generate(constants, self.version, &self.defaults, class)
                .with_context(|| format!("class {name}"))?;
            outputs.into_iter().for_each(&mut add);
        }
        for element in enums.filter(|&e| json_enum(e)) {
            let class: EId<InterfaceElement> = element.cast().context("not an enum")?;
            if let Some(map) = enums::standalone_map(constants, self.version, class)? {
                add(map);
            }
        }

        let mut literals: Vec<String> = Vec::new();
        let mut literal_elements: Vec<ElementId> = all
            .into_iter()
            .filter(|&e| annotated(ctx, e, "json_literal", "JsonLiteral"))
            .collect();
        if !is_new {
            // File by file.
            literal_elements.sort_by_key(|&e| unit_of(ctx, input.library.element, e));
        }
        for element in literal_elements {
            let annotated = Annotated {
                element,
                name: ctx.element_name(element).unwrap_or_default().to_owned(),
            };
            input.reads_more();
            let literal = json_literal(constants, &annotated, input)
                .with_context(|| format!("`{}`", annotated.name))?;
            if !literals.contains(&literal) {
                literals.push(literal);
            }
        }

        let sections = [
            ("JsonSerializableGenerator", values.join("\n\n")),
            ("JsonLiteralGenerator", literals.join("\n\n")),
        ];
        let sections: Vec<(&str, &str)> = sections
            .iter()
            .filter(|(_, output)| !output.is_empty())
            .map(|(name, output)| (*name, output.as_str()))
            .collect();
        if sections.is_empty() {
            return Ok(None);
        }
        output::shared_parts(&sections, input.release).map(Some)
    }
}

/// Whether [element] has an annotation of class [name] of
/// `package:json_annotation`.
fn annotated(ctx: &Ctx<'_>, element: ElementId, file: &str, name: &str) -> bool {
    meta::classes_of(ctx, element)
        .into_iter()
        .any(|c| meta::is_json_class(ctx, c, file, name))
}

fn json_literal(
    constants: &Constants<'_>,
    annotated: &Annotated,
    input: &Input<'_, '_>,
) -> Result<String> {
    let ctx = &constants.ctx();
    let annotation = meta::first(constants, annotated.element, "json_literal", "JsonLiteral")?
        .context("@JsonLiteral has no value")?;
    let path = peek_string(&annotation, "path")?.context("@JsonLiteral has no path")?;
    // On Windows, `/a` has no drive, but `package:path` says that it is absolute.
    if Path::new(&path).has_root() {
        bail!("`annotation.path` must be relative path to the source file.");
    }
    let library = to_os(&input.library.path);
    let folder = library.parent().context("no folder")?;
    let file = normalized(&folder.join(&path));
    if (input.is_hidden)(&from_os(&file)) {
        bail!("{path} is not in the sources of the package");
    }
    let text = std::fs::read_to_string(&file)
        .with_context(|| format!("cannot read {}", file.display()))?;
    let text = text.strip_prefix('\u{feff}').unwrap_or(&text);
    let content = literal::parse_json(text).with_context(|| format!("invalid JSON in {path}"))?;
    let as_const = peek(&annotation, "asConst").and_then(|v| v.to_bool_value());
    let marked = if as_const == Some(true) {
        "const"
    } else {
        "final"
    };
    let name = ctx.element_name(annotated.element).unwrap_or_default();
    Ok(format!(
        "{marked} _${name}JsonLiteral = {};",
        content.to_dart()?
    ))
}
