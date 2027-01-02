//! Port of injectable_generator 2.2.0 to 3.1.4: both of its builders.

mod config;
mod emit;
mod hash;
mod listing;
mod model;
mod resolve;
mod types;

use std::collections::HashSet;
use std::path::{Path, PathBuf};
use std::rc::Rc;
use std::sync::{LazyLock, OnceLock};

use anyhow::{Context, Result, anyhow, bail};
use drr_core::emit::CodeBuilder;
use drr_core::generator::{Collected, Collection, Generator, Input, Kind};
use drr_core::glob;
use drr_core::output;
use drr_core::package::{BuilderConfig, Package, from_os, slashes, to_os};
use regex::Regex;

use crate::config::Dep;
use crate::emit::Emitter;
use crate::model::{External, Init, Summary, TypeRef};
use crate::resolve::Resolver;
use crate::types::{Importer, Type};

/// The behaviors of `package:injectable_generator`.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum Version {
    V2_2_0,
    V2_3_0,
    V2_4_0,
    V2_4_1,
    V2_4_2,
    V2_5_0,
    V2_5_1,
    V2_6_0,
    V2_6_1,
    V2_6_2,
    V2_7_0,
    V2_8_0,
    V2_8_1,
    V2_9_0,
    V2_11_0,
    V2_11_1,
    V2_12_0,
    V3_0_0,
    V3_1_0,
    V3_1_4,
}

pub const VERSIONS: &[(&str, Version)] = &[
    ("2.2.0", Version::V2_2_0),
    ("2.3.0", Version::V2_3_0),
    ("2.4.0", Version::V2_4_0),
    ("2.4.1", Version::V2_4_1),
    ("2.4.2", Version::V2_4_2),
    ("2.5.0", Version::V2_5_0),
    ("2.5.1", Version::V2_5_1),
    ("2.6.0", Version::V2_6_0),
    ("2.6.1", Version::V2_6_1),
    ("2.6.2", Version::V2_6_2),
    ("2.7.0", Version::V2_7_0),
    ("2.8.0", Version::V2_8_0),
    ("2.8.1", Version::V2_8_1),
    ("2.9.0", Version::V2_9_0),
    ("2.9.1", Version::V2_9_0),
    ("2.10.0", Version::V2_9_0),
    ("2.11.0", Version::V2_11_0),
    ("2.11.1", Version::V2_11_1),
    ("2.12.0", Version::V2_12_0),
    ("2.12.1", Version::V2_12_0),
    ("3.0.0", Version::V3_0_0),
    ("3.0.1", Version::V3_0_0),
    ("3.0.2", Version::V3_0_0),
    ("3.1.0", Version::V3_1_0),
    ("3.1.1", Version::V3_1_0),
    ("3.1.2", Version::V3_1_0),
    ("3.1.3", Version::V3_1_0),
    ("3.1.4", Version::V3_1_4),
];

/// The option `auto_register`: which classes need no annotation.
#[derive(Debug, Default)]
pub struct AutoRegister {
    class: Option<regress::Regex>,
    file: Option<regress::Regex>,
}

impl AutoRegister {
    fn matches(&self, class: &str, file: &str) -> bool {
        self.class.as_ref().is_some_and(|r| r.find(class).is_some())
            || self.file.as_ref().is_some_and(|r| r.find(file).is_some())
    }
}

struct Injectable {
    /// Finds the dependencies.
    builder: BuilderConfig,
    /// Writes the config files.
    config: BuilderConfig,
    version: Version,
    auto_register: AutoRegister,
    root: PathBuf,
    /// [root](Injectable::root) as in the paths of libraries.
    root_path: String,
    package: String,
    glob_matches_no_folder: bool,
    /// Which of [HARMLESS] the package declares.
    declared: OnceLock<HashSet<String>>,
    has_invalid_type: bool,
    types_have_bounds: bool,
    is_analyzer_8: bool,
    style: CodeBuilder,
    /// The first lines of a config file.
    header: &'static str,
    release: output::Release,
}

/// The generator, when [package] uses injectable_generator.
pub fn load(package: &Package) -> Result<Option<Box<dyn Generator>>> {
    let name = "injectable_generator";
    if package.locked_version(name).is_none() {
        return Ok(None);
    }
    let version = package.require_version(name, VERSIONS)?;
    if package.is_older("build_resolvers", [2, 1, 0]) {
        bail!("{name} needs build_resolvers 2.1.0 or later");
    }
    let builder = package.builder_config(name, "injectable_builder")?;
    let mut auto_register = AutoRegister::default();
    let option = |name: &str| builder.options.get(name).filter(|v| !v.is_null());
    if let Some(value) = option("auto_register") {
        let value = value.as_bool();
        if value.context("build.yaml: `auto_register` of injectable_generator must be a bool")? {
            let pattern = |name: &str| -> Result<Option<regress::Regex>> {
                let Some(value) = option(name) else {
                    return Ok(None);
                };
                let text = value.as_str().context("not a string");
                let regex = text.and_then(|t| Ok(regress::Regex::new(t)?));
                Ok(Some(regex.with_context(|| {
                    format!("build.yaml: `{name}` of injectable_generator")
                })?))
            };
            auto_register = AutoRegister {
                class: pattern("class_name_pattern")?,
                file: pattern("file_name_pattern")?,
            };
        }
    }
    Ok(Some(Box::new(Injectable {
        config: package.builder_config(name, "injectable_config_builder")?,
        builder,
        version,
        auto_register,
        root: package.root.clone(),
        root_path: from_os(&package.root),
        package: package.name.clone(),
        glob_matches_no_folder: !package.is_older("glob", [2, 2, 0]),
        declared: OnceLock::new(),
        types_have_bounds: !package.is_older("analyzer", [10, 2, 0]),
        has_invalid_type: !package.is_older("analyzer", [5, 13, 0]),
        is_analyzer_8: !package.is_older("analyzer", [8, 0, 0]),
        style: CodeBuilder::of(package),
        header: output::unit_header(package),
        release: output::release(package),
    })))
}

/// Annotations that never lead to a dependency, unless the package has a
/// declaration with the same name. Any other can be a class or a constant of the
/// user.
const HARMLESS: &[&str] = &[
    "Assert",
    "Body",
    "DELETE",
    "Default",
    "Deprecated",
    "DioResponseType",
    "Envied",
    "EnviedField",
    "Extra",
    "Extras",
    "Field",
    "FormUrlEncoded",
    "Freezed",
    "GET",
    "GenerateMocks",
    "GenerateNiceMocks",
    "Header",
    "Headers",
    "HiveField",
    "HiveType",
    "Implements",
    "JS",
    "JsonEnum",
    "JsonKey",
    "JsonSerializable",
    "JsonValue",
    "MultiPart",
    "PATCH",
    "POST",
    "PUT",
    "Part",
    "Path",
    "Queries",
    "Query",
    "RestApi",
    "Riverpod",
    "RoutePage",
    "With",
    "deprecated",
    "experimental",
    "factory",
    "freezed",
    "immutable",
    "internal",
    "isTest",
    "mustCallSuper",
    "nonVirtual",
    "optionalTypeArgs",
    "override",
    "pragma",
    "protected",
    "required",
    "riverpod",
    "sealed",
    "unfreezed",
    "useResult",
    "visibleForOverriding",
    "visibleForTesting",
];

static ANNOTATION: LazyLock<Regex> =
    LazyLock::new(|| Regex::new(r"@\s*(?:\w+\s*\.\s*)?([\w$]+)").unwrap());
static DECLARED: LazyLock<Regex> = LazyLock::new(|| {
    let names = HARMLESS.join("|");
    Regex::new(&format!(
        r"\b(?:const|class|typedef|[\w$>?]+)\s+({names})\b\s*[=<{{ ]"
    ))
    .unwrap()
});

impl Generator for Injectable {
    fn builder(&self) -> &BuilderConfig {
        &self.builder
    }

    /// The file with the init needs only the second builder.
    fn matches(&self, file: &str) -> bool {
        self.builder.matches(file) || self.config.matches(file)
    }

    fn kind(&self) -> Kind {
        Kind::Library(".config.dart")
    }

    fn annotations(&self) -> &'static [&'static str] {
        &[]
    }

    fn see_all(&self, texts: &[&str]) {
        let names = texts.iter().flat_map(|t| DECLARED.captures_iter(t));
        let names = names.map(|c| c[1].to_owned()).collect();
        let _ = self.declared.set(names);
    }

    fn may_have_output(&self, _file: &str, text: &str) -> bool {
        let is_other = |c: regex::Captures<'_>| {
            let declared = self.declared.get();
            !HARMLESS.contains(&&c[1]) || declared.is_some_and(|d| d.contains(&c[1]))
        };
        if ANNOTATION.captures_iter(text).any(is_other) {
            return true;
        }
        // A class can also be in a part, with another file name.
        let AutoRegister { class, file } = &self.auto_register;
        // Generated code in a part has classes too.
        let has_class = text.contains("class") || text.contains("part");
        has_class && (class.is_some() || file.is_some())
    }

    fn outputs(&self, file: &str) -> Vec<String> {
        let base = file.strip_suffix(".dart").unwrap_or(file);
        let extensions = [".config.dart", ".module.dart"];
        extensions.map(|e| format!("{base}{e}")).to_vec()
    }

    fn collects(&self) -> bool {
        true
    }

    fn generate(&self, input: &Input<'_, '_>) -> Result<Option<String>> {
        let summary = input.with_constants(|constants| {
            let resolver = Resolver {
                constants,
                version: self.version,
                auto_register: &self.auto_register,
                has_invalid_type: self.has_invalid_type,
                types_have_bounds: self.types_have_bounds,
                is_analyzer_8: self.is_analyzer_8,
            };
            resolver.summary(input)
        })?;
        if summary.dependencies.is_empty() && summary.inits.is_empty() {
            return Ok(None);
        }
        Ok(Some(serde_json::to_string(&summary)?))
    }

    fn collect(&self, collection: &Collection<'_>) -> Collected {
        let mut out = Collected::default();
        let mut summaries: Vec<(&str, Result<Summary>)> = Vec::new();
        let mut texts: Vec<_> = collection.texts.iter().collect();
        let places = drr_core::listing::places(&self.root, texts.iter().map(|t| t.0.as_str()));
        texts.sort_by_key(|t| places.get(&t.0).copied());
        for (file, text) in texts {
            let summary = match text {
                Ok(None) => continue,
                Ok(Some(text)) => serde_json::from_str::<Summary>(text).map_err(Into::into),
                Err(error) => {
                    // The original goes on without this library, but the build
                    // fails.
                    let output = format!(
                        "{}.injectable.json",
                        file.strip_suffix(".dart").unwrap_or(file)
                    );
                    out.outputs.push((output, Err(anyhow!("{error:#}"))));
                    Err(anyhow!("it needs {file}, which has an error"))
                }
            };
            let mut summary = summary;
            if let Ok(summary) = &mut summary
                && !self.builder.matches(file)
            {
                summary.dependencies.clear();
            }
            summaries.push((file, summary));
        }
        // The modules first: a config does not use one that has an error.
        let is_micro = |s: &Summary| matches!(s.inits.as_slice(), [i] if i.is_micro_package);
        let mut in_order: Vec<(&str, &Summary, bool)> = (summaries.iter())
            .filter_map(|(file, s)| s.as_ref().ok().map(|s| (*file, s, is_micro(s))))
            .collect();
        in_order.sort_by_key(|&(_, _, is_micro)| !is_micro);
        let mut failed: Vec<String> = Vec::new();
        for (file, summary, is_micro) in in_order {
            if summary.inits.is_empty() || !self.config.matches(file) {
                continue;
            }
            let [config, module] = <[String; 2]>::try_from(self.outputs(file)).expect("two");
            let output = if is_micro { module } else { config };
            let result = if let [init] = summary.inits.as_slice() {
                self.write(
                    file,
                    init,
                    &summaries,
                    collection,
                    &failed,
                    &mut out.warnings,
                )
            } else {
                Err(anyhow!("a library can only have one @InjectableInit"))
            };
            if is_micro && result.is_err() {
                failed.push(output.clone());
            }
            out.outputs.push((output, result.map(Some)));
        }
        out
    }
}

impl Injectable {
    fn importer<'i>(&'i self, collection: &'i Collection<'_>, file: &str) -> Result<Importer<'i>> {
        Ok(Importer(drr_core::importer::Importer {
            exporters: (collection.exporters)(file),
            root: &self.root_path,
            package: &self.package,
        }))
    }

    /// `generateForAnnotatedElement`.
    fn write(
        &self,
        file: &str,
        init: &Init,
        summaries: &[(&str, Result<Summary>)],
        collection: &Collection<'_>,
        failed: &[String],
        warnings: &mut Vec<String>,
    ) -> Result<String> {
        let [config, module] = <[String; 2]>::try_from(self.outputs(file)).expect("two");
        let output = &if init.is_micro_package {
            module
        } else {
            config
        };
        let folders = match init.folders.as_slice() {
            [folder] => folder.clone(),
            folders => format!("{{{}}}", folders.join(",")),
        };
        let pattern = format!("{folders}/**.injectable.json");
        let wanted = glob::compile(&pattern, self.glob_matches_no_folder)?;
        let mut all: Vec<Dep> = Vec::new();
        for (file, summary) in summaries {
            let base = file.strip_suffix(".dart").unwrap_or(file);
            if !wanted.is_match(&format!("{base}.injectable.json")) {
                continue;
            }
            let summary = summary.as_ref().map_err(|e| anyhow!("{e}"))?;
            if summary.dependencies.is_empty() {
                continue;
            }
            let importer = self.importer(collection, file)?;
            for dependency in &summary.dependencies {
                let dependency = importer.dependency(dependency);
                all.push(Rc::new(dependency.with_context(|| format!("in {file}"))?));
            }
        }
        let library = to_os(&init.file);
        let target = slashes(library.strip_prefix(&self.root).unwrap_or(&library));
        let uri = |file: &str| match file.strip_prefix("lib/") {
            Some(path) => format!("package:{}/{path}", self.package),
            None => format!("asset:{}/{file}", self.package),
        };

        let importer = self.importer(collection, file)?;
        let ignored = importer.all(&init.ignored_types)?;
        let externals = |list: &[External<TypeRef>]| -> Result<Vec<External<Type>>> {
            let mut out: Vec<External<Type>> = Vec::new();
            for external in list {
                let module = importer.ty(&external.module)?;
                let scope = external.scope.clone();
                if !{ out.iter() }.any(|o| o.module.is_same(&module) && o.scope == scope) {
                    out.push(External { module, scope });
                }
            }
            Ok(out)
        };
        let existing = (collection.existing)(output);
        let mut before = externals(&init.before)?;
        let after = externals(&init.after)?;
        let known: Vec<Type> = (before.iter().chain(&after))
            .map(|e| e.module.clone())
            .collect();
        if !init.is_micro_package && init.includes_micro_packages {
            let root = init.root_folder.as_deref().unwrap_or("");
            let is_micro = |s: &Result<Summary>| {
                let inits = s.as_ref().map(|s| s.inits.as_slice());
                inits.is_ok_and(|i| i.iter().any(|i| i.is_micro_package))
            };
            // Those that this build writes: in the original, it is a matter
            // of time whether they are there. So the present file counts, and
            // without one they are.
            let own = summaries.iter().filter(|s| is_micro(&s.1));
            let own = own.map(|(file, _)| self.outputs(file).swap_remove(1));
            let own: Vec<String> = own.collect();
            let is_used = |module: &String| {
                let import = uri(module);
                let relative = emit::relative_import(&import, &uri(&target));
                let has = |text: &str| {
                    [&import, &relative]
                        .iter()
                        .any(|i| text.contains(&format!("'{i}'")))
                };
                !failed.contains(module) && existing.as_deref().is_none_or(has)
            };
            let used: Vec<&String> = own.iter().filter(|m| is_used(m)).collect();
            let has_error = |file: &str| summaries.iter().any(|s| s.0 == file && s.1.is_err());
            // Also not what a build before this one wrote: it is removed.
            let is_skipped = |path: &Path| {
                let module = path.strip_prefix(&self.root).ok().map(slashes);
                let Some(module) = module.filter(|m| !used.contains(&m)) else {
                    return false;
                };
                let source = module.replace(".module.dart", ".dart");
                own.contains(&module)
                    || self.config.matches(&source)
                        && self.root.join(&source).is_file()
                        && !has_error(&source)
            };
            let folder = self.root.join(Path::new(root));
            let mut modules = config::module_files(&folder, &is_skipped)?;
            for module in used {
                let import = uri(module);
                if self.root.join(module).starts_with(&folder)
                    && !modules.iter().any(|m| m.1 == import)
                {
                    let name = emit::capitalize(&pascal_case(&self.package));
                    modules.push((format!("{name}PackageModule"), import));
                }
            }
            for (name, import) in modules {
                let module = Type {
                    name,
                    import: Some(import),
                    ..Type::default()
                };
                if !known.iter().any(|k| k.is_same(&module))
                    && !{ before.iter() }.any(|b| b.module.is_same(&module) && b.scope.is_none())
                {
                    let scope = None;
                    before.push(External { module, scope });
                }
            }
        }
        let mut packages = init.ignored_packages.clone();
        for module in &known {
            let import = module.import.as_deref().unwrap_or_default();
            let path = import.split_once(':').map_or(import, |(_, path)| path);
            packages.push(path.split('/').next().unwrap_or_default().to_owned());
        }
        let missing = config::missing(&all, &ignored, &packages);
        if !missing.is_empty() {
            let text = missing.join("\n  ");
            if init.throws_on_missing {
                bail!("missing dependencies:\n  {text}");
            }
            warnings.push(format!("missing dependencies in {output}:\n  {text}"));
        }
        config::check(&all, init.allows_multiple)?;
        if !init.environments.is_empty() {
            let is_wanted = |e: &String| init.environments.iter().any(|w| w.as_ref() == Some(e));
            all.retain(|d| d.environments.is_empty() || d.environments.iter().any(is_wanted));
        }

        let mut emitter = Emitter {
            version: self.version,
            init,
            target: uri(&target),
            package: init.is_micro_package.then(|| pascal_case(&self.package)),
            before,
            after,
            existing: "",
            style: self.style,
        };
        let write = |emitter: &Emitter<'_>, all: &[Dep]| -> Result<String> {
            let code = output::format(&emitter.library(all)?, self.release.with_short_style())?;
            const HEADER: &str = "// GENERATED CODE - DO NOT MODIFY BY HAND";
            if init.is_micro_package {
                if self.version >= Version::V3_0_0 {
                    return Ok(format!("{HEADER}\n{code}"));
                }
                let name = emit::capitalize(&pascal_case(&self.package));
                return Ok(format!(
                    "//@GeneratedMicroModule;{name}PackageModule;{}\n{HEADER}\n{code}",
                    uri(output)
                ));
            }
            let line = format!("// {}", "*".repeat(74));
            let code = format!(
                "{}\n\n{line}\n// InjectableConfigGenerator\n{line}\n\n{}\n",
                self.header,
                code.trim()
            );
            output::format(&code, self.release.with_language(init.language))
        };
        // First the order of the file system, then that of the present file.
        let first = write(&emitter, &all)?;
        let Some(existing) = existing.filter(|e| *e != first) else {
            return Ok(first);
        };
        let count = all.len();
        listing::sort_as(&existing, &emitter.target, &mut all);
        let second = write(&emitter, &all)?;
        if second == existing || self.version >= Version::V2_6_1 {
            return Ok(second);
        }
        emitter.existing = &existing;
        let third = write(&emitter, &all)?;
        // From 24 on, the original sorts with random numbers.
        let is_right = third == existing || count >= 24;
        Ok(if is_right { third } else { second })
    }
}

/// `pascalCase` of `package:recase`, for the name of a package.
fn pascal_case(name: &str) -> String {
    let words = name.split('_').filter(|w| !w.is_empty());
    let word = |w: &str| format!("{}{}", w[..1].to_uppercase(), w[1..].to_lowercase());
    words.map(word).collect()
}
