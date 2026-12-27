//! Port of riverpod_generator: `lib/src/riverpod_generator.dart` and
//! `lib/src/parse_generator.dart`, with the parts of riverpod_analyzer_utils
//! that change the output.
//!
//! The modules name the source of 2.6.3; what older versions do differently is
//! marked where it happens.

mod parse;
mod templates;
mod v3;

use anyhow::{Result, bail};
use drr_core::generator::{Generator, Input, Kind};
use drr_core::output;
use drr_core::package::{BuilderConfig, Package};
use drr_core::source::Writes;
use serde_yaml_ng::{Mapping, Value as Yaml};

/// The behaviors of `package:riverpod_generator`.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum Version {
    V2_3_0,
    V2_3_2,
    V2_3_5,
    V2_3_10,
    V2_4_0,
    V2_4_4,
    V2_6_1,
    V3_0_0,
    /// With analyzer_buffer 0.1.
    V4_0_0,
    /// With analyzer_buffer 0.3.
    V4_0_2,
    /// Also 4.0.7 to 4.0.9.
    V4_0_4,
    /// The types of riverpod have the prefix of their import.
    V4_0_10,
}

use Version::*;

pub const VERSIONS: &[(&str, Version)] = &[
    ("2.3.0", V2_3_0),
    ("2.3.1", V2_3_0),
    ("2.3.2", V2_3_2),
    ("2.3.3", V2_3_2),
    ("2.3.5", V2_3_5),
    ("2.3.6", V2_3_5),
    ("2.3.7", V2_3_5),
    ("2.3.8", V2_3_5),
    ("2.3.9", V2_3_5),
    ("2.3.10", V2_3_10),
    ("2.3.11", V2_3_10),
    ("2.4.0", V2_4_0),
    ("2.4.2", V2_4_0),
    ("2.4.3", V2_4_0),
    ("2.4.4", V2_4_4),
    ("2.6.1", V2_6_1),
    ("2.6.2", V2_6_1),
    ("2.6.3", V2_6_1),
    ("2.6.4", V2_6_1),
    ("2.6.5", V2_6_1),
    ("3.0.0", V3_0_0),
    ("3.0.1", V3_0_0),
    ("3.0.2", V3_0_0),
    ("3.0.3", V3_0_0),
    ("4.0.0+1", V4_0_0),
    ("4.0.2", V4_0_2),
    ("4.0.3", V4_0_2),
    ("4.0.4", V4_0_4),
    ("4.0.7", V4_0_4),
    ("4.0.8", V4_0_4),
    ("4.0.9", V4_0_4),
    ("4.0.10", V4_0_10),
];

/// What the locked packages do.
#[derive(Clone, Copy, Debug)]
pub struct Behavior {
    version: Version,
    /// riverpod_analyzer_utils 0.4.3: `build` returns `FutureOr` for a `Future`.
    build_returns_future_or: bool,
    /// The analyzer has `InvalidType`.
    has_invalid_type: bool,
    /// Before analyzer 6.5.0, which writes `for (var(a, b) in c)`.
    old_for: bool,
    /// Before analyzer 10.2: see `v3::buffer::Code`.
    in_order_of_call: bool,
    /// Before analyzer 12: also the comments before a parameter that has a doc
    /// comment.
    reads_all_comments: bool,
    /// Since analyzer 13.
    all_parameter_docs: bool,
    writes: Writes,
}

/// `BuildYamlOptions`.
#[derive(Clone, Debug, Default)]
pub struct Options {
    prefix: Option<String>,
    family_prefix: Option<String>,
    suffix: Option<String>,
    family_suffix: Option<String>,
    /// Since version 3.
    strip_pattern: Option<String>,
}

impl Options {
    fn from_yaml(options: &Mapping) -> Result<Options> {
        let mut out = Options::default();
        for (key, value) in options {
            let field = match key.as_str() {
                Some("provider_name_prefix") => &mut out.prefix,
                Some("provider_family_name_prefix") => &mut out.family_prefix,
                Some("provider_name_suffix") => &mut out.suffix,
                Some("provider_family_name_suffix") => &mut out.family_suffix,
                Some("provider_name_strip_pattern") => &mut out.strip_pattern,
                _ => continue,
            };
            match value {
                Yaml::Null => {}
                Yaml::String(text) => *field = Some(text.clone()),
                _ => bail!(
                    "build.yaml: `{}` of riverpod_generator must be a string",
                    drr_core::package::option_name(key)
                ),
            }
        }
        Ok(out)
    }

    /// `providerNameFor` and `providerFamilyNameFor`.
    fn provider_name(&self, name: &str, is_family: bool) -> String {
        let of_family = |family: &Option<String>, all: &Option<String>| {
            let family = family.as_ref().filter(|_| is_family);
            family.or(all.as_ref()).cloned()
        };
        let prefix = of_family(&self.family_prefix, &self.prefix).unwrap_or_default();
        let suffix = of_family(&self.family_suffix, &self.suffix);
        let suffix = suffix.unwrap_or_else(|| "Provider".to_owned());
        let name = if prefix.is_empty() {
            lower_first(name)
        } else {
            titled(name)
        };
        format!("{prefix}{name}{suffix}")
    }
}

impl Options {
    /// `providerName`. The defaults of a family are not those of other
    /// providers any more.
    fn provider_name_v3(&self, name: &str, is_family: bool) -> Result<String> {
        let (prefix, suffix) = if is_family {
            (&self.family_prefix, &self.family_suffix)
        } else {
            (&self.prefix, &self.suffix)
        };
        let prefix = prefix.as_deref().unwrap_or_default();
        let suffix = suffix.as_deref().unwrap_or("Provider");
        let pattern = self.strip_pattern.as_deref().unwrap_or("Notifier$");
        let pattern = regex::Regex::new(pattern).map_err(|e| {
            anyhow::anyhow!("build.yaml: `provider_name_strip_pattern` is not supported: {e}")
        })?;
        let name = pattern.replace_all(name, "");
        let name = if prefix.is_empty() {
            lower_first(&name)
        } else {
            titled(&name)
        };
        Ok(format!("{prefix}{name}{suffix}"))
    }
}

/// `titled`: also `_foo` becomes `_Foo`.
fn titled(text: &str) -> String {
    with_first_letter(text, |c| c.to_ascii_uppercase())
}

fn lower_first(text: &str) -> String {
    with_first_letter(text, |c| c.to_ascii_lowercase())
}

fn with_first_letter(text: &str, f: impl Fn(char) -> char) -> String {
    match text.find(|c: char| c.is_ascii_alphabetic()) {
        None => text.to_owned(),
        Some(at) => {
            let letter = f(text.as_bytes()[at] as char);
            format!("{}{letter}{}", &text[..at], &text[at + 1..])
        }
    }
}

fn public(text: &str) -> &str {
    text.strip_prefix('_').unwrap_or(text)
}

/// The generator, when [package] uses riverpod_generator.
pub fn load(package: &Package) -> Result<Option<Box<dyn Generator>>> {
    let name = "riverpod_generator";
    if package.locked_version(name).is_none() {
        return Ok(None);
    }
    let version = package.require_version(name, VERSIONS)?;
    let builder = package.builder_config(name, name)?;
    let mut options = Options::from_yaml(&builder.options)?;
    if version < V2_4_0 {
        (options.prefix, options.family_prefix) = (None, None);
    }
    let behavior = Behavior {
        version,
        build_returns_future_or: !package.is_older("riverpod_analyzer_utils", [0, 4, 3]),
        has_invalid_type: !package.is_older("analyzer", [5, 13, 0]),
        old_for: package.is_older("analyzer", [6, 5, 0]),
        in_order_of_call: package.is_older("analyzer", [10, 2, 0]),
        reads_all_comments: package.is_older("analyzer", [12, 0, 0]),
        all_parameter_docs: !package.is_older("analyzer", [13, 0, 0]),
        writes: Writes::of(package),
    };
    Ok(Some(Box::new(Riverpod {
        builder,
        behavior,
        options,
    })))
}

struct Riverpod {
    builder: BuilderConfig,
    behavior: Behavior,
    options: Options,
}

impl Generator for Riverpod {
    fn builder(&self) -> &BuilderConfig {
        &self.builder
    }

    fn kind(&self) -> Kind {
        Kind::Shared("riverpod")
    }

    fn annotations(&self) -> &'static [&'static str] {
        &["riverpod", "Riverpod("]
    }

    fn generate(&self, input: &Input<'_, '_>) -> Result<Option<String>> {
        if self.behavior.version >= V3_0_0 {
            return input.with_constants(|c| v3::generate(c, input, &self.options, self.behavior));
        }
        let providers =
            input.with_constants(|c| parse::providers(c, input.library, self.behavior))?;
        let mut out = String::new();
        let mut has_families = false;
        // Functions come first: `ResolvedRiverpodLibraryResult.visitChildren`.
        for is_class in [false, true] {
            for provider in providers.iter().filter(|p| p.is_class == is_class) {
                templates::write(
                    &mut out,
                    provider,
                    &self.options,
                    self.behavior.version,
                    &mut has_families,
                );
            }
        }
        if out.is_empty() {
            return Ok(None);
        }
        out.push_str(&templates::ignores(self.behavior.version));
        output::shared_part("RiverpodGenerator", out.trim(), input.release).map(Some)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn names() {
        let options = Options::default();
        assert_eq!(options.provider_name("Foo", false), "fooProvider");
        assert_eq!(options.provider_name("_Foo", true), "_fooProvider");
        assert_eq!(options.provider_name("$1", true), "$1Provider");
        let options = Options {
            prefix: Some("my".to_owned()),
            family_suffix: Some("Family".to_owned()),
            ..Options::default()
        };
        assert_eq!(options.provider_name("foo", false), "myFooProvider");
        assert_eq!(options.provider_name("foo", true), "myFooFamily");
    }
}
