//! Port of the freezed generator, versions 2.2.0 to 4.0.3.
//!
//! Each module names the Dart file that it is ported from. The output is
//! byte-identical to freezed; see `QUIRKS.md` for behavior that is kept on
//! purpose.

pub mod config;
mod copy_with;
mod model;
mod parse;
mod prototypes;
mod semantic;
mod templates;
mod v3;

use anyhow::{Result, ensure};
use drr_core::constants::Constants;
use drr_core::generator::{Generator, Input, Kind};
use drr_core::output;
use drr_core::package::{BuilderConfig, Package};
use drr_core::run::FREEZED_EXTENSION;
use drr_core::source::Writes;

pub use config::Config;

/// The behaviors of `package:freezed` 2.2.0 to 4.0.3, each named after the
/// first release that has it. The modules name the source of 2.5.2; what other
/// releases do differently is marked where it happens.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum Version {
    V2_2_0,
    V2_3_0,
    V2_3_1,
    V2_3_2,
    V2_3_3,
    V2_3_4,
    V2_3_5,
    V2_4_3,
    V2_4_4,
    V2_4_6,
    V2_4_7,
    V2_4_8,
    V2_5_0,
    V2_5_1,
    V2_5_2,
    V2_5_3,
    V2_5_5,
    V2_5_6,
    V2_5_8,
    V3_0_0,
    V3_0_1,
    V3_0_2,
    V3_0_5,
    V3_1_0,
    V4_0_0,
    V4_0_1,
    V4_0_2,
}

pub const VERSIONS: &[(&str, Version)] = &[
    ("2.2.0", Version::V2_2_0),
    ("2.2.1", Version::V2_2_0),
    ("2.3.0", Version::V2_3_0),
    ("2.3.1", Version::V2_3_1),
    ("2.3.2", Version::V2_3_2),
    ("2.3.3", Version::V2_3_3),
    ("2.3.4", Version::V2_3_4),
    ("2.3.5", Version::V2_3_5),
    ("2.4.1", Version::V2_3_5),
    ("2.4.2", Version::V2_3_5),
    ("2.4.3", Version::V2_4_3),
    ("2.4.4", Version::V2_4_4),
    ("2.4.5", Version::V2_4_4),
    ("2.4.6", Version::V2_4_6),
    ("2.4.7", Version::V2_4_7),
    ("2.4.8", Version::V2_4_8),
    ("2.5.0", Version::V2_5_0),
    ("2.5.1", Version::V2_5_1),
    ("2.5.2", Version::V2_5_2),
    ("2.5.3", Version::V2_5_3),
    ("2.5.4", Version::V2_5_3),
    ("2.5.5", Version::V2_5_5),
    ("2.5.6", Version::V2_5_6),
    ("2.5.7", Version::V2_5_6),
    ("2.5.8", Version::V2_5_8),
    ("3.0.0", Version::V3_0_0),
    ("3.0.1", Version::V3_0_1),
    ("3.0.2", Version::V3_0_2),
    ("3.0.3", Version::V3_0_2),
    ("3.0.4", Version::V3_0_2),
    ("3.0.5", Version::V3_0_5),
    ("3.0.6", Version::V3_0_5),
    ("3.1.0", Version::V3_1_0),
    ("3.2.0", Version::V3_1_0),
    ("3.2.1", Version::V3_1_0),
    ("3.2.2", Version::V3_1_0),
    ("3.2.3", Version::V3_1_0),
    ("3.2.4", Version::V3_1_0),
    ("3.2.5", Version::V3_1_0),
    ("4.0.0", Version::V4_0_0),
    ("4.0.1", Version::V4_0_1),
    ("4.0.2", Version::V4_0_2),
    ("4.0.3", Version::V4_0_2),
];

const HEADER: &str = "// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target";

/// The generator, when [package] uses freezed.
pub fn load(package: &Package) -> Result<Option<Box<dyn Generator>>> {
    if package.locked_version("freezed").is_none() {
        return Ok(None);
    }
    let version = package.require_version("freezed", VERSIONS)?;
    let builder = package.builder_config("freezed", "freezed")?;
    if builder.options.contains_key("build_extensions") {
        for file in package.dart_files()? {
            let text = std::fs::read_to_string(package.root.join(&file)).unwrap_or_default();
            ensure!(
                !["@freezed", "@Freezed(", "@unfreezed"]
                    .iter()
                    .any(|a| text.contains(a)),
                "build.yaml: `build_extensions` of freezed is not supported"
            );
        }
    }
    if package.is_older("freezed_annotation", [2, 4, 1]) {
        for name in ["map", "when"] {
            let is_bool = builder.options.get(name).is_some_and(|v| v.is_bool());
            ensure!(
                !is_bool,
                "build.yaml: `{name}: true` or `false` needs freezed_annotation 2.4.1"
            );
        }
    }
    let mut config = Config::from_yaml(&builder.options, version)?;
    config.invalid_is_dynamic = package.is_older("analyzer", [5, 13, 0]);
    config.knows_extension_types = !package.is_older("analyzer", [6, 0, 0]);
    config.writes = Writes::of(package);
    Ok(Some(Box::new(Freezed { builder, config })))
}

struct Freezed {
    builder: BuilderConfig,
    config: Config,
}

impl Generator for Freezed {
    fn builder(&self) -> &BuilderConfig {
        &self.builder
    }

    fn kind(&self) -> Kind {
        Kind::File(FREEZED_EXTENSION)
    }

    fn annotations(&self) -> &'static [&'static str] {
        &["freezed", "unfreezed", "Freezed("]
    }

    fn generate(&self, input: &Input<'_, '_>) -> Result<Option<String>> {
        input.with_constants(|constants| {
            if self.config.version >= Version::V3_0_0 {
                v3::generate(input, constants, &self.config)
            } else {
                generate(input, constants, &self.config)
            }
        })
    }
}

fn generate(
    input: &Input<'_, '_>,
    constants: &Constants<'_>,
    config: &Config,
) -> Result<Option<String>> {
    let ctx = &constants.ctx();
    let parser = parse::Parser::new(ctx, constants, input.library, config);
    let global = parser.global_data();
    let classes = parser.parse(global)?;
    if classes.is_empty() {
        return Ok(None);
    }
    let mut body = String::new();
    for value in templates::generate_for_all(config.version) {
        body.push_str(&value);
        body.push('\n');
    }
    for data in &classes {
        for value in templates::generate_for_data(global, data) {
            body.push_str(&value);
            body.push('\n');
        }
    }
    let source = output::part_file(
        &if config.version >= Version::V2_3_0 {
            format!("{HEADER}, unnecessary_question_mark")
        } else {
            HEADER.to_owned()
        },
        input.language_override(),
        input.part_of,
        "FreezedGenerator",
        &body,
    );
    if !config.format {
        return Ok(Some(source));
    }
    output::format(&source, input.release).map(Some)
}
