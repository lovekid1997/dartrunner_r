//! The root package: `pubspec.yaml`, `pubspec.lock`, `build.yaml` and the
//! Dart SDK of the resolved packages.

use std::fs;
use std::path::{Path, PathBuf};

use anyhow::{Context, Result, bail};
use regex::Regex;
use serde_yaml_ng::{Mapping, Value};

use crate::glob;

/// The folders of `defaultRootPackageSources` that can hold Dart code.
const SOURCE_FOLDERS: &[&str] = &[
    "assets",
    "benchmark",
    "bin",
    "example",
    "integration_test",
    "lib",
    "node",
    "test",
    "tool",
    "web",
];

/// The packages with a ported builder of shared parts.
const PORTED_SHARED: &[&str] = &[
    "envied_generator",
    "json_serializable",
    "retrofit_generator",
];

/// The option of `dartrunner_r` in `pubspec.yaml` for packages without
/// `build_runner`.
const ORDER_OPTION: &str = "freezed_before_retrofit";

pub struct Package {
    pub root: PathBuf,
    pub name: String,
    pubspec: Value,
    lock: Value,
    build: Value,
    /// The texts of these three files.
    pub(crate) texts: [String; 3],
    sources: Option<Sources>,
}

/// `sources` of the target in `build.yaml`.
#[derive(Debug)]
struct Sources {
    set: InputSet,
    /// There are only files to exclude.
    default_folders: bool,
}

impl Sources {
    fn from_yaml(build: &Value) -> Result<Option<Sources>> {
        let sources = &target_of(build)?["sources"];
        if sources.is_null() {
            return Ok(None);
        }
        Ok(Some(Sources {
            set: InputSet::from_yaml(sources)?,
            default_folders: sources.is_mapping() && sources["include"].is_null(),
        }))
    }
}

/// The only target of `build.yaml`.
fn target_of(build: &Value) -> Result<Value> {
    let Some(targets) = build["targets"].as_mapping() else {
        return Ok(Value::Null);
    };
    if targets.len() > 1 {
        bail!("build.yaml: more than one target is not supported");
    }
    Ok(targets.values().next().cloned().unwrap_or_default())
}

/// Behavior that depends on the versions of the build packages.
#[derive(Clone, Copy, Debug)]
pub struct Toolchain {
    /// `part of` uses the name of a library that has one.
    pub part_of_name: bool,
    /// The builder order: freezed runs before retrofit_generator, which then
    /// sees the code that freezed generates.
    pub freezed_runs_first: bool,
}

/// The configuration of one builder for the root package.
#[derive(Debug)]
pub struct BuilderConfig {
    pub enabled: bool,
    pub options: Mapping,
    generate_for: InputSet,
}

/// `InputMatcher`: a filter for files, relative to the package, with `/`.
#[derive(Clone, Debug, Default)]
struct InputSet {
    /// Empty: all files.
    include: Vec<Regex>,
    exclude: Vec<Regex>,
}

impl InputSet {
    fn from_yaml(value: &Value) -> Result<InputSet> {
        let globs = |value: &Value| -> Result<Vec<Regex>> {
            let items = match value {
                Value::Null => return Ok(Vec::new()),
                Value::Sequence(items) => items,
                _ => bail!("build.yaml: `sources` and `generate_for` need lists"),
            };
            let glob = |v: &Value| {
                glob::compile(v.as_str().context("build.yaml: a glob must be a string")?)
            };
            items.iter().map(glob).collect()
        };
        Ok(if value.is_mapping() {
            InputSet {
                include: globs(&value["include"])?,
                exclude: globs(&value["exclude"])?,
            }
        } else {
            InputSet {
                include: globs(value)?,
                exclude: Vec::new(),
            }
        })
    }

    fn matches(&self, path: &str) -> bool {
        let is_in = |globs: &[Regex]| globs.iter().any(|g| g.is_match(path));
        (self.include.is_empty() || is_in(&self.include)) && !is_in(&self.exclude)
    }
}

impl BuilderConfig {
    /// Whether the builder runs for the file at [path] (relative to the
    /// package, with `/`).
    pub fn matches(&self, path: &str) -> bool {
        self.enabled && self.generate_for.matches(path)
    }
}

fn read_yaml(path: &Path) -> Result<(String, Value)> {
    let text =
        fs::read_to_string(path).with_context(|| format!("cannot read {}", path.display()))?;
    let value = serde_yaml_ng::from_str(&text)
        .with_context(|| format!("invalid YAML in {}", path.display()))?;
    Ok((text, value))
}

impl Package {
    pub fn load(root: &Path) -> Result<Package> {
        let root = fs::canonicalize(root)
            .with_context(|| format!("no such folder: {}", root.display()))?;
        let (pubspec_text, pubspec) = read_yaml(&root.join("pubspec.yaml"))?;
        let name = pubspec["name"]
            .as_str()
            .context("pubspec.yaml has no `name`")?
            .to_owned();
        let build_yaml = root.join("build.yaml");
        let (build_text, build) = if build_yaml.exists() {
            read_yaml(&build_yaml)?
        } else {
            (String::new(), Value::Null)
        };
        let (lock_text, lock) = read_yaml(&root.join("pubspec.lock"))?;
        Ok(Package {
            name,
            pubspec,
            lock,
            texts: [pubspec_text, lock_text, build_text],
            sources: Sources::from_yaml(&build)?,
            build,
            root,
        })
    }

    /// The locked version of [package].
    pub fn locked_version(&self, package: &str) -> Option<&str> {
        self.lock["packages"][package]["version"].as_str()
    }

    /// The entry of [ported] for the locked version of [package]. Fails when
    /// there is none.
    pub fn require_version<T: Copy>(&self, package: &str, ported: &[(&str, T)]) -> Result<T> {
        let locked = self
            .locked_version(package)
            .with_context(|| format!("{package} is not in pubspec.lock"))?;
        if let Some((_, version)) = ported.iter().find(|(v, _)| *v == locked) {
            return Ok(*version);
        }
        let supported: Vec<&str> = ported.iter().map(|(v, _)| *v).collect();
        bail!(
            "{package} {locked} is not supported: ported are {}",
            supported.join(", ")
        )
    }

    /// Whether the locked version of [package] is older than [version].
    pub fn is_older(&self, package: &str, version: [u32; 3]) -> bool {
        let Some(locked) = self.locked_version(package) else {
            return false;
        };
        let number = |s: &str| s.parse().unwrap_or(u32::MAX);
        let core = locked.split(['-', '+']).next().unwrap_or(locked);
        core.split('.').map(number).collect::<Vec<_>>() < version.to_vec()
    }

    /// The behavior of the locked `source_gen` and `build_runner`.
    pub fn toolchain(&self, freezed_runs_first: bool) -> Toolchain {
        Toolchain {
            part_of_name: self.is_older("source_gen", [1, 3, 1]),
            freezed_runs_first,
        }
    }

    /// Whether freezed runs before retrofit_generator, as in the locked
    /// `build_runner`. Without one, the order is that of the current
    /// `build_runner`, unless `pubspec.yaml` has
    ///
    /// ```yaml
    /// dartrunner_r:
    ///   freezed_before_retrofit: true
    /// ```
    pub fn freezed_runs_first(&self) -> Result<bool> {
        let option = &self.pubspec["dartrunner_r"][ORDER_OPTION];
        if self.locked_version("build_runner").is_some() {
            // Before 2.4.4, the order came from the traversal in `graphs`: it
            // was alphabetical until 2.3.0, then reversed. json_serializable
            // must run after freezed, and so moves freezed to the front.
            return Ok(self.is_older("build_runner", [2, 4, 4])
                && (self.is_older("graphs", [2, 3, 0])
                    || self.locked_version("json_serializable").is_some()));
        }
        match option {
            Value::Null => Ok(false),
            Value::Bool(first) => Ok(*first),
            _ => bail!("pubspec.yaml: `{ORDER_OPTION}` must be true or false"),
        }
    }

    /// The builders of dependencies that write shared parts and that are not
    /// ported.
    pub fn foreign_shared_builders(&self) -> Result<Vec<String>> {
        let folder = self.root.join(".dart_tool");
        let path = folder.join("package_config.json");
        let text = fs::read_to_string(&path)
            .with_context(|| format!("no {}: run `dart pub get`", path.display()))?;
        let config: serde_json::Value = serde_json::from_str(&text)?;
        let mut out = Vec::new();
        for package in config["packages"].as_array().into_iter().flatten() {
            let (Some(name), Some(uri)) = (package["name"].as_str(), package["rootUri"].as_str())
            else {
                continue;
            };
            if PORTED_SHARED.contains(&name) || name == self.name {
                continue;
            }
            let root = match uri.strip_prefix("file://") {
                Some(path) => PathBuf::from(path),
                None => folder.join(uri),
            };
            let Ok(text) = fs::read_to_string(root.join("build.yaml")) else {
                continue;
            };
            if !text.contains(".g.part") {
                continue;
            }
            let build: Value = serde_yaml_ng::from_str(&text)
                .with_context(|| format!("invalid build.yaml of package {name}"))?;
            for (key, builder) in build["builders"].as_mapping().into_iter().flatten() {
                let writes_part = builder["build_extensions"]
                    .as_mapping()
                    .into_iter()
                    .flatten()
                    .filter_map(|(_, outputs)| outputs.as_sequence())
                    .flatten()
                    .any(|o| o.as_str().is_some_and(|o| o.ends_with(".g.part")));
                let key = key.as_str().unwrap_or_default();
                let runs = !matches!(builder["auto_apply"].as_str(), None | Some("none"))
                    || self.names_builder(name, key);
                if writes_part && runs {
                    out.push(format!("{name}:{key}"));
                }
            }
        }
        Ok(out)
    }

    /// Whether a target in `build.yaml` configures the builder.
    fn names_builder(&self, package: &str, name: &str) -> bool {
        let keys = [
            format!("{package}:{name}"),
            format!("{package}|{name}"),
            name.to_owned(),
        ];
        let targets = self.build["targets"].as_mapping();
        targets.into_iter().flatten().any(|(_, target)| {
            keys.iter()
                .any(|k| !target["builders"][k.as_str()].is_null())
        })
    }

    /// The `build.yaml` configuration of builder [name] of [package].
    pub fn builder_config(&self, package: &str, name: &str) -> Result<BuilderConfig> {
        let mut config = BuilderConfig {
            enabled: true,
            options: Mapping::new(),
            generate_for: InputSet::default(),
        };
        let mut spellings = vec![format!("{package}:{name}"), format!("{package}|{name}")];
        if package == name {
            spellings.push(name.to_owned());
        }
        let find = |builders: &Value| -> Value {
            spellings
                .iter()
                .map(|k| builders[k.as_str()].clone())
                .find(|v| !v.is_null())
                .unwrap_or(Value::Null)
        };
        let global = find(&self.build["global_options"]);
        let target = target_of(&self.build)?;
        if target["auto_apply_builders"] == Value::Bool(false) {
            bail!("build.yaml: `auto_apply_builders: false` is not supported");
        }
        let target = find(&target["builders"]);
        // Global options override the options of the target.
        for level in [&target, &global] {
            // `release_options` are only for `build_runner build --release`.
            for key in ["options", "dev_options"] {
                if let Some(options) = level[key].as_mapping() {
                    config.options.extend(options.clone());
                }
            }
        }
        if let Some(enabled) = target["enabled"].as_bool() {
            config.enabled = enabled;
        }
        config.generate_for = InputSet::from_yaml(&target["generate_for"])?;
        Ok(config)
    }

    /// All Dart files of the package that `build_runner` sees, relative to
    /// the root, sorted.
    pub fn dart_files(&self) -> Result<Vec<String>> {
        let mut out = Vec::new();
        match &self.sources {
            Some(sources) if !sources.default_folders => self.collect(&self.root, &mut out)?,
            _ => {
                for folder in SOURCE_FOLDERS {
                    let path = self.root.join(folder);
                    if path.is_dir() {
                        self.collect(&path, &mut out)?;
                    }
                }
            }
        }
        out.retain(|f| self.is_source(f));
        out.sort();
        Ok(out)
    }

    /// Whether `build.yaml` limits the files of the build.
    pub fn has_sources(&self) -> bool {
        self.sources.is_some()
    }

    /// Whether the file at [path] (relative to the package) is in the `sources`
    /// of `build.yaml`. The original cannot see other files.
    pub fn is_source(&self, path: &str) -> bool {
        self.sources.as_ref().is_none_or(|s| s.set.matches(path))
    }

    fn collect(&self, folder: &Path, out: &mut Vec<String>) -> Result<()> {
        let entries =
            fs::read_dir(folder).with_context(|| format!("cannot list {}", folder.display()))?;
        for entry in entries {
            let entry = entry?;
            let path = entry.path();
            let kind = entry.file_type()?;
            let name = entry.file_name();
            if kind.is_dir() {
                if !name.to_string_lossy().starts_with('.') {
                    self.collect(&path, out)?;
                }
            } else if path.extension().is_some_and(|e| e == "dart")
                && let Ok(relative) = path.strip_prefix(&self.root)
            {
                out.push(relative.to_string_lossy().replace('\\', "/"));
            }
        }
        Ok(())
    }

    /// The folder of the package [name], from `package_config.json`.
    pub fn dependency(&self, name: &str) -> Option<PathBuf> {
        let folder = self.root.join(".dart_tool");
        let text = fs::read_to_string(folder.join("package_config.json")).ok()?;
        let config: serde_json::Value = serde_json::from_str(&text).ok()?;
        let mut packages = config["packages"].as_array()?.iter();
        let uri = packages.find(|p| p["name"] == name)?["rootUri"].as_str()?;
        Some(match uri.strip_prefix("file://") {
            Some(path) => PathBuf::from(path),
            None => folder.join(uri),
        })
    }

    /// The SDK of the Flutter SDK that the package is resolved with.
    pub fn flutter_dart_sdk(&self) -> Option<PathBuf> {
        let text = fs::read_to_string(self.root.join(".dart_tool/package_config.json")).ok()?;
        let config: serde_json::Value = serde_json::from_str(&text).ok()?;
        let flutter = config["packages"]
            .as_array()?
            .iter()
            .find(|p| p["name"] == "flutter")?;
        let root = flutter["rootUri"].as_str()?.strip_prefix("file://")?;
        let sdk = Path::new(root).join("../../bin/cache/dart-sdk");
        fs::canonicalize(sdk)
            .ok()
            .filter(|p| p.join("version").exists())
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn package(versions: &[(&str, &str)], pubspec: &str) -> Package {
        let mut lock = "packages:\n".to_owned();
        for (name, version) in versions {
            lock.push_str(&format!("  {name}:\n    version: \"{version}\"\n"));
        }
        Package {
            root: PathBuf::new(),
            name: String::new(),
            pubspec: serde_yaml_ng::from_str(pubspec).unwrap(),
            lock: serde_yaml_ng::from_str(&lock).unwrap(),
            build: Value::Null,
            texts: Default::default(),
            sources: None,
        }
    }

    #[test]
    fn builder_order() {
        let first = |v: &[(&str, &str)]| package(v, "").freezed_runs_first().unwrap();
        let json = ("json_serializable", "6.5.4");
        assert!(first(&[("build_runner", "2.3.3"), ("graphs", "2.2.0")]));
        assert!(first(&[
            ("build_runner", "2.3.3"),
            ("graphs", "2.3.1"),
            json
        ]));
        assert!(!first(&[("build_runner", "2.3.3"), ("graphs", "2.3.1")]));
        assert!(!first(&[
            ("build_runner", "2.4.9"),
            ("graphs", "2.2.0"),
            json
        ]));
    }

    #[test]
    fn builder_order_without_build_runner() {
        let order = |lock: &[(&str, &str)], text: &str| package(lock, text).freezed_runs_first();
        let option = |value: &str| format!("dartrunner_r:\n  {ORDER_OPTION}: {value}\n");
        assert!(!order(&[], "").unwrap());
        assert!(order(&[], &option("true")).unwrap());
        assert!(!order(&[], &option("false")).unwrap());
        assert!(order(&[], &option("yes please")).is_err());
        // The real order of an installed `build_runner` counts more.
        let new = [("build_runner", "2.4.9")];
        assert!(!order(&new, &option("true")).unwrap());
    }

    #[test]
    fn part_of_name() {
        let toolchain = |v: &[(&str, &str)]| package(v, "").toolchain(false);
        assert!(toolchain(&[("source_gen", "1.2.6")]).part_of_name);
        assert!(!toolchain(&[("source_gen", "1.3.1")]).part_of_name);
        assert!(!toolchain(&[("source_gen", "1.10.0")]).part_of_name);
    }
}
