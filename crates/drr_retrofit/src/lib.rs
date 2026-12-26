//! Port of retrofit_generator, versions 4.2.0 to 9.1.5.
//!
//! Every annotation and parser of the original is handled. An annotation that
//! a version does not know is ignored, as by the original.

mod body;
mod generator;
mod literal;
mod parse;
mod request;
mod response;
mod types;

use anyhow::{Result, bail};
use dartr_element::{EId, InterfaceElement};
use drr_core::constants::Constants;
use drr_core::element::annotated_classes;
use drr_core::generator::{Generator, Input, Kind};
use drr_core::output;
use drr_core::package::{BuilderConfig, Package};
use serde_yaml_ng::{Mapping, Value};

/// The behaviors of `package:retrofit_generator`, each named after the first
/// release that has it. The modules name the source of the original; what a
/// release changed is marked where it happens.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum Version {
    V4_2_0,
    V5_0_0,
    /// 5.0.0+1
    V5_0_0P1,
    /// 6.0.0+1
    V6_0_0P1,
    /// 6.0.0+2
    V6_0_0P2,
    /// 6.0.0+3
    V6_0_0P3,
    V7_0_1,
    /// 7.0.1+1
    V7_0_1P1,
    V7_0_2,
    V7_0_5,
    V7_0_7,
    V7_0_8,
    V8_0_0,
    V8_0_1,
    V8_0_2,
    V8_0_3,
    V8_0_4,
    V8_0_5,
    V8_0_6,
    V8_1_0,
    V8_1_1,
    V8_1_2,
    V8_2_0,
    V8_2_1,
    V9_0_0,
    V9_1_0,
    V9_1_2,
    V9_1_3,
    V9_1_4,
    V9_1_5,
}

use Version::*;

pub const VERSIONS: &[(&str, Version)] = &[
    ("4.2.0", V4_2_0),
    ("5.0.0", V5_0_0),
    ("5.0.0+1", V5_0_0P1),
    ("6.0.0", V5_0_0P1),
    ("6.0.0+1", V6_0_0P1),
    ("6.0.0+2", V6_0_0P2),
    ("6.0.0+3", V6_0_0P3),
    ("7.0.0", V6_0_0P3),
    ("7.0.1", V7_0_1),
    ("7.0.1+1", V7_0_1P1),
    ("7.0.2", V7_0_2),
    ("7.0.3", V7_0_2),
    ("7.0.5", V7_0_5),
    ("7.0.6", V7_0_5),
    ("7.0.7", V7_0_7),
    ("7.0.8", V7_0_8),
    ("8.0.0", V8_0_0),
    ("8.0.1", V8_0_1),
    ("8.0.2", V8_0_2),
    ("8.0.3", V8_0_3),
    ("8.0.4", V8_0_4),
    ("8.0.5", V8_0_5),
    ("8.0.6", V8_0_6),
    ("8.1.0", V8_1_0),
    ("8.1.1", V8_1_1),
    ("8.1.2", V8_1_2),
    ("8.2.0", V8_2_0),
    ("8.2.1", V8_2_1),
    ("9.0.0", V9_0_0),
    ("9.1.0", V9_1_0),
    ("9.1.1", V9_1_0),
    ("9.1.2", V9_1_2),
    ("9.1.3", V9_1_3),
    ("9.1.4", V9_1_4),
    ("9.1.5", V9_1_5),
];

impl Version {
    /// The name of the builder in `build.yaml`.
    pub fn builder(self) -> &'static str {
        if self < V7_0_1 {
            "retrofit"
        } else {
            "retrofit_generator"
        }
    }
}

/// The options of the builder in `build.yaml`.
#[derive(Clone, Debug)]
pub struct Config {
    pub version: Version,
    pub empty_request_body: bool,
    /// The name of every generated class, instead of `_` and the class name.
    pub class_name: Option<String>,
    pub use_result: bool,
}

impl Config {
    pub fn from_yaml(options: &Mapping, version: Version) -> Result<Config> {
        let mut config = Config {
            version,
            // Before 5.0.0+1 a request always has a body.
            empty_request_body: version < V5_0_0P1,
            class_name: None,
            use_result: false,
        };
        // The original compares the text: `'true'` in quotes also counts.
        let flag = |value: &Value| match value {
            Value::Bool(b) => *b,
            Value::String(s) => s == "true",
            _ => false,
        };
        for (key, value) in options {
            match key.as_str() {
                Some("empty_request_body") if version >= V6_0_0P2 => {
                    config.empty_request_body = flag(value);
                }
                Some("class-name") => {
                    if version >= V8_0_1 {
                        config.class_name = match value {
                            Value::Null => None,
                            Value::String(name) => Some(name.clone()),
                            Value::Bool(value) => Some(value.to_string()),
                            Value::Number(value) => Some(value.to_string()),
                            _ => {
                                bail!("build.yaml: class-name of retrofit_generator is not a name")
                            }
                        };
                    }
                }
                Some("use_result") if version >= V8_0_6 => {
                    config.use_result = flag(value);
                }
                // The original ignores all others, and reads `auto_cast_response`
                // but does not use it.
                _ => {}
            }
        }
        Ok(config)
    }
}

/// The generator, when [package] uses retrofit_generator.
pub fn load(package: &Package) -> Result<Option<Box<dyn Generator>>> {
    let name = "retrofit_generator";
    if package.locked_version(name).is_none() {
        return Ok(None);
    }
    let version = package.require_version(name, VERSIONS)?;
    let builder = package.builder_config(name, version.builder())?;
    let config = Config::from_yaml(&builder.options, version)?;
    Ok(Some(Box::new(Retrofit {
        builder,
        config,
        old_analyzer: package.is_older("analyzer", [5, 0, 0]),
        old_source_gen: package.is_older("source_gen", [1, 3, 0]),
    })))
}

struct Retrofit {
    builder: BuilderConfig,
    config: Config,
    /// Before analyzer 5.0.0, enums and mixins are classes.
    old_analyzer: bool,
    old_source_gen: bool,
}

impl Generator for Retrofit {
    fn builder(&self) -> &BuilderConfig {
        &self.builder
    }

    fn kind(&self) -> Kind {
        Kind::Shared("retrofit")
    }

    fn annotations(&self) -> &'static [&'static str] {
        &["RestApi("]
    }

    fn generate(&self, input: &Input<'_, '_>) -> Result<Option<String>> {
        let library = input.library.element;
        let classes = annotated_classes(input.ctx, library, "retrofit", "http.dart", "RestApi")?;
        if classes.is_empty() {
            return Ok(None);
        }
        input
            .with_constants(|constants| self.classes(constants, &classes, input.release))
            .map(Some)
    }
}

impl Retrofit {
    fn classes(
        &self,
        constants: &Constants<'_>,
        classes: &[EId<InterfaceElement>],
        release: output::Release,
    ) -> Result<String> {
        let ctx = &constants.ctx();
        let types = types::Types {
            ctx,
            constants,
            version: self.config.version,
            old_analyzer: self.old_analyzer,
            old_source_gen: self.old_source_gen,
        };
        let mut outputs: Vec<String> = Vec::new();
        // The original keeps this for all classes after the first `@DioOptions`,
        // also of later libraries, in an order that changes between builds.
        let mut has_custom_options = false;
        for &class in classes {
            let api = parse::RestApi::read(types, class)?;
            has_custom_options |= api.has_custom_options(ctx);
            let code = generator::class(types, &api, &self.config, has_custom_options)?;
            let output = output::format(&code, release)?.trim().to_owned();
            if !outputs.contains(&output) {
                outputs.push(output);
            }
        }
        output::shared_part("RetrofitGenerator", &outputs.join("\n\n"), release)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// The key in `build.yaml` changed with the name of the builder.
    #[test]
    fn builder_is_renamed_in_7_0_1() {
        let builder = |name| VERSIONS.iter().find(|v| v.0 == name).unwrap().1.builder();
        assert_eq!(builder("7.0.0"), "retrofit");
        assert_eq!(builder("7.0.1"), "retrofit_generator");
    }
}
