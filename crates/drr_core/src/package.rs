//! The root package: `pubspec.yaml`, `pubspec.lock`, `build.yaml` and the
//! Dart SDK of the resolved packages.

use std::collections::HashMap;
use std::fs;
use std::path::{Path, PathBuf};
use std::sync::OnceLock;

use anyhow::{Context, Result, bail};
use regex::Regex;
use serde_yaml_ng::{Mapping, Value};

use crate::glob;
use crate::order::{self, Algorithm};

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
    "riverpod_generator",
];

pub struct Package {
    pub root: PathBuf,
    pub name: String,
    lock: Value,
    build: Value,
    /// The texts of these three files.
    pub(crate) texts: [String; 3],
    sources: Option<Sources>,
    build_files: OnceLock<Vec<(String, String, Value)>>,
}

/// `sources` of the target in `build.yaml`.
#[derive(Debug)]
struct Sources {
    set: InputSet,
    /// There are only files to exclude.
    default_folders: bool,
    /// An empty list to include. For `generate_for`, that means all files.
    is_empty: bool,
}

impl Sources {
    fn from_yaml(build: &Value, glob: Glob<'_>) -> Result<Option<Sources>> {
        let sources = &target_of(build)?["sources"];
        if sources.is_null() {
            return Ok(None);
        }
        let list = if sources.is_mapping() {
            &sources["include"]
        } else {
            sources
        };
        Ok(Some(Sources {
            set: InputSet::from_yaml(sources, glob)?,
            is_empty: list.as_sequence().is_some_and(Vec::is_empty),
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

/// The configuration of one builder for the root package.
#[derive(Debug)]
pub struct BuilderConfig {
    /// `package:builder`.
    pub key: String,
    pub enabled: bool,
    pub options: Mapping,
    generate_for: InputSet,
}

/// Compiles a glob, see [Package::glob].
type Glob<'g> = &'g dyn Fn(&str) -> Result<Regex>;

/// `InputMatcher`: a filter for files, relative to the package, with `/`.
#[derive(Clone, Debug, Default)]
struct InputSet {
    /// Empty: all files.
    include: Vec<Regex>,
    exclude: Vec<Regex>,
}

impl InputSet {
    fn from_yaml(value: &Value, compile: Glob<'_>) -> Result<InputSet> {
        let globs = |value: &Value| -> Result<Vec<Regex>> {
            let items = match value {
                Value::Null => return Ok(Vec::new()),
                Value::Sequence(items) => items,
                _ => bail!("build.yaml: `sources` and `generate_for` need lists"),
            };
            let glob =
                |v: &Value| compile(v.as_str().context("build.yaml: a glob must be a string")?);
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

/// The folder at a `rootUri` of `package_config.json`, which is in [folder].
fn path_of_uri(folder: &Path, uri: &str) -> PathBuf {
    let encoded = uri.strip_prefix("file://").unwrap_or(uri).as_bytes();
    let mut path = Vec::with_capacity(encoded.len());
    let mut i = 0;
    while i < encoded.len() {
        let code = (encoded.get(i + 1..i + 3))
            .filter(|_| encoded[i] == b'%')
            .and_then(|c| u8::from_str_radix(std::str::from_utf8(c).ok()?, 16).ok());
        path.push(code.unwrap_or(encoded[i]));
        i += if code.is_some() { 3 } else { 1 };
    }
    // An absolute path replaces the folder.
    folder.join(String::from_utf8_lossy(&path).as_ref())
}

fn read_yaml(path: &Path) -> Result<(String, Value)> {
    let text =
        fs::read_to_string(path).with_context(|| format!("cannot read {}", path.display()))?;
    let value = serde_yaml_ng::from_str(text.strip_prefix('\u{feff}').unwrap_or(&text))
        .with_context(|| format!("invalid YAML in {}", path.display()))?;
    Ok((text, value))
}

/// The name of an option, for messages.
pub fn option_name(key: &Value) -> &str {
    key.as_str().unwrap_or("?")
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
        let mut package = Package {
            name,
            lock,
            texts: [pubspec_text, lock_text, build_text],
            sources: None,
            build_files: OnceLock::new(),
            build,
            root,
        };
        package.sources = Sources::from_yaml(&package.build, &|g| package.glob(g))?;
        Ok(package)
    }

    /// Compiles a glob with the behavior of the locked `package:glob`.
    pub fn glob(&self, pattern: &str) -> Result<Regex> {
        glob::compile(pattern, !self.is_older("glob", [2, 2, 0]))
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

    /// The keys (`package:builder`) of all builders, in the order of the locked
    /// `build_runner`. Without one, the order is that of the current version.
    pub fn builder_order(&self) -> Result<Vec<String>> {
        let mut builders = Vec::new();
        for (name, _, build) in self.build_files()? {
            order::builders(name, false, build, &mut builders);
        }
        order::builders(&self.name, true, &self.build, &mut builders);
        order::add_global_options(&mut builders, &self.build, &self.name)?;
        let algorithm = if !self.is_older("build_runner", [2, 4, 4]) {
            Algorithm::Topological
        } else if self.is_older("graphs", [2, 3, 0]) {
            Algorithm::Recursive
        } else {
            Algorithm::Stack
        };
        order::sort(builders, algorithm)
    }

    /// Whether `part of` has the name of the library.
    pub fn part_of_name(&self) -> bool {
        self.is_older("source_gen", [1, 3, 1])
    }

    /// Fails when a locked package is not there: then its annotations have no
    /// meaning, and a library seems to have nothing to generate.
    pub fn check_dependencies(&self) -> Result<()> {
        let folder = self.root.join(".dart_tool");
        let path = folder.join("package_config.json");
        let text = fs::read_to_string(&path)
            .with_context(|| format!("no {}: run `dart pub get`", path.display()))?;
        let config: serde_json::Value = serde_json::from_str(&text)?;
        let root = |package: &serde_json::Value| {
            let name = package["name"].as_str()?.to_owned();
            Some((name, path_of_uri(&folder, package["rootUri"].as_str()?)))
        };
        let packages = config["packages"].as_array().into_iter().flatten();
        let roots: HashMap<String, PathBuf> = packages.filter_map(root).collect();
        for (name, _) in self.lock["packages"].as_mapping().into_iter().flatten() {
            let name = name.as_str().unwrap_or_default();
            match roots.get(name) {
                None => bail!(
                    "{} has no package {name}: run `dart pub get`",
                    path.display()
                ),
                Some(root) if !root.is_dir() => {
                    bail!(
                        "no folder {} of package {name}: run `dart pub get`",
                        root.display()
                    )
                }
                Some(_) => {}
            }
        }
        Ok(())
    }

    /// The name, the text and the content of the `build.yaml` of each
    /// dependency that has builders.
    fn build_files(&self) -> Result<&[(String, String, Value)]> {
        if let Some(files) = self.build_files.get() {
            return Ok(files);
        }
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
            let path = path_of_uri(&folder, uri).join("build.yaml");
            if name == self.name {
                continue;
            }
            let Ok(text) = fs::read_to_string(path) else {
                continue;
            };
            if !text.contains("builders:") {
                continue;
            }
            // The original goes on without the builders of a wrong file.
            if let Ok(build) = serde_yaml_ng::from_str(&text) {
                out.push((name.to_owned(), text, build));
            }
        }
        Ok(self.build_files.get_or_init(|| out))
    }

    /// The builders of dependencies that write shared parts and that are not
    /// ported.
    pub fn foreign_shared_builders(&self) -> Result<Vec<String>> {
        let mut out = Vec::new();
        for (name, text, build) in self.build_files()? {
            if PORTED_SHARED.contains(&name.as_str()) || !text.contains(".g.part") {
                continue;
            }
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
            key: format!("{package}:{name}"),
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
        let known: [&[&str]; 2] = [&["enabled", "generate_for"], &["runs_before"]];
        for (level, known) in [&target, &global].into_iter().zip(known) {
            for key in level.as_mapping().into_iter().flat_map(Mapping::keys) {
                let key = key.as_str().unwrap_or_default();
                if !["options", "dev_options", "release_options"].contains(&key)
                    && !known.contains(&key)
                {
                    bail!("build.yaml: `{key}` is not a key of builder {package}:{name}");
                }
            }
        }
        // What the package of the builder sets for all packages.
        let own = self.dependency(package).map(|f| f.join("build.yaml"));
        let own = own.and_then(|f| fs::read_to_string(f).ok());
        let own: Value = own.map_or(Ok(Value::Null), |text| serde_yaml_ng::from_str(&text))?;
        let defaults = own["builders"][name]["defaults"].clone();
        // Global options override the options of the target.
        for level in [&defaults, &target, &global] {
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
        let generate_for = match &target["generate_for"] {
            Value::Null => &defaults["generate_for"],
            own => own,
        };
        config.generate_for = InputSet::from_yaml(generate_for, &|g| self.glob(g))?;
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
        (self.sources.as_ref()).is_none_or(|s| !s.is_empty && s.set.matches(path))
    }

    /// Follows links, as the original.
    fn collect(&self, folder: &Path, out: &mut Vec<String>) -> Result<()> {
        let mut parents = vec![fs::canonicalize(folder).unwrap_or_default()];
        self.collect_in(folder, &mut parents, out)
    }

    /// [parents]: the real paths of the folders above, to stop at a link to one
    /// of them.
    fn collect_in(
        &self,
        folder: &Path,
        parents: &mut Vec<PathBuf>,
        out: &mut Vec<String>,
    ) -> Result<()> {
        let entries =
            fs::read_dir(folder).with_context(|| format!("cannot list {}", folder.display()))?;
        for entry in entries {
            let entry = entry?;
            let path = entry.path();
            let kind = entry.file_type()?;
            let is_folder = kind.is_dir() || kind.is_symlink() && path.is_dir();
            if is_folder {
                match entry.file_name().to_str() {
                    // Not sources: the tools write them.
                    Some(".dart_tool" | ".git") if folder == self.root => continue,
                    // The Flutter tool links all plugins here. The original
                    // follows these links and writes into the cache of pub.
                    Some(".symlinks" | ".plugin_symlinks") => continue,
                    _ => {}
                }
                let real = if kind.is_symlink() {
                    fs::canonicalize(&path).unwrap_or_default()
                } else {
                    parents
                        .last()
                        .map(|p| p.join(entry.file_name()))
                        .unwrap_or_default()
                };
                if !parents.contains(&real) {
                    parents.push(real);
                    self.collect_in(&path, parents, out)?;
                    parents.pop();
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
        Some(path_of_uri(&folder, uri))
    }

    /// The SDK of the Flutter SDK that the package is resolved with.
    pub fn flutter_dart_sdk(&self) -> Option<PathBuf> {
        let root = self.dependency("flutter")?;
        let sdk = root.join("../../bin/cache/dart-sdk");
        fs::canonicalize(sdk)
            .ok()
            .filter(|p| p.join("version").exists())
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn package(versions: &[(&str, &str)]) -> Package {
        let mut lock = "packages:\n".to_owned();
        for (name, version) in versions {
            lock.push_str(&format!("  {name}:\n    version: \"{version}\"\n"));
        }
        Package {
            root: PathBuf::new(),
            name: String::new(),
            lock: serde_yaml_ng::from_str(&lock).unwrap(),
            build: Value::Null,
            texts: Default::default(),
            sources: None,
            build_files: OnceLock::new(),
        }
    }

    #[test]
    fn part_of_name() {
        let part_of_name = |v: &[(&str, &str)]| package(v).part_of_name();
        assert!(part_of_name(&[("source_gen", "1.2.6")]));
        assert!(!part_of_name(&[("source_gen", "1.3.1")]));
        assert!(!part_of_name(&[("source_gen", "1.10.0")]));
    }

    fn with_build(build: &str) -> Package {
        let mut package = package(&[("build_runner", "2.4.13"), ("glob", "2.2.0")]);
        package.build = serde_yaml_ng::from_str(build).unwrap();
        package.sources = Sources::from_yaml(&package.build, &|g| package.glob(g)).unwrap();
        package
    }

    #[test]
    fn builder_keys() {
        let config = |key: &str| {
            let build = format!(
                "targets: {{$default: {{builders: {{freezed: {{{key}: ['lib/a/**']}}}}}}}}"
            );
            with_build(&build).builder_config("freezed", "freezed")
        };
        let config_for_a = config("generate_for").unwrap();
        assert!(config_for_a.matches("lib/a/b.dart"));
        assert!(!config_for_a.matches("lib/b.dart"));
        assert!(config("genrate_for").is_err());
    }

    #[test]
    fn empty_sources() {
        let sees = |sources: &str| {
            with_build(&format!("targets: {{$default: {{sources: {sources}}}}}"))
                .is_source("lib/a.dart")
        };
        assert!(!sees("[]"));
        assert!(!sees("{include: []}"));
        assert!(sees("{exclude: []}"));
        assert!(sees("['lib/**/*.dart']"));
    }

    #[test]
    fn uris() {
        let path = |uri| path_of_uri(Path::new("/a/.dart_tool"), uri);
        assert_eq!(path("../my%20gen"), Path::new("/a/.dart_tool/../my gen"));
        assert_eq!(path("file:///b/%C3%A9%"), Path::new("/b/é%"));
    }

    #[cfg(unix)]
    #[test]
    fn lists_links_and_hidden_folders() {
        let root = std::env::temp_dir().join(format!("drr_links_{}", std::process::id()));
        let _ = fs::remove_dir_all(&root);
        for folder in ["lib/.hidden", "lib/ios/.symlinks", "shared"] {
            fs::create_dir_all(root.join(folder)).unwrap();
        }
        for file in ["lib/a.dart", "lib/.hidden/b.dart", "shared/c.dart"] {
            fs::write(root.join(file), "").unwrap();
        }
        let link = |to: &str, at: &str| std::os::unix::fs::symlink(to, root.join(at)).unwrap();
        link("../shared", "lib/linked");
        link("../../../shared", "lib/ios/.symlinks/plugin");
        // Has no end.
        link("..", "lib/loop");
        let mut package = package(&[]);
        package.root = fs::canonicalize(&root).unwrap();
        let files = package.dart_files().unwrap();
        fs::remove_dir_all(&root).unwrap();
        for file in ["lib/a.dart", "lib/.hidden/b.dart", "lib/linked/c.dart"] {
            assert!(
                files.iter().any(|f| f == file),
                "{file} is not in {files:?}"
            );
        }
        assert!(!files.iter().any(|f| f.contains(".symlinks")), "{files:?}");
    }
}
