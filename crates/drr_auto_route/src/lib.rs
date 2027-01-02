//! Port of auto_route_generator 9.0.0 to 10.7.0: the builders for routes and for
//! routers.

mod emit;
mod model;
mod resolve;

use std::path::PathBuf;

use anyhow::{Context, Result, anyhow, bail};
use drr_core::emit::CodeBuilder;
use drr_core::generator::{Collected, Collection, Generator, Input, Kind};
use drr_core::importer::Importer;
use drr_core::output;
use drr_core::package::{BuilderConfig, Package, from_os};
use drr_core::source::Writes;

use crate::emit::Emitter;
use crate::model::{Element, Route, Router, Summary};
use crate::resolve::Resolver;

/// The behaviors of `package:auto_route_generator`.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum Version {
    V9_0_0,
    V9_3_0,
    V10_0_0,
    V10_1_0,
    V10_2_5,
    V10_3_0,
    V10_7_0,
}

pub const VERSIONS: &[(&str, Version)] = &[
    ("9.0.0", Version::V9_0_0),
    ("9.3.0", Version::V9_3_0),
    ("9.3.1", Version::V9_3_0),
    ("10.0.0", Version::V10_0_0),
    ("10.0.1", Version::V10_0_0),
    ("10.1.0", Version::V10_1_0),
    ("10.2.1", Version::V10_1_0),
    ("10.2.2", Version::V10_1_0),
    ("10.2.3", Version::V10_1_0),
    ("10.2.4", Version::V10_1_0),
    ("10.2.5", Version::V10_2_5),
    ("10.2.6", Version::V10_2_5),
    ("10.3.0", Version::V10_3_0),
    ("10.3.1", Version::V10_3_0),
    ("10.4.0", Version::V10_3_0),
    ("10.5.0", Version::V10_3_0),
    ("10.6.0", Version::V10_3_0),
    ("10.7.0", Version::V10_7_0),
];

const ROUTE_PAGE: &str = "RoutePage";
const ROUTER_CONFIG: &str = "AutoRouterConfig";

struct AutoRoute {
    /// Finds the routes.
    builder: BuilderConfig,
    /// Writes the `.gr.dart` files.
    config: BuilderConfig,
    version: Version,
    /// The option `ignore_for_file`.
    ignored: Vec<String>,
    root: PathBuf,
    /// [root](AutoRoute::root) as in the paths of libraries.
    root_path: String,
    package: String,
    writes: Writes,
    is_old_analyzer: bool,
    style: CodeBuilder,
    release: output::Release,
}

const NAME: &str = "auto_route_generator";

/// The locked version, when the package uses the generator and it is not one of
/// [VERSIONS].
pub fn unsupported_version(package: &Package) -> Result<Option<&str>> {
    let version = package.locked_version(NAME);
    let version = version.filter(|v| !VERSIONS.iter().any(|(known, _)| known == v));
    let is_on = |name: &str| {
        let is_known = package.has_builder(&format!("{NAME}:{name}"));
        Ok::<_, anyhow::Error>(is_known && package.builder_config(NAME, name)?.enabled)
    };
    match version {
        Some(version) if is_on("auto_router_generator")? => Ok(Some(version)),
        _ => Ok(None),
    }
}

/// The generator, when [package] uses a supported version of
/// auto_route_generator. With another one, the other generators still run.
pub fn load(package: &Package) -> Result<Option<Box<dyn Generator>>> {
    let name = NAME;
    let locked = package.locked_version(name);
    let Some((_, version)) = VERSIONS.iter().find(|(v, _)| Some(*v) == locked) else {
        return Ok(None);
    };
    let builder = package.builder_config(name, "auto_route_generator")?;
    let config = package.builder_config(name, "auto_router_generator")?;
    for config in [&builder, &config] {
        if config
            .options
            .get("build_extensions")
            .is_some_and(|v| !v.is_null())
        {
            bail!("build.yaml: {name} does not support `build_extensions`");
        }
    }
    let ignored = match config.options.get("ignore_for_file") {
        Some(value) if !value.is_null() => {
            let names = value
                .as_sequence()
                .into_iter()
                .flatten()
                .map(|v| v.as_str());
            let names: Option<Vec<&str>> = names.collect();
            names.filter(|_| value.is_sequence()).with_context(|| {
                format!("build.yaml: `ignore_for_file` of {name} must be a list of names")
            })?
        }
        _ => Vec::new(),
    };
    // As a set.
    let mut unique: Vec<String> = Vec::new();
    for name in ignored {
        if !unique.iter().any(|u| u == name) {
            unique.push(name.to_owned());
        }
    }
    Ok(Some(Box::new(AutoRoute {
        builder,
        ignored: unique,
        config,
        version: *version,
        root: package.root.clone(),
        root_path: from_os(&package.root),
        package: package.name.clone(),
        writes: Writes::of(package),
        is_old_analyzer: package.is_older("analyzer", [6, 5, 0]),
        style: CodeBuilder::of(package),
        release: output::release(package),
    })))
}

fn without_extension(file: &str) -> &str {
    file.strip_suffix(".dart").unwrap_or(file)
}

/// `_assetToPackage`.
fn asset_to_package(uri: &str) -> String {
    let Some(path) = uri.strip_prefix("asset:") else {
        return uri.to_owned();
    };
    let segments: Vec<&str> = path.split('/').collect();
    match segments.iter().position(|&s| s == "lib") {
        Some(at) if at > 0 && at + 1 < segments.len() => {
            format!(
                "package:{}/{}",
                segments[at - 1],
                segments[at + 1..].join("/")
            )
        }
        _ => uri.to_owned(),
    }
}

impl Generator for AutoRoute {
    fn builder(&self) -> &BuilderConfig {
        &self.builder
    }

    /// The file with the router needs only the second builder.
    fn matches(&self, file: &str) -> bool {
        self.builder.matches(file) || self.config.matches(file)
    }

    fn kind(&self) -> Kind {
        Kind::Library(drr_core::run::ROUTER_EXTENSION)
    }

    fn annotations(&self) -> &'static [&'static str] {
        &[ROUTE_PAGE, ROUTER_CONFIG]
    }

    fn collects(&self) -> bool {
        true
    }

    fn generate(&self, input: &Input<'_, '_>) -> Result<Option<String>> {
        let summary = input.with_constants(|constants| {
            let resolver = Resolver {
                constants,
                version: self.version,
                writes: self.writes,
                is_old_analyzer: self.is_old_analyzer,
            };
            resolver.summary(input)
        })?;
        if summary.routes.is_empty() && summary.router.is_none() {
            return Ok(None);
        }
        Ok(Some(serde_json::to_string(&summary)?))
    }

    fn collect(&self, collection: &Collection<'_>) -> Collected {
        let mut out = Collected::default();
        let mut texts: Vec<_> = collection.texts.iter().collect();
        let places = drr_core::listing::places(&self.root, texts.iter().map(|t| t.0.as_str()));
        texts.sort_by_key(|t| places.get(&t.0).copied());
        let mut routes: Vec<(&str, Result<Vec<Route<String>>>)> = Vec::new();
        let mut routers: Vec<(&str, Router)> = Vec::new();
        for (file, text) in texts {
            let summary = match text {
                Ok(None) => continue,
                Ok(Some(text)) => serde_json::from_str::<Summary>(text).map_err(Into::into),
                Err(error) => Err(anyhow!("{error:#}")),
            };
            match summary {
                Ok(summary) => {
                    if self.builder.matches(file) && !summary.routes.is_empty() {
                        routes.push((file, Ok(self.import(collection, file, &summary.routes))));
                    }
                    if let Some(router) = summary.router.filter(|_| self.config.matches(file)) {
                        routers.push((file, router));
                    }
                }
                Err(error) => {
                    // The original goes on without this library, but the build
                    // fails.
                    out.outputs.push((
                        format!("{}.route.json", without_extension(file)),
                        Err(error),
                    ));
                    routes.push((file, Err(anyhow!("it needs {file}, which has an error"))));
                }
            }
        }
        for (file, router) in &routers {
            let output = self.output(file);
            let existing = (collection.existing)(&output);
            let result = self.write(file, router, &routes, existing.as_deref());
            out.outputs.push((output, result.map(Some)));
        }
        out
    }
}

impl AutoRoute {
    /// Finds the imports for the types of the library [file].
    fn import(
        &self,
        collection: &Collection<'_>,
        file: &str,
        routes: &[Route<Element>],
    ) -> Vec<Route<String>> {
        let importer = Importer {
            exporters: (collection.exporters)(file),
            root: &self.root_path,
            package: &self.package,
        };
        let import = |element: &Element| self.import_of(element, &importer);
        routes.iter().map(|r| r.map(&import)).collect()
    }

    /// `resolveImport`.
    fn import_of(&self, element: &Element, importer: &Importer<'_>) -> Option<String> {
        if element.library == "dart:core" {
            return None;
        }
        // `_unPreferredImports`.
        let is_last = |uri: &str| match uri {
            "dart:ui" => true,
            "package:flutter/material.dart" | "package:flutter/cupertino.dart" => {
                self.version >= Version::V10_7_0
            }
            _ => false,
        };
        let all = importer.imports(element);
        let found = all.iter().find(|uri| !is_last(uri)).or_else(|| all.first());
        found.map(|uri| asset_to_package(uri))
    }

    /// `onGenerateContent`.
    fn write(
        &self,
        file: &str,
        router: &Router,
        routes: &[(&str, Result<Vec<Route<String>>>)],
        existing: Option<&str>,
    ) -> Result<String> {
        let mut all: Vec<Route<String>> = Vec::new();
        for (file, routes) in routes {
            let asset = format!("{}.route.json", without_extension(file));
            if router.folders.iter().any(|f| asset.starts_with(f.as_str())) {
                let routes = routes.as_ref().map_err(|e| anyhow!("{e}"))?;
                all.extend(routes.iter().cloned());
            }
        }
        let first = self.write_routes(file, router, all.clone())?;
        let Some(existing) = existing.filter(|e| *e != first) else {
            return Ok(first);
        };
        // Classes with the same name are in the order of the file system. The
        // present file can have the other one.
        all.reverse();
        let second = self.write_routes(file, router, all);
        Ok(second.ok().filter(|s| s == existing).unwrap_or(first))
    }

    fn write_routes(
        &self,
        file: &str,
        router: &Router,
        mut routes: Vec<Route<String>>,
    ) -> Result<String> {
        drr_core::sort::sort(&mut routes, &|a: &Route<String>, b| {
            a.class.encode_utf16().cmp(b.class.encode_utf16()) as i32
        });
        let emitter = Emitter {
            version: self.version,
            router,
            file: drr_core::run::file_name(file),
            ignored: &self.ignored,
            style: self.style,
        };
        let latest = self.release.with_latest_language();
        let code = output::format(&emitter.library(routes)?, latest)?;
        let line = format!("// {}", "*".repeat(74));
        let width = if self.version >= Version::V9_3_0 {
            "// dart format width=80\n"
        } else {
            ""
        };
        let code = format!(
            "{width}// GENERATED CODE - DO NOT MODIFY BY HAND\n\n{line}\n// AutoRouterGenerator\n{line}\n\n{code}"
        );
        let release = if self.version >= Version::V10_1_0 {
            self.release.with_language(router.language)
        } else {
            latest
        };
        output::format(&code, release)
    }
}

#[cfg(test)]
mod tests {
    use super::asset_to_package;

    #[test]
    fn assets() {
        for (uri, import) in [
            ("package:a/b.dart", "package:a/b.dart"),
            ("asset:a/test/b.dart", "asset:a/test/b.dart"),
            ("asset:a/test/lib/b/c.dart", "package:test/b/c.dart"),
            ("asset:a/test/lib", "asset:a/test/lib"),
        ] {
            assert_eq!(asset_to_package(uri), import);
        }
    }
}
