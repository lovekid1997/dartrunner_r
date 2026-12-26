//! The files of flutter_gen_runner: `assets.gen.dart`, `colors.gen.dart` and
//! `fonts.gen.dart`. Ported from flutter_gen_core 5.11.0 to 5.15.1.
//!
//! It reads the options and the assets, no Dart code. So it is no
//! `Generator`: it runs once for a package.

mod assets;
mod colors;
mod config;
mod image_size;
mod integrations;
mod naming;
mod svg_size;
mod version;

use anyhow::{Context, Result};
use dartr_project::paths;
use drr_core::output::{self, Release};
use drr_core::package::Package;
use drr_core::run::Output;

use config::Config;
use naming::camel_case;
use version::Version;

/// The versions that were compared with the original.
const VERSIONS: &[(&str, Version)] = &[
    ("5.11.0", ([5, 11, 0], true)),
    ("5.12.0", ([5, 12, 0], true)),
    ("5.13.0", ([5, 13, 0], true)),
    ("5.13.0+1", ([5, 13, 0], true)),
    ("5.14.0", ([5, 14, 0], true)),
    ("5.14.1", ([5, 14, 1], true)),
    ("5.15.0", ([5, 15, 0], true)),
    ("5.15.1", ([5, 15, 1], true)),
];

const HEADER: &str = "\
/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************


// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,\
unnecessary_import


";

/// The start of a class with only static members. Until 5.14, it is a normal
/// class with the private [constructor].
fn class_start(version: Version, name: &str, constructor: &str) -> String {
    if version.0 < [5, 15, 0] {
        format!("class {name} {{\n  {constructor}\n")
    } else {
        format!("abstract final class {name} {{\n")
    }
}

/// Whether [package] uses the generator.
pub fn is_used(package: &Package) -> bool {
    package.locked_version("flutter_gen_runner").is_some()
        && package.has_builder("flutter_gen_runner:flutter_gen_runner")
}

/// The version of the generator, when it is not one of [VERSIONS].
pub fn unsupported_version(package: &Package) -> Option<String> {
    let names = ["flutter_gen_runner", "flutter_gen_core"];
    let mut versions = names.iter().filter_map(|n| package.locked_version(n));
    let version = versions.find(|v| !VERSIONS.iter().any(|(known, _)| known == v));
    version.filter(|_| is_used(package)).map(str::to_owned)
}

/// The outputs for [package], when it uses the generator.
pub fn generate(package: &Package) -> Result<Vec<Output>> {
    let name = "flutter_gen_runner";
    if !is_used(package) {
        return Ok(Vec::new());
    }
    let runner = package.require_version(name, VERSIONS)?;
    // Not always the same: the runner 5.13.0 uses the core 5.12.0.
    let version = package.require_version("flutter_gen_core", VERSIONS)?;
    if !package.builder_config(name, name)?.enabled {
        return Ok(Vec::new());
    }
    if runner.0 >= [5, 14, 0] && !package.sources().has_pubspec("pubspec.yaml") {
        return Ok(Vec::new());
    }
    let config = Config::load(package, runner).context("the options of flutter_gen")?;
    let folder = config.text("output")?;
    let release = output::release(package).with_width(config.page_width);
    let release = if config.is_short_style {
        release.with_short_style()
    } else {
        release.with_latest_language()
    };
    let mut out = Vec::new();
    let mut add = |file: &str, code: Result<String>| {
        let path = paths::normalize(&paths::join(folder, file));
        out.push((path, code.and_then(|c| format(&c, release)).map(Some)));
    };
    if config.flag("assets.enabled")? && !config.assets()?.is_empty() {
        add("assets.gen.dart", assets_file(package, &config, version));
    }
    if config.flag("colors.enabled")? && !config.texts("colors.inputs")?.is_empty() {
        add("colors.gen.dart", colors_file(package, &config, version));
    }
    if config.flag("fonts.enabled")? && !config.font_families()?.is_empty() {
        add("fonts.gen.dart", fonts_file(&config, version));
    }
    Ok(out)
}

fn format(code: &str, release: Release) -> Result<String> {
    output::format(code, release)
}

fn assets_file(package: &Package, config: &Config, version: Version) -> Result<String> {
    let mut generator = assets::Generator::new(package, config, version)?;
    let classes = generator.classes()?;
    let (imports, others) = generator.integrations.code();
    let width = config.page_width;
    Ok(format!(
        "// dart format width={width}\n\n{HEADER}{imports}\n{classes}\n{others}\n"
    ))
}

fn colors_file(package: &Package, config: &Config, version: Version) -> Result<String> {
    let mut files = Vec::new();
    for path in config.texts("colors.inputs")? {
        let end = path.rsplit('.').next().unwrap_or_default().to_lowercase();
        if !["xml", "xsl"].contains(&end.as_str()) {
            anyhow::bail!("the colors of {path} are not XML");
        }
        let text = std::fs::read_to_string(package.root.join(path));
        let text = text.with_context(|| format!("cannot read {path}"))?;
        files.push((path.to_owned(), text));
    }
    let name = config.text("colors.outputs.class_name")?;
    let start = class_start(version, name, &format!("{name}._();"));
    let colors = colors::statements(&files)?;
    let width = config.page_width;
    Ok(format!(
        "// dart format width={width}\n{HEADER}import 'package:flutter/painting.dart';\n\
         import 'package:flutter/material.dart';\n\n{start}\n{colors}}}\n"
    ))
}

fn fonts_file(config: &Config, version: Version) -> Result<String> {
    let name = config.text("fonts.outputs.class_name")?;
    let mut out = class_start(version, name, &format!("{name}._();"));
    out.push('\n');
    let has_package = config.flag("fonts.outputs.package_parameter_enabled")?;
    if has_package {
        let package = config.package()?;
        out.push_str(&format!("static const String package = '{package}';\n\n"));
    }
    let mut families = config.font_families()?;
    families.sort_by(|a, b| a.encode_utf16().cmp(b.encode_utf16()));
    families.dedup();
    for family in families {
        let prefix = if has_package {
            "packages/$package/"
        } else {
            ""
        };
        out.push_str(&format!(
            "/// Font family: {family}\n    static const String {} = '{prefix}{family}';\n",
            camel_case(family)?
        ));
    }
    let width = config.page_width;
    Ok(format!("// dart format width={width}\n{HEADER}{out}}}\n"))
}
