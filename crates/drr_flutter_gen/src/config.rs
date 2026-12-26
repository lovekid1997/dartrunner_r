//! The options. Ported from `lib/settings/config.dart`,
//! `lib/settings/config_default.dart` and `lib/settings/pubspec.dart`.

use anyhow::{Context, Result, bail};
use drr_core::package::{Package, read_yaml};
use serde_yaml_ng::{Mapping, Value};

use crate::version::{self, Range, Version};

const DEFAULTS: &str = "
name: UNKNOWN
flutter_gen:
  output: lib/gen/
  parse_metadata: false
  integrations: {image: true, flutter_svg: false, rive: false, lottie: false}
  images: {parse_animation: false}
  assets:
    enabled: true
    outputs:
      package_parameter_enabled: false
      style: dot-delimiter
      class_name: Assets
    exclude: []
  fonts:
    enabled: true
    outputs: {class_name: FontFamily}
  colors:
    enabled: true
    inputs: []
    outputs: {class_name: ColorName}
flutter: {assets: [], fonts: []}
";

/// The files of the options, merged, and what else has an effect.
pub struct Config {
    all: Value,
    pub page_width: usize,
    /// Whether the package can run with a Dart SDK before 3.7.
    pub is_short_style: bool,
    /// Whether the package uses rive 0.14 or later.
    pub is_new_rive: bool,
}

/// `mergeMap`: without the entries that are null.
fn merge(from: &Mapping, to: &mut Mapping) {
    for (key, value) in from {
        match value {
            Value::Null => {}
            Value::Mapping(from) => {
                if !to.get(key).is_some_and(Value::is_mapping) {
                    to.insert(key.clone(), Mapping::new().into());
                }
                if let Some(Value::Mapping(to)) = to.get_mut(key) {
                    merge(from, to);
                }
            }
            value => {
                to.insert(key.clone(), value.clone());
            }
        }
    }
}

impl Config {
    /// [runner]: the version of flutter_gen_runner. Before 5.14, it reads all
    /// files itself.
    pub fn load(package: &Package, runner: Version) -> Result<Config> {
        let uses_builder = runner.0 >= [5, 14, 0];
        let pubspec = read_yaml(&package.root.join("pubspec.yaml"))?.1;
        let mut all: Mapping = serde_yaml_ng::from_str(DEFAULTS)?;
        merge(
            pubspec.as_mapping().context("empty pubspec.yaml")?,
            &mut all,
        );

        let read = |file: &str| -> Result<Value> {
            let path = package.root.join(file);
            if !path.exists() {
                return Ok(Value::Null);
            }
            Ok(read_yaml(&path)?.1)
        };
        let options = if uses_builder {
            let name = "flutter_gen_runner";
            package.builder_config(name, name)?.options
        } else {
            let build = read("build.yaml")?;
            let builders = &build["targets"]["$default"]["builders"];
            let own = match &builders["flutter_gen_runner"] {
                Value::Null => &builders["flutter_gen"],
                own => own,
            };
            own["options"].as_mapping().cloned().unwrap_or_default()
        };
        let options = [("flutter_gen".into(), options.into())];
        merge(&options.into_iter().collect(), &mut all);
        let all = Value::Mapping(all);

        let lock = if uses_builder && !package.sources().has_pubspec("pubspec.lock") {
            Value::Null
        } else {
            read("pubspec.lock")?
        };
        let sdk = pubspec["environment"]["sdk"].as_str();
        let sdk = sdk.or(lock["sdks"]["dart"].as_str());
        let sdk = sdk.context("pubspec.yaml has no version of the Dart SDK")?;
        let sdk = version::range(sdk).with_context(|| format!("invalid version `{sdk}`"))?;

        let first_new_rive = ([0, 14, 0], false);
        let is_new_rive = match lock["packages"]["rive"]["version"].as_str() {
            Some(locked) => version::parse(locked).context("version of rive")? >= first_new_rive,
            None => {
                let rive = &all["dependencies"]["rive"];
                let rive = rive.as_str().or(rive["version"].as_str());
                match rive.and_then(version::range) {
                    Some(Range {
                        max: Some(max),
                        includes_max,
                        ..
                    }) => max > first_new_rive || max == first_new_rive && includes_max,
                    Some(_) => false,
                    None => true,
                }
            }
        };

        let width = match &all["flutter_gen"]["line_length"] {
            // Not one of the files that builders can read by default.
            Value::Null if uses_builder && !package.sources().has("analysis_options.yaml") => None,
            Value::Null => {
                let analysis = read("analysis_options.yaml")?;
                analysis["formatter"]["page_width"].as_u64()
            }
            width => Some(width.as_u64().context("`line_length` must be a number")?),
        };
        Ok(Config {
            all,
            page_width: width.unwrap_or(80) as usize,
            is_short_style: sdk.min.is_none_or(|min| min < ([3, 7, 0], false)),
            is_new_rive,
        })
    }

    /// The value at [path], such as `assets.enabled`, below `flutter_gen`.
    fn get(&self, path: &str) -> &Value {
        path.split('.')
            .fold(&self.all["flutter_gen"], |value, key| &value[key])
    }

    /// A value that is false by default.
    pub fn flag(&self, path: &str) -> Result<bool> {
        match self.get(path) {
            Value::Null => Ok(false),
            Value::Bool(value) => Ok(*value),
            _ => bail!("flutter_gen: `{path}` must be true or false"),
        }
    }

    pub fn text(&self, path: &str) -> Result<&str> {
        let text = self.get(path).as_str();
        text.with_context(|| format!("flutter_gen: `{path}` must be a text"))
    }

    pub fn texts(&self, path: &str) -> Result<Vec<&str>> {
        let list = self.get(path).as_sequence();
        list.and_then(|l| l.iter().map(Value::as_str).collect())
            .with_context(|| format!("flutter_gen: `{path}` must be a list of texts"))
    }

    pub fn has(&self, path: &str) -> bool {
        !self.get(path).is_null()
    }

    pub fn package(&self) -> Result<&str> {
        self.all["name"].as_str().context("pubspec.yaml: `name`")
    }

    fn flutter(&self, key: &str) -> Result<&[Value]> {
        let list = self.all["flutter"][key].as_sequence();
        let list =
            list.with_context(|| format!("pubspec.yaml: `flutter: {key}` must be a list"))?;
        Ok(list)
    }

    /// The entries of `flutter: assets`.
    pub fn assets(&self) -> Result<&[Value]> {
        self.flutter("assets")
    }

    /// Also those of the deferred components.
    pub fn all_assets(&self) -> Result<Vec<&Value>> {
        let mut out: Vec<&Value> = self.assets()?.iter().collect();
        let components = &self.all["flutter"]["deferred-components"];
        for component in components.as_sequence().into_iter().flatten() {
            out.extend(component["assets"].as_sequence().into_iter().flatten());
        }
        Ok(out)
    }

    pub fn font_families(&self) -> Result<Vec<&str>> {
        let families = self.flutter("fonts")?.iter().map(|f| f["family"].as_str());
        let families: Option<Vec<&str>> = families.collect();
        families.context("pubspec.yaml: a font has no `family`")
    }
}
