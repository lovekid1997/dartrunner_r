//! `assets.gen.dart`. Ported from `lib/generators/assets_generator.dart`.

use std::collections::{HashMap, VecDeque};
use std::path::Path;

use anyhow::{Context, Result, bail};
use dartr_project::paths;
use drr_core::package::{Package, from_os, to_os};
use drr_core::sort::sort;
use serde_yaml_ng::Value;

use crate::config::Config;
use crate::integrations::Integrations;
use crate::naming::{self, Style, base_name, camel_case, capitalize, extension, without_extension};
use crate::version::Version;

/// A file, or a folder with files.
#[derive(Clone, Debug)]
pub struct Asset {
    /// Relative to the package.
    pub path: String,
    pub flavors: Vec<String>,
    pub transformers: Vec<String>,
}

/// An entry of a class.
struct Statement {
    class: String,
    path: String,
    name: String,
    value: String,
    is_const: bool,
    is_folder: bool,
    has_comment: bool,
}

impl Statement {
    fn getter(&self) -> String {
        let comment = if self.is_folder {
            format!("/// Directory path: {}\n", self.path)
        } else {
            String::new()
        };
        format!(
            "{comment}{} get {} => {} {};\n",
            self.class,
            self.name,
            if self.is_const { "const" } else { "" },
            self.value
        )
    }

    fn field(&self) -> String {
        format!(
            "static const {} {} = {};",
            self.class, self.name, self.value
        )
    }
}

pub struct Generator<'g> {
    pub package: &'g Package,
    pub config: &'g Config,
    pub version: Version,
    pub integrations: Integrations<'g>,
    /// The folder of the package as in dartr.
    root: String,
}

impl<'g> Generator<'g> {
    pub fn new(package: &'g Package, config: &'g Config, version: Version) -> Result<Self> {
        Ok(Generator {
            package,
            config,
            version,
            integrations: Integrations::new(package, config, version)?,
            root: from_os(&package.root),
        })
    }

    /// The classes, without the ones of the integrations.
    pub fn classes(&mut self) -> Result<String> {
        for old in ["style", "package_parameter_enabled"] {
            if self.config.has(&format!("assets.{old}")) {
                bail!("flutter_gen: `assets.{old}` is now `assets.outputs.{old}`");
            }
        }
        match self.config.text("assets.outputs.style")? {
            "dot-delimiter" => self.dot_style(),
            "snake-case" => self.flat_style(Style::Snake),
            "camel-case" => self.flat_style(Style::Camel),
            style => bail!("flutter_gen: `{style}` is not a style"),
        }
    }

    fn is_folder(&self, path: &str) -> bool {
        to_os(&paths::join(&self.root, path)).is_dir()
    }

    /// `_getAssetRelativePathList`.
    fn list(&self) -> Result<Vec<Asset>> {
        let mut entries: Vec<Asset> = Vec::new();
        let mut others: Vec<Asset> = Vec::new();
        for entry in self.config.all_assets()? {
            if let Some(path) = entry.as_str() {
                if !entries.iter().any(|e| e.path == path) {
                    entries.push(Asset {
                        path: path.to_owned(),
                        flavors: Vec::new(),
                        transformers: Vec::new(),
                    });
                }
            } else if entry.is_mapping() {
                let path = entry["path"].as_str().context("an asset has no `path`")?;
                let texts = |list: &Value, of: fn(&Value) -> &Value| -> Result<Vec<String>> {
                    let mut out: Vec<String> = Vec::new();
                    for item in list.as_sequence().into_iter().flatten() {
                        let text = of(item).as_str();
                        let text = text.with_context(|| format!("the options of asset {path}"))?;
                        if !out.iter().any(|o| o == text) {
                            out.push(text.to_owned());
                        }
                    }
                    Ok(out)
                };
                let path = path.trim();
                if others.iter().any(|e| e.path == path) {
                    bail!("pubspec.yaml: several entries for the asset {path}");
                }
                others.push(Asset {
                    path: path.to_owned(),
                    flavors: texts(&entry["flavors"], |v| v)?,
                    transformers: texts(&entry["transformers"], |v| &v["package"])?,
                });
            }
        }
        entries.append(&mut others);

        let mut out: Vec<Asset> = Vec::new();
        for entry in entries {
            let path = paths::normalize(&paths::join(&self.root, entry.path.trim()));
            let mut add = |path: &str| {
                let path = paths::relative(path, &self.root);
                out.push(Asset {
                    path,
                    ..entry.clone()
                });
            };
            let real = to_os(&path);
            if real.is_dir() {
                for name in files(&real)? {
                    add(&paths::join(&path, &name));
                }
            } else if real.is_file() {
                add(&path);
            }
        }
        for pattern in self.config.texts("assets.exclude")? {
            let pattern = self.package.glob(pattern)?;
            out.retain(|a| !pattern.is_match(&a.path));
        }
        Ok(out)
    }

    /// `_createAssetTypeStatement`. `None` for a file that is left out.
    fn statement(&mut self, asset: &Asset, name: String) -> Result<Option<Statement>> {
        let path = asset.path.clone();
        if self.is_folder(&path) {
            let class = folder_class(&path)?;
            return Ok(Some(Statement {
                value: format!("{class}()"),
                class,
                path,
                name,
                is_const: true,
                is_folder: true,
                has_comment: false,
            }));
        }
        let is_swap = [".DS_Store", ".swp"].contains(&extension(&path));
        if is_swap || without_extension(base_name(&path)) == ".DS_Store" {
            return Ok(None);
        }
        let (class, value, is_const) = match self.integrations.instance(asset)? {
            Some((class, value)) => (class.to_owned(), value, true),
            None => {
                let prefix = self.package_name()?;
                let prefix = prefix.map_or(String::new(), |p| format!("packages/{p}/"));
                ("String".to_owned(), format!("'{prefix}{path}'"), false)
            }
        };
        Ok(Some(Statement {
            class,
            path,
            name,
            value,
            is_const,
            is_folder: false,
            has_comment: true,
        }))
    }

    fn package_name(&self) -> Result<Option<&'g str>> {
        let is_on = self
            .config
            .flag("assets.outputs.package_parameter_enabled")?;
        is_on.then(|| self.config.package()).transpose()
    }

    /// Such as `Assets.images.logo`.
    fn dot_style(&mut self) -> Result<String> {
        // Each file and the folders above it.
        let mut nodes: HashMap<String, Asset> = HashMap::new();
        for asset in self.list()? {
            let mut path = asset.path.clone();
            while path != "." {
                let parent = paths::dirname(&path).to_owned();
                nodes.entry(path.clone()).or_insert_with(|| Asset {
                    path,
                    ..asset.clone()
                });
                path = parent;
            }
        }
        let mut children: HashMap<String, Vec<Asset>> = HashMap::new();
        for asset in nodes.into_values() {
            let parent = paths::dirname(&asset.path).to_owned();
            children.entry(parent).or_default().push(asset);
        }
        for list in children.values_mut() {
            list.sort_by_cached_key(|a| sort_key(&a.path));
        }

        let has_folder_path = self.config.flag("assets.outputs.directory_path_enabled")?;
        let package = self.package_name()?;
        let mut queue: VecDeque<Asset> = children.get(".").cloned().unwrap_or_default().into();
        let mut out = String::new();
        let mut fields = Vec::new();
        while let Some(asset) = queue.pop_front() {
            let is_top = paths::dirname(&asset.path) == ".";
            if !self.is_folder(&asset.path) {
                if is_top {
                    let names = naming::unique(&[&asset.path], Style::Camel, false)?;
                    let name = names.into_iter().next().context("no name")?.1;
                    let statement = self.statement(&asset, name)?;
                    let path = &asset.path;
                    fields.push(statement.with_context(|| format!("{path} cannot be an asset"))?);
                }
                continue;
            }
            let own = children.get(&asset.path).cloned().unwrap_or_default();
            let own_paths: Vec<&str> = own.iter().map(|a| a.path.as_str()).collect();
            let mut statements = Vec::new();
            for (index, name) in naming::unique(&own_paths, Style::Camel, true)? {
                statements.extend(self.statement(&own[index], name)?);
            }
            if ["assets", "asset"].contains(&asset.path.as_str()) {
                fields.append(&mut statements);
            } else {
                let class = folder_class(&asset.path)?;
                let folder = has_folder_path.then(|| match package {
                    Some(package) => format!("packages/{package}/{}", asset.path),
                    None => asset.path.clone(),
                });
                out.push_str(&folder_definition(&class, &statements, folder.as_deref()));
                out.push('\n');
                if is_top {
                    fields.push(Statement {
                        value: format!("{class}()"),
                        class,
                        name: camel_case(without_extension(base_name(&asset.path)))?,
                        path: asset.path,
                        is_const: true,
                        is_folder: true,
                        has_comment: true,
                    });
                }
            }
            queue.extend(own);
        }
        let block: Vec<String> = fields.iter().map(Statement::field).collect();
        out.push_str(&self.main_class(&fields, &block.join("\n"))?);
        out.push('\n');
        Ok(out)
    }

    /// Such as `Assets.imagesLogo`.
    fn flat_style(&mut self, style: Style) -> Result<String> {
        let mut assets = self.list()?;
        sort(&mut assets, &|a, b| {
            sort_key(&a.path).cmp(&sort_key(&b.path)) as i32
        });
        let all: Vec<&str> = assets.iter().map(|a| a.path.as_str()).collect();
        let mut fields = Vec::new();
        for (index, name) in naming::unique(&all, style, false)? {
            fields.extend(self.statement(&assets[index], name)?);
        }
        let block: Vec<String> = fields
            .iter()
            .map(|f| format!("/// File path: {}\n{}\n", f.path, f.field()))
            .collect();
        self.main_class(&fields, &block.join("\n"))
    }

    fn main_class(&self, statements: &[Statement], block: &str) -> Result<String> {
        let name = self.config.text("assets.outputs.class_name")?;
        let package = match self.package_name()? {
            Some(package) => format!("\n  static const String package = '{package}';"),
            None => String::new(),
        };
        let start = crate::class_start(self.version, name, &format!("const {name}._();"));
        let values = values(statements, "static ");
        Ok(format!("{start}{package}\n\n  {block}\n  {values}\n}}\n"))
    }
}

/// The names of the files in [folder], also of links to files.
fn files(folder: &Path) -> Result<Vec<String>> {
    let mut out = Vec::new();
    let entries = std::fs::read_dir(folder);
    for entry in entries.with_context(|| format!("cannot list {}", folder.display()))? {
        let entry = entry?;
        if entry.path().is_file() {
            let name = entry.file_name().into_string();
            let name = name.map_err(|n| anyhow::anyhow!("{n:?} is not UTF-8"))?;
            out.push(name);
        }
    }
    out.sort();
    Ok(out)
}

/// The original sorts the paths of the system, with `\` on Windows.
fn sort_key(path: &str) -> Vec<u16> {
    let units = path.encode_utf16();
    if cfg!(windows) {
        let slash = |c| {
            if c == u16::from(b'/') {
                u16::from(b'\\')
            } else {
                c
            }
        };
        units.map(slash).collect()
    } else {
        units.collect()
    }
}

fn folder_class(path: &str) -> Result<String> {
    Ok(format!("${}Gen", capitalize(&camel_case(path)?)))
}

/// `_assetValuesDefinition`.
fn values(statements: &[Statement], prefix: &str) -> String {
    let files: Vec<&Statement> = statements.iter().filter(|s| !s.is_folder).collect();
    let Some(first) = files.first() else {
        return String::new();
    };
    let is_same = files.iter().all(|f| f.class == first.class);
    let class = if is_same { &first.class } else { "dynamic" };
    let names: Vec<&str> = files.iter().map(|f| f.name.as_str()).collect();
    format!(
        "  /// List of all assets\n  {prefix}List<{class}> get values => [{}];",
        names.join(", ")
    )
}

/// `_directoryClassGenDefinition`.
fn folder_definition(class: &str, statements: &[Statement], path: Option<&str>) -> String {
    let block: Vec<String> = statements
        .iter()
        .map(|s| {
            let comment = if s.has_comment {
                format!("/// File path: {}\n", s.path)
            } else {
                String::new()
            };
            format!("{comment}{}\n", s.getter())
        })
        .collect();
    let path = path.map_or(String::new(), |path| {
        format!("  /// Directory path: {path}\n  String get path => '{path}';\n")
    });
    format!(
        "class {class} {{\n  const {class}();\n  \n  {}\n  {path}\n  {}\n}}\n",
        block.join("\n"),
        values(statements, "")
    )
}
