//! The root package: `pubspec.yaml`, `pubspec.lock`, `build.yaml` and the
//! Dart SDK of the resolved packages.

use std::collections::{BTreeMap, HashMap};
use std::fs;
use std::path::{Component, Path, PathBuf};
use std::sync::OnceLock;

use anyhow::{Context, Result, anyhow, bail};
pub use dartr_project::paths::{from_os, to_os};
use dartr_yaml::{NodeKind, Scalar, YamlNode};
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
    "go_router_builder",
    "hive_ce_generator",
    "hive_generator",
    "json_serializable",
    "retrofit_generator",
    "riverpod_generator",
];

/// The ported versions of go_router_builder. Another one does not stop the run: it
/// counts as a builder that is not ported.
pub const GO_ROUTER_VERSIONS: &[&str] = &[
    "4.0.0", "4.0.1", "4.1.0", "4.1.1", "4.1.2", "4.1.3", "4.2.0", "4.2.1", "4.3.0", "4.3.1",
    "4.4.0", "4.4.1", "4.5.0", "4.5.2", "4.5.3", "4.5.4", "4.5.5",
];

pub struct Package {
    pub root: PathBuf,
    /// The folder with `pubspec.lock` and `.dart_tool`: [root](Package::root),
    /// or that of the workspace.
    pub(crate) resolved_in: PathBuf,
    pub name: String,
    lock: Value,
    build: Value,
    /// The texts of these three files.
    pub(crate) texts: [String; 3],
    /// The texts of `<package>.build.yaml` in the root: they replace the
    /// `build.yaml` of a package.
    overrides: BTreeMap<String, String>,
    sources: Sources,
    /// What the original sees of a package at a folder, for the packages where
    /// that is not all of `lib/`.
    limited: HashMap<PathBuf, Visible>,
    build_files: OnceLock<Vec<(String, String, Value)>>,
}

/// The files that the original sees of a package.
enum Visible {
    /// Those of the root package.
    Root,
    /// The `sources` of a dependency.
    Of(Vec<Sources>),
    /// The original does not know the package.
    Nothing,
    /// All that can be imported.
    All,
}

/// `sources` of a target in `build.yaml`.
#[derive(Clone, Debug, Default)]
pub struct Sources {
    set: InputSet,
    /// Only the default folders can have sources.
    default_folders: bool,
    /// Without a list to include.
    has_defaults: bool,
    /// An empty list to include. For `generate_for`, that means all files.
    is_empty: bool,
}

impl Sources {
    /// [defaults]: the folders without a list to include.
    fn from_yaml(
        sources: &Value,
        defaults: &[&str],
        public: &Value,
        glob: Glob<'_>,
    ) -> Result<Sources> {
        let list = if sources.is_mapping() {
            &sources["include"]
        } else {
            sources
        };
        let mut set = InputSet::from_yaml(sources, glob)?;
        let mut default_folders = false;
        if list.is_null() {
            let folders = defaults.iter().map(|f| glob(&format!("{f}/**")));
            set.include = folders.collect::<Result<_>>()?;
            // Before others, so that only a file elsewhere needs more.
            set.include
                .extend(InputSet::from_yaml(public, glob)?.include);
            default_folders = public.as_sequence().is_none_or(Vec::is_empty);
        }
        Ok(Sources {
            set,
            has_defaults: list.is_null(),
            is_empty: list.as_sequence().is_some_and(Vec::is_empty),
            default_folders,
        })
    }

    /// Whether the file at [path] (relative to the package) is one of them.
    pub fn has(&self, path: &str) -> bool {
        !self.is_empty && self.set.matches(path)
    }

    /// As [Sources::has], for `pubspec.yaml` and `pubspec.lock` of the root
    /// package, which are sources by default.
    pub fn has_pubspec(&self, path: &str) -> bool {
        self.has_defaults || self.has(path)
    }
}

/// Fails for a key that the original does not know.
fn check_keys(value: &Value, known: &[&str], place: &str) -> Result<()> {
    for key in value.as_mapping().into_iter().flat_map(Mapping::keys) {
        let key = option_name(key);
        if !known.contains(&key) {
            bail!("build.yaml: `{key}` is not a key of {place}");
        }
    }
    Ok(())
}

/// The keys of `build.yaml`.
const FILE_KEYS: &[&str] = &[
    "builders",
    "post_process_builders",
    "targets",
    "global_options",
    "additional_public_assets",
];
const TARGET_KEYS: &[&str] = &["auto_apply_builders", "builders", "dependencies", "sources"];

/// Fails when no target is the default one of [package].
fn check_target_names(targets: &Mapping, package: &str) -> Result<()> {
    let names = [
        "$default".to_owned(),
        package.to_owned(),
        format!(":{package}"),
        format!("{package}:{package}"),
    ];
    let mut keys = targets.keys().filter_map(Value::as_str);
    if !targets.is_empty() && !keys.any(|k| names.iter().any(|n| n == k)) {
        bail!("build.yaml: no target with the name `{package}` or `$default`");
    }
    Ok(())
}

/// The only target of `build.yaml`.
fn target_of(build: &Value, package: &str) -> Result<Value> {
    let Some(targets) = build["targets"].as_mapping() else {
        return Ok(Value::Null);
    };
    if targets.len() > 1 {
        bail!("build.yaml: more than one target is not supported");
    }
    check_target_names(targets, package)?;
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
        check_keys(value, &["include", "exclude"], "a list of files")?;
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

/// `fs::canonicalize`, without the prefix `\\\\?\\` of Windows: other programs do
/// not know it, and `/` is no separator after it.
pub fn real_path(path: &Path) -> std::io::Result<PathBuf> {
    let path = fs::canonicalize(path)?;
    if cfg!(windows) && path.to_string_lossy().starts_with(r"\\?\UNC") {
        let message = "a folder of a network is not supported: use one with a drive letter";
        return Err(std::io::Error::other(message));
    }
    Ok(to_os(&from_os(&path)).into_owned())
}

/// A relative path with `/`, as in URIs and globs.
pub fn slashes(path: &Path) -> String {
    let path = path.to_string_lossy();
    if cfg!(windows) {
        path.replace('\\', "/")
    } else {
        path.into_owned()
    }
}

/// Without `.` and `..`.
pub fn normalized(path: &Path) -> PathBuf {
    let mut out = PathBuf::new();
    for part in path.components() {
        match part {
            Component::CurDir => {}
            Component::ParentDir => {
                out.pop();
            }
            part => out.push(part),
        }
    }
    out
}

/// The text of a URI without `%20` and others.
pub fn decode_uri(uri: &str) -> String {
    let encoded = uri.as_bytes();
    let mut path = Vec::with_capacity(encoded.len());
    let mut i = 0;
    while i < encoded.len() {
        let code = (encoded.get(i + 1..i + 3))
            .filter(|_| encoded[i] == b'%')
            .and_then(|c| u8::from_str_radix(std::str::from_utf8(c).ok()?, 16).ok());
        path.push(code.unwrap_or(encoded[i]));
        i += if code.is_some() { 3 } else { 1 };
    }
    String::from_utf8_lossy(&path).into_owned()
}

/// [path] as the path of a URI.
pub fn encode_path(path: &str) -> String {
    let mut out = String::new();
    for byte in path.bytes() {
        if byte.is_ascii_alphanumeric() || b"/-._~!$&'()*+,;=:@".contains(&byte) {
            out.push(byte as char);
        } else {
            out.push_str(&format!("%{byte:02X}"));
        }
    }
    out
}

/// The folder at a `rootUri` of `package_config.json`, which is in [folder].
fn path_of_uri(folder: &Path, uri: &str) -> PathBuf {
    match uri.strip_prefix("file://") {
        Some(path) => to_os(&decode_uri(path)).into_owned(),
        // An absolute path replaces the folder.
        None => folder.join(decode_uri(uri)),
    }
}

/// Reads YAML as `package:yaml`, which knows a newer version than most readers.
fn parse_yaml(text: &str) -> Result<Value> {
    fn value(node: YamlNode) -> Value {
        match node.kind {
            NodeKind::Scalar(Scalar::Null) => Value::Null,
            NodeKind::Scalar(Scalar::Bool(value)) => value.into(),
            NodeKind::Scalar(Scalar::Int(value)) => value.into(),
            NodeKind::Scalar(Scalar::Float(value)) => value.into(),
            NodeKind::Scalar(Scalar::String(value)) => value.into(),
            NodeKind::List(items) => Value::Sequence(items.into_iter().map(value).collect()),
            NodeKind::Map(entries) => {
                let entries = entries.into_iter().map(|(k, v)| (value(k), value(v)));
                Value::Mapping(entries.collect())
            }
        }
    }
    let text = text.strip_prefix('\u{feff}').unwrap_or(text);
    let node = dartr_yaml::load_yaml_node(text).map_err(|e| anyhow!("{e}"))?;
    Ok(value(node))
}

/// Before `package:yaml` 3.1.4, a text block at the end of a file without a last
/// line break has none either.
fn trim_last_text(value: &mut Value, text: &str) {
    match value {
        Value::Mapping(entries) => {
            if let Some((_, last)) = entries.iter_mut().last() {
                trim_last_text(last, text);
            }
        }
        Value::Sequence(items) => {
            if let Some(last) = items.last_mut() {
                trim_last_text(last, text);
            }
        }
        Value::String(value) => {
            let last_line = |t: &str| t.lines().last().unwrap_or_default().trim().to_owned();
            if !text.ends_with('\n') && value.ends_with('\n') && last_line(value) == last_line(text)
            {
                value.pop();
            }
        }
        _ => {}
    }
}

pub fn read_yaml(path: &Path) -> Result<(String, Value)> {
    let text =
        fs::read_to_string(path).with_context(|| format!("cannot read {}", path.display()))?;
    let value = parse_yaml(&text).with_context(|| format!("invalid YAML in {}", path.display()))?;
    Ok((text, value))
}

/// The name of an option, for messages.
pub fn option_name(key: &Value) -> &str {
    key.as_str().unwrap_or("?")
}

impl Package {
    pub fn load(root: &Path) -> Result<Package> {
        let root = real_path(root)
            .with_context(|| format!("cannot open the folder {}", root.display()))?;
        let (pubspec_text, pubspec) = read_yaml(&root.join("pubspec.yaml"))?;
        let name = pubspec["name"]
            .as_str()
            .context("pubspec.yaml has no `name`")?
            .to_owned();
        let resolved_in = if pubspec["resolution"].as_str() == Some("workspace") {
            let is_resolved = |f: &&Path| f.join("pubspec.lock").is_file();
            let folder = root.ancestors().skip(1).find(is_resolved);
            folder.context("no pubspec.lock of the workspace: run `dart pub get`")?
        } else {
            &root
        };
        let resolved_in = resolved_in.to_owned();
        let mut overrides = BTreeMap::new();
        for entry in fs::read_dir(&root)? {
            let entry = entry?;
            let file = entry.file_name().to_string_lossy().into_owned();
            if let Some(package) = file.strip_suffix(".build.yaml") {
                let package = package.split('.').next().unwrap_or_default();
                overrides.insert(package.to_owned(), fs::read_to_string(entry.path())?);
            }
        }
        let build_yaml = root.join("build.yaml");
        let (build_text, build) = if let Some(text) = overrides.get(&name) {
            let build = parse_yaml(text);
            let build = build.with_context(|| format!("invalid YAML in {name}.build.yaml"))?;
            (text.clone(), build)
        } else if build_yaml.exists() {
            read_yaml(&build_yaml)?
        } else {
            (String::new(), Value::Null)
        };
        check_keys(&build, FILE_KEYS, "the file")?;
        let (lock_text, lock) = read_yaml(&resolved_in.join("pubspec.lock"))?;
        let mut package = Package {
            name,
            lock,
            texts: [pubspec_text, lock_text, build_text],
            overrides,
            sources: Sources::default(),
            limited: HashMap::new(),
            build_files: OnceLock::new(),
            build,
            resolved_in,
            root,
        };
        if package.is_older("yaml", [3, 1, 4]) {
            trim_last_text(&mut package.build, &package.texts[2]);
        }
        package.sources = package.root_sources()?;
        package.limited = package.limited()?;
        Ok(package)
    }

    fn root_sources(&self) -> Result<Sources> {
        let sources = &target_of(&self.build, &self.name)?["sources"];
        let public = &self.build["additional_public_assets"];
        Sources::from_yaml(sources, SOURCE_FOLDERS, public, &|g| self.glob(g))
    }

    /// An analyzer reads newer language versions as the newest that it knows.
    /// The only difference that matters: before analyzer 13, `final` can be in
    /// front of all parameters, also from language version 3.13.
    pub(crate) fn limit_language_versions(&self) {
        const NEWEST: u64 = 12;
        if !self.is_older("analyzer", [13, 0, 0]) {
            return;
        }
        let path = self.resolved_in.join(".dart_tool/package_config.json");
        let text = fs::read_to_string(&path).unwrap_or_default();
        let Ok(mut config) = serde_json::from_str::<serde_json::Value>(&text) else {
            return;
        };
        let mut is_changed = false;
        for package in config["packages"].as_array_mut().into_iter().flatten() {
            let version = package["languageVersion"].as_str().unwrap_or_default();
            let minor = version.strip_prefix("3.").and_then(|m| m.parse().ok());
            if minor.is_some_and(|m: u64| m > NEWEST) {
                package["languageVersion"] = format!("3.{NEWEST}").into();
                is_changed = true;
            }
        }
        if is_changed {
            dartr_project::fs::set_overlay(&from_os(&path), Some(config.to_string()));
        }
    }

    /// The text of the `build.yaml` of the package [name] at [folder].
    fn build_text(&self, name: &str, folder: &Path) -> Option<String> {
        let own = self.overrides.get(name).cloned();
        own.or_else(|| fs::read_to_string(folder.join("build.yaml")).ok())
    }

    fn limited(&self) -> Result<HashMap<PathBuf, Visible>> {
        let mut out = HashMap::new();
        let folder = self.resolved_in.join(".dart_tool");
        let text = fs::read_to_string(folder.join("package_config.json"));
        let config: serde_json::Value = text
            .ok()
            .and_then(|t| serde_json::from_str(&t).ok())
            .unwrap_or_default();
        for package in config["packages"].as_array().into_iter().flatten() {
            let (Some(name), Some(uri)) = (package["name"].as_str(), package["rootUri"].as_str())
            else {
                continue;
            };
            let root = normalized(&path_of_uri(&folder, uri));
            // Such as `flutter_gen`, which the Flutter tool adds.
            if package["packageUri"].is_null() {
                out.insert(root, Visible::Nothing);
                continue;
            }
            let text = self.build_text(name, &root).unwrap_or_default();
            let mut visible = Visible::All;
            if name != self.name {
                let targets = self.targets_of(name, &text);
                let targets = targets.with_context(|| format!("build.yaml of package {name}"))?;
                if text.contains("sources") && !targets.is_empty() {
                    visible = Visible::Of(targets);
                }
            }
            out.insert(root, visible);
        }
        out.insert(self.root.clone(), Visible::Root);
        Ok(out)
    }

    /// The sources of the targets of the dependency [name], with [text] as its
    /// `build.yaml`. A wrong file ends the build.
    fn targets_of(&self, name: &str, text: &str) -> Result<Vec<Sources>> {
        if text.is_empty() {
            return Ok(Vec::new());
        }
        let build = parse_yaml(text)?;
        check_keys(&build, FILE_KEYS, "the file")?;
        let Some(targets) = build["targets"].as_mapping() else {
            return Ok(Vec::new());
        };
        check_target_names(targets, name)?;
        let public = &build["additional_public_assets"];
        let sources = |target: &Value| {
            check_keys(target, TARGET_KEYS, "a target")?;
            let glob = |g: &str| self.glob(g);
            Sources::from_yaml(&target["sources"], &["lib", "bin"], public, &glob)
        };
        targets.values().map(sources).collect()
    }

    /// Whether the package [name] of [key], `package:builder`, still has this builder:
    /// `<package>.build.yaml` can remove it.
    pub fn has_builder(&self, key: &str) -> bool {
        let (package, name) = key.split_once(':').unwrap_or((key, key));
        let Some(text) = self.overrides.get(package) else {
            return true;
        };
        let build = parse_yaml(text).unwrap_or_default();
        !build["builders"][name].is_null()
    }

    /// Whether the original cannot see the file at the absolute [path]. For it,
    /// there is no such file.
    pub fn is_hidden(&self, path: &str) -> bool {
        let path = &*to_os(path);
        let found = path
            .ancestors()
            .skip(1)
            .find_map(|f| Some((f, self.limited.get(f)?)));
        let Some((root, visible)) = found else {
            return false;
        };
        let file = path.strip_prefix(root).unwrap_or(path);
        let file = slashes(file);
        match visible {
            Visible::All => false,
            Visible::Nothing => true,
            Visible::Of(targets) => !targets.iter().any(|t| t.has(&file)),
            // The outputs of this build have their own rules.
            Visible::Root => {
                !file.ends_with(".g.dart")
                    && !file.ends_with(".freezed.dart")
                    && !self.is_source(&file)
            }
        }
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
        let folder = self.resolved_in.join(".dart_tool");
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
        let folder = self.resolved_in.join(".dart_tool");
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
            if name == self.name {
                continue;
            }
            let Some(text) = self.build_text(name, &path_of_uri(&folder, uri)) else {
                continue;
            };
            if !text.contains("builders:") {
                continue;
            }
            // See `targets_of` for wrong files.
            if let Ok(build) = parse_yaml(&text) {
                out.push((name.to_owned(), text, build));
            }
        }
        Ok(self.build_files.get_or_init(|| out))
    }

    /// The locked version of go_router_builder, when it is not one of
    /// [GO_ROUTER_VERSIONS].
    pub fn foreign_go_router(&self) -> Option<&str> {
        let version = self.locked_version("go_router_builder");
        version.filter(|v| !GO_ROUTER_VERSIONS.contains(v))
    }

    /// The builders that write shared parts and that are not ported, of
    /// dependencies and of the package itself.
    pub fn foreign_shared_builders(&self) -> Result<Vec<String>> {
        let mut out = Vec::new();
        for (name, _, build) in self.build_files()? {
            let is_ported = PORTED_SHARED.contains(&name.as_str())
                && !(name == "go_router_builder" && self.foreign_go_router().is_some());
            if !is_ported {
                self.add_shared_builders(name, build, &mut out);
            }
        }
        self.add_shared_builders(&self.name, &self.build, &mut out);
        Ok(out)
    }

    /// Adds the builders in [build], the `build.yaml` of package [name], that
    /// write shared parts and run for this package.
    fn add_shared_builders(&self, name: &str, build: &Value, out: &mut Vec<String>) {
        for (key, builder) in build["builders"].as_mapping().into_iter().flatten() {
            let writes_part = builder["build_extensions"]
                .as_mapping()
                .into_iter()
                .flatten()
                .filter_map(|(_, outputs)| outputs.as_sequence())
                .flatten()
                .any(|o| o.as_str().is_some_and(|o| o.ends_with(".g.part")));
            let key = key.as_str().unwrap_or_default();
            let is_applied = match builder["auto_apply"].as_str() {
                None | Some("none") => false,
                // A package does not depend on itself.
                Some("dependents") => name != self.name,
                Some(_) => true,
            };
            if writes_part && (is_applied || self.names_builder(name, key)) {
                out.push(format!("{name}:{key}"));
            }
        }
    }

    /// Whether a target in `build.yaml` configures the builder.
    fn names_builder(&self, package: &str, name: &str) -> bool {
        let mut keys = vec![
            format!("{package}:{name}"),
            format!("{package}|{name}"),
            name.to_owned(),
        ];
        if package == self.name {
            keys.push(format!(":{name}"));
        }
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
        let target = target_of(&self.build, &self.name)?;
        check_keys(&target, TARGET_KEYS, "a target")?;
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
        let own = self.dependency(package);
        let own = own.and_then(|f| self.build_text(package, &f));
        let own: Value = own.map_or(Ok(Value::Null), |text| parse_yaml(&text))?;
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
        if self.sources.default_folders {
            for folder in SOURCE_FOLDERS {
                let path = self.root.join(folder);
                if path.is_dir() {
                    self.collect(&path, &mut out)?;
                }
            }
        } else {
            self.collect(&self.root, &mut out)?;
        }
        out.retain(|f| self.is_source(f));
        out.sort();
        Ok(out)
    }

    /// The files that builders can read.
    pub fn sources(&self) -> &Sources {
        &self.sources
    }

    /// Whether the file at [path] (relative to the package) is in the `sources`
    /// of the package.
    fn is_source(&self, path: &str) -> bool {
        self.sources.has(path)
    }

    /// The texts of files besides [texts](Package::texts) that an output can
    /// depend on.
    pub(crate) fn other_texts(&self) -> Vec<String> {
        let limited = self.limited.iter().filter_map(|(folder, visible)| {
            let text = fs::read_to_string(folder.join("build.yaml"));
            matches!(visible, Visible::Of(_)).then(|| text.unwrap_or_default())
        });
        let mut out: Vec<String> = limited.collect();
        out.sort();
        let overrides = self
            .overrides
            .iter()
            .map(|(name, text)| format!("{name}: {text}"));
        out.extend(overrides);
        out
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
            // The data of macOS for a file on another file system.
            if entry.file_name().to_string_lossy().starts_with("._") {
                continue;
            }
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
                // Not a link to nothing.
                && (!kind.is_symlink() || path.is_file())
                && let Ok(relative) = path.strip_prefix(&self.root)
            {
                out.push(slashes(relative));
            }
        }
        Ok(())
    }

    /// The folder of the package [name], from `package_config.json`.
    pub fn dependency(&self, name: &str) -> Option<PathBuf> {
        let folder = self.resolved_in.join(".dart_tool");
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
        real_path(&sdk).ok().filter(|p| p.join("version").exists())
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
            overrides: BTreeMap::new(),
            sources: Sources {
                default_folders: true,
                ..Sources::default()
            },
            limited: HashMap::new(),
            resolved_in: PathBuf::new(),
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
        package.sources = package.root_sources().unwrap();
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
        assert!(!sees("{exclude: ['lib/a*']}"));
        assert!(sees("['lib/**/*.dart']"));
    }

    /// As `package:yaml`: names can start with `:`, and `yes` is a text.
    #[test]
    fn yaml() {
        let value = parse_yaml("\u{feff}a: [:b, :c]\nd: yes\n").unwrap();
        assert_eq!(value["a"][1], Value::from(":c"));
        assert_eq!(value["d"], Value::from("yes"));
        assert!(parse_yaml("# nothing\n").unwrap().is_null());
        assert!(parse_yaml("a: [ b").is_err());

        for (text, expected) in [
            ("a:\n  b: |\n    c\n    d", "c\nd"),
            ("a:\n  b: |\n    c\n    d\n", "c\nd\n"),
            ("a:\n  b: \"c\\n\"", "c\n"),
        ] {
            let mut value = parse_yaml(text).unwrap();
            trim_last_text(&mut value, text);
            assert_eq!(value["a"]["b"], Value::from(expected), "{text}");
        }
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
