//! The classes for kinds of files. Ported from
//! `lib/generators/integrations/`.

use anyhow::{Context, Result, bail};
use drr_core::emit;
use drr_core::package::Package;

use crate::assets::Asset;
use crate::config::Config;
use crate::image_size;
use crate::naming::extension;
use crate::svg_size;
use crate::version::{self, Version};

#[derive(Clone, Copy, Debug, PartialEq)]
enum Kind {
    Image,
    Svg,
    Rive,
    Lottie,
}

impl Kind {
    fn class(self) -> &'static str {
        match self {
            Kind::Image => "AssetGenImage",
            Kind::Svg => "SvgGenImage",
            Kind::Rive => "RiveGenImage",
            Kind::Lottie => "LottieGenImage",
        }
    }

    fn imports(self) -> &'static [&'static str] {
        match self {
            Kind::Image => &["'package:flutter/widgets.dart'"],
            Kind::Svg => &[
                "'package:flutter/widgets.dart'",
                "'package:flutter/services.dart'",
                "'package:flutter_svg/flutter_svg.dart' as _svg",
                "'package:vector_graphics/vector_graphics.dart' as _vg",
            ],
            Kind::Rive => &[
                "'package:flutter/widgets.dart'",
                "'package:rive/rive.dart' as _rive",
            ],
            Kind::Lottie => &[
                "'package:flutter/widgets.dart'",
                "'package:lottie/lottie.dart' as _lottie",
            ],
        }
    }
}

pub struct Integrations<'i> {
    package: &'i Package,
    /// The name in the paths of the assets, when that is on.
    name: Option<&'i str>,
    is_new_rive: bool,
    parses_metadata: bool,
    parses_animation: bool,
    /// Those that are on, and whether an asset needs it.
    kinds: Vec<(Kind, bool)>,
}

impl<'i> Integrations<'i> {
    pub fn new(package: &'i Package, config: &'i Config, version: Version) -> Result<Self> {
        let has_name = config.flag("assets.outputs.package_parameter_enabled")?;
        let mut kinds = Vec::new();
        for (key, kind) in [
            ("image", Kind::Image),
            ("flutter_svg", Kind::Svg),
            ("rive", Kind::Rive),
            ("lottie", Kind::Lottie),
        ] {
            if config.flag(&format!("integrations.{key}"))? {
                kinds.push((kind, false));
            }
        }
        Ok(Integrations {
            package,
            name: has_name.then(|| config.package()).transpose()?,
            // Older versions only know the old rive.
            is_new_rive: config.is_new_rive && version.0 >= [5, 13, 0],
            parses_metadata: config.flag("parse_metadata")?,
            parses_animation: config.flag("images.parse_animation")?,
            kinds,
        })
    }

    /// The class for [asset] and the code for its value.
    pub fn instance(&mut self, asset: &Asset) -> Result<Option<(&'static str, String)>> {
        let mut found = None;
        for (index, (kind, _)) in self.kinds.iter().enumerate() {
            if self.supports(*kind, &asset.path)? {
                found = Some(index);
                break;
            }
        }
        let Some(index) = found else {
            return Ok(None);
        };
        self.kinds[index].1 = true;
        let kind = self.kinds[index].0;
        let class = kind.class();
        let path = &asset.path;
        let mut arguments = format!("'{path}'");
        let mut constructor = "";
        match kind {
            Kind::Image => arguments.push_str(&self.image_size(path)?),
            Kind::Svg => {
                if self.parses_metadata {
                    // The original has no size for a file that is not text.
                    let text = String::from_utf8(self.read(path)?);
                    let size = text.ok().map(|t| svg_size::size(&t)).transpose();
                    if let Some((width, height)) = size.with_context(|| path.clone())?.flatten() {
                        let (width, height) = (emit::double(width), emit::double(height));
                        arguments.push_str(&format!(", size: Size({width}, {height})"));
                    }
                }
                let is_compiled = |t: &String| t == "vector_graphics_compiler";
                if extension(path) == ".vec" || asset.transformers.iter().any(is_compiled) {
                    constructor = ".vec";
                }
            }
            Kind::Rive | Kind::Lottie => {}
        }
        if !asset.flavors.is_empty() {
            let flavors: Vec<String> = asset.flavors.iter().map(|f| format!("'{f}'")).collect();
            arguments.push_str(&format!(", flavors: {{{}}},", flavors.join(", ")));
        }
        Ok(Some((class, format!("{class}{constructor}({arguments})"))))
    }

    fn supports(&self, kind: Kind, path: &str) -> Result<bool> {
        Ok(match kind {
            Kind::Image => matches!(
                mime(path).as_str(),
                "jpeg" | "jpg" | "jpe" | "png" | "gif" | "bmp" | "wbmp" | "webp"
            ),
            Kind::Svg => matches!(mime(path).as_str(), "svg" | "svgz") || extension(path) == ".vec",
            Kind::Rive => extension(path) == ".riv",
            Kind::Lottie => match (extension(path), mime(path).as_str()) {
                (".lottie" | ".tgs", _) => true,
                (_, "json") => {
                    let text = String::from_utf8(self.read(path)?);
                    is_lottie(&text.with_context(|| format!("{path} is not UTF-8"))?)
                }
                (_, "zip") => {
                    let text = json_in_zip(&self.read(path)?);
                    text.with_context(|| format!("cannot read {path}"))?
                        .is_some_and(|t| is_lottie(&t))
                }
                _ => false,
            },
        })
    }

    fn read(&self, path: &str) -> Result<Vec<u8>> {
        std::fs::read(self.package.root.join(path)).with_context(|| format!("cannot read {path}"))
    }

    fn image_size(&self, path: &str) -> Result<String> {
        if !self.parses_metadata && !self.parses_animation {
            return Ok(String::new());
        }
        let has_frames = matches!(mime(path).as_str(), "gif" | "webp");
        if self.parses_animation && has_frames {
            bail!("flutter_gen: `parse_animation` is not supported: {path} can have frames");
        }
        let size = image_size::size(&self.read(path)?);
        Ok(size.map_or(String::new(), |(width, height)| {
            let (width, height) = (emit::double(width), emit::double(height));
            format!(", size: const Size({width}, {height})")
        }))
    }

    /// The imports for the classes that are needed, and the classes.
    pub fn code(&self) -> (String, String) {
        let used = || self.kinds.iter().filter(|k| k.1).map(|k| k.0);
        let mut imports: Vec<&str> = used().flat_map(Kind::imports).copied().collect();
        imports.sort();
        imports.dedup();
        let imports = imports.iter().map(|i| format!("import {i};\n")).collect();
        let classes = used().map(|k| self.class(k) + "\n").collect();
        (imports, classes)
    }

    fn class(&self, kind: Kind) -> String {
        let template = match kind {
            Kind::Image => include_str!("templates/image.dart.txt"),
            Kind::Svg => include_str!("templates/svg.dart.txt"),
            Kind::Lottie => include_str!("templates/lottie.dart.txt"),
            Kind::Rive if self.is_new_rive => include_str!("templates/rive.dart.txt"),
            Kind::Rive => include_str!("templates/rive_classic.dart.txt"),
        };
        let (constant, deprecated, key, default) = match self.name {
            Some(name) => (
                format!("\n  static const String package = '{name}';"),
                "@Deprecated('Do not specify package for a generated library asset')\n",
                format!("'packages/{name}/$_assetName'"),
                " = package",
            ),
            None => (String::new(), "", "_assetName".to_owned(), ""),
        };
        template
            .replace("@CONSTANT@", &constant)
            .replace("@DEPRECATED@", deprecated)
            .replace("@KEY@", &key)
            .replace("@DEFAULT@", default)
    }
}

/// What `lookupMimeType` looks up: the text after the last dot of the path.
fn mime(path: &str) -> String {
    match path.rsplit_once('.') {
        Some((_, end)) if !end.is_empty() => end.to_lowercase(),
        _ => path.to_owned(),
    }
}

/// `_isValidJsonFile`.
fn is_lottie(text: &str) -> bool {
    let Ok(serde_json::Value::Object(keys)) = serde_json::from_str(text) else {
        return false;
    };
    let needed = ["w", "h", "ip", "op", "fr", "v", "layers"];
    let version = keys.get("v").and_then(|v| v.as_str());
    needed.iter().all(|k| keys.contains_key(*k))
        && version
            .and_then(version::parse)
            .is_some_and(|v| v >= ([4, 4, 0], true))
}

/// The first JSON file of a zip file.
fn json_in_zip(data: &[u8]) -> Result<Option<String>> {
    let number = |at: usize, size: usize| -> Result<usize> {
        let bytes = data.get(at..at + size).context("an incomplete zip file")?;
        Ok(bytes.iter().rev().fold(0, |n, b| n << 8 | usize::from(*b)))
    };
    let end = data.windows(4).rposition(|w| w == b"PK\x05\x06");
    let end = end.context("not a zip file")?;
    let mut at = number(end + 16, 4)?;
    for _ in 0..number(end + 10, 2)? {
        let name = data.get(at + 46..at + 46 + number(at + 28, 2)?);
        if name.context("an incomplete zip file")?.ends_with(b".json") {
            let start = number(at + 42, 4)?;
            let from = start + 30 + number(start + 26, 2)? + number(start + 28, 2)?;
            let content = data.get(from..from + number(at + 20, 4)?);
            let content = content.context("an incomplete zip file")?;
            let content = match number(at + 10, 2)? {
                0 => content.to_vec(),
                8 => miniz_oxide::inflate::decompress_to_vec(content)
                    .map_err(|e| anyhow::anyhow!("a wrong zip file: {e}"))?,
                method => bail!("compression method {method} is not supported"),
            };
            return Ok(Some(String::from_utf8(content)?));
        }
        at += 46 + number(at + 28, 2)? + number(at + 30, 2)? + number(at + 32, 2)?;
    }
    Ok(None)
}
