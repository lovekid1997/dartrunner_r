//! Port of envied_generator, versions 0.3.0+1 to 1.3.11.
//!
//! No error message contains a value of the environment.

mod dart;
mod env_file;
mod field;
mod keys;

use std::path::Path;

use anyhow::{Context, Result, anyhow, bail};
use dartr_element::{EId, InterfaceElement, Tag};
use dartr_resolver::element_metadata::element_annotations;
use dartr_typesystem::TypeExt;
use drr_core::constants::{Constants, Value, is_instance, peek, peek_string};
use drr_core::element::annotated_classes;
use drr_core::emit::CodeBuilder;
use drr_core::generator::{Generator, Input, Kind};
use drr_core::output;
use drr_core::package::{BuilderConfig, Package, Sources};
use serde_yaml_ng::{Mapping, Value as Yaml};

use env_file::{Env, EnvVal};
use field::Field;
use keys::Keys;

/// The versions of `package:envied_generator` that this crate ports.
///
/// The modules name the source of 1.1.1; what older versions do differently is
/// marked where it happens.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum Version {
    /// 0.3.0+1. Writes lines of text and does not escape values. 0.3.0 itself
    /// has a wrong `build.yaml` and never writes a `.g.dart` file.
    V0_3_1,
    V0_5_0,
    /// `Uri`, `DateTime`, enums, obfuscated numbers, `useConstantCase`.
    V0_5_2,
    /// Options in `build.yaml`.
    V0_5_3,
    /// `interpolate` and `rawString`. A value with `=` is an error.
    V0_5_4,
    V0_5_4_1,
    /// `randomSeed`.
    V1_0_0,
    /// Several `@Envied` on a class, `environment`.
    V1_0_1,
    /// The classes of several `@Envied` implement the annotated class.
    V1_1_1,
    /// `inheritFrom` and `pathOverrides`.
    V1_3_5,
    /// Reads files as `build_runner` does: only those in the `sources`.
    V1_3_6,
    /// Also hidden files that are not in the `sources`.
    V1_3_7,
    /// Constants and subclasses of `@Envied` count.
    V1_3_9,
}

pub const VERSIONS: &[(&str, Version)] = &[
    ("0.3.0+1", Version::V0_3_1),
    ("0.3.0+2", Version::V0_3_1),
    ("0.3.0+3", Version::V0_3_1),
    ("0.5.0", Version::V0_5_0),
    ("0.5.1", Version::V0_5_0),
    ("0.5.2", Version::V0_5_2),
    ("0.5.3", Version::V0_5_3),
    ("0.5.4", Version::V0_5_4),
    ("0.5.4+1", Version::V0_5_4_1),
    ("1.0.0", Version::V1_0_0),
    ("1.0.1", Version::V1_0_1),
    ("1.1.0", Version::V1_0_1),
    ("1.1.1", Version::V1_1_1),
    ("1.2.0", Version::V1_1_1),
    ("1.2.1", Version::V1_1_1),
    ("1.3.0", Version::V1_1_1),
    ("1.3.1", Version::V1_1_1),
    ("1.3.2", Version::V1_1_1),
    ("1.3.3", Version::V1_1_1),
    ("1.3.4", Version::V1_1_1),
    ("1.3.5", Version::V1_3_5),
    ("1.3.6", Version::V1_3_6),
    ("1.3.7", Version::V1_3_7),
    ("1.3.8", Version::V1_3_7),
    ("1.3.9", Version::V1_3_9),
    ("1.3.10", Version::V1_3_9),
    ("1.3.11", Version::V1_3_9),
];

const FILE: &str = "src/envied_base.dart";
const URI: &str = "package:envied/src/envied_base.dart";

/// The options of the builder in `build.yaml`.
#[derive(Clone, Debug)]
pub struct Config {
    version: Version,
    path: Option<String>,
    path_overrides: Vec<(String, String)>,
    is_override: bool,
    style: CodeBuilder,
    sources: Sources,
}

impl Config {
    fn from_yaml(
        options: &Mapping,
        version: Version,
        style: CodeBuilder,
        sources: Sources,
    ) -> Result<Config> {
        let mut config = Config {
            version,
            path: None,
            path_overrides: Vec::new(),
            is_override: false,
            style,
            sources,
        };
        if version < Version::V0_5_3 {
            return Ok(config);
        }
        for (key, value) in options {
            match (key.as_str(), value) {
                (Some("path" | "override"), Yaml::Null) => {}
                (Some("path"), Yaml::String(path)) => config.path = Some(path.clone()),
                (Some("override"), Yaml::Bool(value)) => config.is_override = *value,
                (Some("path" | "override"), _) => bail!(
                    "build.yaml: wrong option of envied_generator: `{}`",
                    drr_core::package::option_name(key)
                ),
                (Some("pathOverrides"), value) if version >= Version::V1_3_5 => {
                    config.path_overrides = overrides(value)?;
                }
                // The original ignores others.
                _ => {}
            }
        }
        Ok(config)
    }

    /// The path that replaces that of an annotation with this [name] and
    /// [path].
    fn path_override(&self, name: Option<&str>, path: &str) -> Option<&str> {
        let of_key = |key: &str| {
            let found = self.path_overrides.iter().find(|(k, _)| k == key);
            found.map(|(_, v)| v.as_str()).filter(|v| !v.is_empty())
        };
        let own = name.filter(|n| !n.is_empty()).and_then(of_key);
        own.or_else(|| of_key(path))
            .or(self.path.as_deref().filter(|p| !p.is_empty()))
            .filter(|_| self.is_override)
    }
}

impl Config {
    /// Whether the original can read the file at [path], if there is one.
    fn can_read(&self, path: &str) -> bool {
        if self.version < Version::V1_3_6
            || path.starts_with('/')
            || std::path::Path::new(path).is_absolute()
        {
            return true;
        }
        let mut parts: Vec<&str> = Vec::new();
        for part in path.split(['/', '\\']) {
            match part {
                "" | "." => {}
                // Outside of the package, it reads the file itself.
                ".." if parts.pop().is_none() => return true,
                ".." => {}
                part => parts.push(part),
            }
        }
        let is_hidden = parts.iter().any(|p| p.starts_with('.'));
        self.sources.has(&parts.join("/")) || is_hidden && self.version >= Version::V1_3_7
    }
}

/// `_parsePathOverrides`.
fn overrides(value: &Yaml) -> Result<Vec<(String, String)>> {
    let entry =
        |(key, value): (&Yaml, &Yaml)| Some((key.as_str()?.to_owned(), value.as_str()?.to_owned()));
    match value {
        Yaml::Null => Some(Vec::new()),
        Yaml::Mapping(map) => map.iter().map(entry).collect(),
        _ => None,
    }
    .context("build.yaml: `pathOverrides` of envied_generator needs strings as keys and values")
}

/// The generator, when [package] uses envied_generator.
pub fn load(package: &Package) -> Result<Option<Box<dyn Generator>>> {
    let name = "envied_generator";
    if package.locked_version(name).is_none() {
        return Ok(None);
    }
    let version = package.require_version(name, VERSIONS)?;
    let builder = package.builder_config(name, "envied")?;
    let config = Config::from_yaml(
        &builder.options,
        version,
        CodeBuilder::of(package),
        package.sources().clone(),
    )?;
    Ok(Some(Box::new(EnviedGenerator { builder, config })))
}

struct EnviedGenerator {
    builder: BuilderConfig,
    config: Config,
}

impl Generator for EnviedGenerator {
    fn builder(&self) -> &BuilderConfig {
        &self.builder
    }

    fn kind(&self) -> Kind {
        Kind::Shared("envied")
    }

    fn annotations(&self) -> &'static [&'static str] {
        &["Envied("]
    }

    /// The keys of obfuscated values are random, so every run would give
    /// another file. An existing file is up to date when its own keys give
    /// the same code again. Otherwise all keys are new.
    fn generate(&self, input: &Input<'_, '_>) -> Result<Option<String>> {
        let classes =
            annotated_classes(input.ctx, input.library.element, "envied", FILE, "Envied")?;
        if classes.is_empty() {
            return Ok(None);
        }
        input.reads_more();
        input.with_constants(|constants| {
            let with = |keys: &mut Keys| {
                generate_with(
                    constants,
                    &classes,
                    input.root,
                    &self.config,
                    keys,
                    input.release,
                )
            };
            if let Some(existing) = input.existing {
                let output = with(&mut Keys::existing(existing))?;
                if let Some(output) = output.filter(|o| existing.contains(o.trim())) {
                    return Ok(Some(output));
                }
            }
            with(&mut Keys::Secure)?
                .context("no keys for an obfuscated value")
                .map(Some)
        })
    }
}

/// `None`: [keys] has no key for a value. `.env` paths are relative to
/// [root].
fn generate_with(
    constants: &Constants<'_>,
    classes: &[EId<InterfaceElement>],
    root: &Path,
    config: &Config,
    keys: &mut Keys,
    release: output::Release,
) -> Result<Option<String>> {
    let ctx = &constants.ctx();
    let mut outputs: Vec<String> = Vec::new();
    for &class in classes {
        let name = ctx.element_name(class.raw()).unwrap_or_default();
        let output = generate_class(constants, class, name, root, config, keys)
            .with_context(|| format!("class {name}"))?;
        let Some(output) = output else {
            return Ok(None);
        };
        if !outputs.contains(&output) {
            outputs.push(output);
        }
    }
    // The error of the formatter quotes the code, which has the values.
    output::shared_part("EnviedGenerator", &outputs.join("\n\n"), release)
        .map(Some)
        .map_err(|_| {
            anyhow!("the generated code does not parse: a value has characters that need escaping")
        })
}

/// The arguments of `@Envied`.
struct Envied {
    version: Version,
    path: String,
    inherit_from: Vec<String>,
    require_env_file: bool,
    name: Option<String>,
    random_seed: Option<i64>,
    obfuscate: bool,
    allow_optional_fields: bool,
    environment: bool,
    use_constant_case: bool,
    interpolate: bool,
    raw_strings: bool,
    style: CodeBuilder,
}

/// A boolean field of an annotation. `None` when it is null.
fn flag(annotation: &Value, name: &str) -> Result<Option<bool>> {
    peek(annotation, name)
        .map(|v| {
            v.to_bool_value()
                .with_context(|| format!("`{name}` of an annotation is not a boolean"))
        })
        .transpose()
}

fn seed(annotation: &Value) -> Result<Option<i64>> {
    peek(annotation, "randomSeed")
        .map(|v| v.to_int_value().context("`randomSeed` is not an integer"))
        .transpose()
}

impl Envied {
    fn read(annotation: &Value, config: &Config) -> Result<Envied> {
        let version = config.version;
        let is_set = |name: &str| flag(annotation, name).map(|v| v.unwrap_or(false));
        let is_new = version >= Version::V1_3_5;
        let name = peek_string(annotation, "name")?;
        let mut path = peek_string(annotation, "path")?;
        if is_new && path.as_deref().is_none_or(str::is_empty) {
            path = Some(".env".to_owned());
        }
        let own = path.as_deref().unwrap_or_default();
        let path = match config.path_override(name.as_deref(), own) {
            Some(path) => path.to_owned(),
            None => path.context("@Envied without a path")?,
        };
        let inherit_from = if is_new {
            let list = peek(annotation, "inheritFrom").and_then(Value::to_list_value);
            let list = list.context("@Envied without `inheritFrom`: envied is too old")?;
            let texts = list.iter().filter_map(Value::to_string_value);
            texts.map(str::to_owned).collect()
        } else {
            Vec::new()
        };
        Ok(Envied {
            version,
            style: config.style,
            path,
            inherit_from,
            require_env_file: is_set("requireEnvFile")?,
            name,
            random_seed: seed(annotation)?,
            obfuscate: is_set("obfuscate")?,
            allow_optional_fields: is_set("allowOptionalFields")?,
            environment: version >= Version::V1_0_1 && is_set("environment")?,
            use_constant_case: version >= Version::V0_5_2 && is_set("useConstantCase")?,
            interpolate: version < Version::V0_5_4 || is_set("interpolate")?,
            raw_strings: version >= Version::V0_5_4 && is_set("rawStrings")?,
        })
    }
}

impl Envied {
    /// The files, the most important last.
    fn paths(&self) -> impl Iterator<Item = &str> {
        let inherited = self.inherit_from.iter();
        inherited.chain([&self.path]).map(String::as_str)
    }
}

/// `generateForAnnotatedElement`.
fn generate_class(
    constants: &Constants<'_>,
    class: EId<InterfaceElement>,
    class_name: &str,
    root: &Path,
    config: &Config,
    keys: &mut Keys,
) -> Result<Option<String>> {
    let ctx = &constants.ctx();
    let values = constants.annotations(class.raw())?;
    let references = element_annotations(ctx, class.raw(), None);
    if references.len() != values.len() {
        bail!("cannot match the annotations with their values");
    }
    let mut generated_from = None;
    let mut annotations = Vec::new();
    for (value, reference) in values.iter().zip(&references) {
        if !is_instance(ctx, value, URI, "Envied") {
            continue;
        }
        let envied = Envied::read(value, config)?;
        generated_from.get_or_insert_with(|| envied.path.clone());
        if config.version < Version::V1_0_1 {
            annotations.push(envied);
            break;
        }
        // Only calls: the constant `@envied` generates no class.
        // And only of the class itself, not of a subclass.
        let is_call = reference.element.is_some_and(|e| {
            let class = ctx.element_data(e).and_then(|d| d.enclosing);
            e.tag() == Tag::Constructor && class.and_then(|c| ctx.element_name(c)) == Some("Envied")
        });
        if is_call || config.version >= Version::V1_3_9 {
            annotations.push(envied);
        }
    }
    let is_multiple = annotations.len() > 1 && config.version >= Version::V1_1_1;
    let mut out = String::new();
    if config.version >= Version::V0_5_2 {
        out.push_str("// coverage:ignore-file\n// ignore_for_file: type=lint\n");
    }
    if config.version >= Version::V1_0_1 {
        let mut path = generated_from.context("@Envied has no value")?;
        if config.version >= Version::V1_3_5 {
            let mut paths: Vec<&str> = Vec::new();
            for envied in &annotations {
                for path in envied.paths() {
                    if !paths.contains(&path) {
                        paths.push(path);
                    }
                }
            }
            path = paths.join(", ");
        }
        out.push_str(&format!("// generated_from: {path}\n"));
    }
    for envied in &annotations {
        let mut env = Env::default();
        for path in envied.paths() {
            if config.can_read(path) && env.add(&root.join(path), config.version)? {
                continue;
            }
            // Only the newest versions do that, and it is easy to miss.
            let hint = if root.join(path).is_file() {
                env.hint = Some(format!(
                    "`{path}` is there, but not in the `sources` of build.yaml: envied_generator \
                     1.3.6 and later cannot read it"
                ));
                format!(" ({})", env.hint.as_deref().unwrap_or_default())
            } else {
                String::new()
            };
            if envied.require_env_file {
                bail!("Environment variable file doesn't exist at `{path}`.{hint}");
            }
        }
        out.push_str(&format!(
            "{} _{}{} {{",
            if config.version >= Version::V0_5_0 {
                "final class"
            } else {
                "class"
            },
            envied.name.as_deref().unwrap_or(class_name),
            if is_multiple {
                format!(" implements {class_name}")
            } else {
                String::new()
            },
        ));
        for &element in &ctx.interface(class).fields {
            let name = ctx.element_name(element.raw()).unwrap_or_default();
            let annotation = constants
                .annotations(element.raw())?
                .into_iter()
                .find(|a| is_instance(ctx, a, URI, "EnviedField"));
            let Some(annotation) = annotation else {
                continue;
            };
            let ty = dartr_link::dump::variable_type(ctx, element.upcast());
            let code = Field::read(ctx, name, ty, &annotation, envied, &env, is_multiple)
                .and_then(|f| f.generate(keys))
                .with_context(|| format!("field {name}"))?;
            let Some(code) = code else {
                return Ok(None);
            };
            out.push_str(&code);
        }
        out.push_str(" }\n\n");
    }
    Ok(Some(out.trim().to_owned()))
}
