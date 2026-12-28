//! `lib/src/builder/registrar_intermediate_builder.dart` and
//! `registrar_builder.dart`.

use std::path::PathBuf;

use anyhow::{Context, Result, anyhow, bail};
use drr_core::generator::{Collected, Collection, Generator, Input, Kind};
use drr_core::package::{BuilderConfig, Package};
use serde::{Deserialize, Serialize};
use serde_yaml_ng::Value as Yaml;

use crate::{
    Config, GenerateAdapters, NAME, Version, adapter_name, check_language, config, hive_type,
    hive_types, may_have, name_of, with_annotation,
};

const FILE: &str = "hive_registrar.g.dart";

pub fn load(package: &Package) -> Result<Option<Box<dyn Generator>>> {
    let Some(config) = config(package)? else {
        return Ok(None);
    };
    let registrar = package.builder_config(NAME, "hive_registrar_generator")?;
    if !registrar.enabled {
        return Ok(None);
    }
    Ok(Some(Box::new(Registrar {
        builder: package.builder_config(NAME, "hive_registrar_intermediate_generator")?,
        config,
        package: package.name.clone(),
        root: package.root.clone(),
    })))
}

struct Registrar {
    builder: BuilderConfig,
    config: Config,
    package: String,
    root: PathBuf,
}

/// `RegistrarIntermediate`.
#[derive(Serialize, Deserialize)]
struct Adapters {
    names: Vec<String>,
    /// Whether the registrar goes next to this file.
    is_location: bool,
}

impl Generator for Registrar {
    fn builder(&self) -> &BuilderConfig {
        &self.builder
    }

    fn kind(&self) -> Kind {
        Kind::Library(".hive_registrar.info")
    }

    fn annotations(&self) -> &'static [&'static str] {
        &["HiveType(", "GenerateAdapters("]
    }

    fn may_have_output(&self, _file: &str, text: &str) -> bool {
        may_have(text, &["HiveType", "GenerateAdapters"])
    }

    fn outputs(&self, file: &str) -> Vec<String> {
        let mut out = vec![self.output(file), format!("lib/{FILE}")];
        let beside = location(&self.uri(file));
        if !out.contains(&beside) {
            out.push(beside);
        }
        out
    }

    fn collects(&self) -> bool {
        true
    }

    fn generate(&self, input: &Input<'_, '_>) -> Result<Option<String>> {
        check_language(input)?;
        let types = hive_types(input.ctx, input.library.element, self.config)?;
        let mut names = input.with_constants(|constants| {
            let ctx = constants.ctx();
            let name = |&class| {
                let (_, name) = hive_type(constants, class)?;
                Ok(name.unwrap_or_else(|| adapter_name(name_of(&ctx, class.raw()))))
            };
            types.iter().map(name).collect::<Result<Vec<_>>>()
        })?;
        let version = self.config.version;
        let specs = with_annotation(input, |constants, value, source| {
            let ctx = &constants.ctx();
            let annotation = GenerateAdapters::read(ctx, value, source, version)?;
            let specs = annotation.specs.iter();
            Ok(specs
                .map(|s| {
                    adapter_name(if version >= Version::V1_9_2 {
                        name_of(ctx, s.class.raw())
                    } else {
                        &s.display
                    })
                })
                .collect::<Vec<_>>())
        })?;
        let is_location = specs.is_some();
        names.extend(specs.into_iter().flatten());
        if names.is_empty() {
            return Ok(None);
        }
        Ok(Some(serde_json::to_string(&Adapters {
            names,
            is_location,
        })?))
    }

    fn collect(&self, collection: &Collection<'_>) -> Collected {
        let mut out = Collected::default();
        let (mut uris, mut names) = (Vec::new(), Vec::new());
        let mut locations = Vec::new();
        let mut failed = None;
        for (file, text) in &collection.texts {
            let adapters = match text {
                Ok(None) => continue,
                Ok(Some(text)) => serde_json::from_str::<Adapters>(text).map_err(Into::into),
                Err(e) => Err(anyhow!("{e:#}")),
            };
            match adapters {
                Ok(adapters) => {
                    let uri = self.uri(file);
                    names.extend(adapters.names);
                    if adapters.is_location {
                        locations.push(uri.clone());
                    }
                    uris.push(uri);
                }
                // The original writes the registrar without this library, but the
                // build fails.
                Err(_) => failed = failed.or(Some(file.clone())),
            }
        }
        locations.sort();
        let output = match locations.first() {
            Some(uri) => location(uri),
            None => format!("lib/{FILE}"),
        };
        let result = if let Some(file) = failed {
            Err(anyhow!("it needs {file}, which has an error"))
        } else if locations.len() > 1 {
            Err(anyhow!(
                "GenerateAdapters annotation found in more than one file:\n- {}",
                locations.join("\n- ")
            ))
        } else if names.is_empty() {
            return out;
        } else {
            uris.sort();
            names.sort();
            self.write(&uris, &names).map(Some)
        };
        out.outputs.push((output, result));
        out
    }
}

/// Where the registrar of a library with `@GenerateAdapters` goes: the path of the
/// URI, without the package.
fn location(uri: &str) -> String {
    let path = uri.split_once('/').map_or("", |(_, path)| path);
    match path.rsplit_once('/') {
        Some((folder, _)) => format!("lib/{folder}/{FILE}"),
        None => format!("lib/{FILE}"),
    }
}

impl Registrar {
    fn uri(&self, file: &str) -> String {
        match file.strip_prefix("lib/") {
            Some(path) => format!("package:{}/{path}", self.package),
            None => format!("asset:{}/{file}", self.package),
        }
    }

    /// `ignore_for_file` of the combining builder. Only this spelling of its name
    /// counts.
    fn ignores(&self) -> Result<Vec<String>> {
        let Ok(text) = std::fs::read_to_string(self.root.join("build.yaml")) else {
            return Ok(Vec::new());
        };
        let build: Yaml = serde_yaml_ng::from_str(&text).context("build.yaml")?;
        let builders = &build["targets"]["$default"]["builders"];
        let ignores = &builders["source_gen|combining_builder"]["options"]["ignore_for_file"];
        match ignores {
            Yaml::Null => Ok(Vec::new()),
            Yaml::Sequence(list) => {
                let texts = list.iter().map(|v| v.as_str().map(str::to_owned));
                let texts: Option<Vec<String>> = texts.collect();
                texts.context("build.yaml: `ignore_for_file` needs a list of strings")
            }
            _ => bail!("build.yaml: `ignore_for_file` needs a list of strings"),
        }
    }

    fn write(&self, uris: &[String], names: &[String]) -> Result<String> {
        let version = self.config.version;
        let mut out = "// Generated by Hive CE\n// Do not modify\n\
                       // Check in to version control\n\n"
            .to_owned();
        let ignores = self.ignores()?;
        if !ignores.is_empty() {
            out.push_str(&format!("// ignore_for_file: {}\n\n", ignores.join(", ")));
        }
        let library = if version >= Version::V1_11_0 {
            "hive_ce"
        } else {
            "hive"
        };
        out.push_str(&format!("import 'package:hive_ce/{library}.dart';\n"));
        for uri in uris {
            out.push_str(&format!("import '{uri}';\n"));
        }
        let mut extensions = vec![("HiveRegistrar", "HiveInterface")];
        if version >= Version::V1_9_2 {
            extensions.push(("IsolatedHiveRegistrar", "IsolatedHiveInterface"));
        }
        for (name, interface) in extensions {
            out.push_str(&format!(
                "\nextension {name} on {interface} {{\n  void registerAdapters() {{\n"
            ));
            for name in names {
                out.push_str(&format!("    registerAdapter({name}());\n"));
            }
            out.push_str("  }\n}\n");
        }
        Ok(out)
    }
}
