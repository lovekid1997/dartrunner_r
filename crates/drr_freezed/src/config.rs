//! The options of `@Freezed(...)` and `build.yaml`. Ported from
//! `_parseConfig` of `lib/src/freezed_generator.dart` (freezed 2.5.2) and
//! `Freezed.fromJson` of freezed_annotation 2.4.

use anyhow::{Context, Result, bail};
use drr_core::constants::Value;
use drr_core::source::Writes;
use serde_yaml_ng::{Mapping, Value as Yaml};

use crate::Version;

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub enum UnionCase {
    #[default]
    None,
    Kebab,
    Pascal,
    Snake,
    ScreamingSnake,
}

/// Three switches: `map`, `mapOrNull`, `maybeMap` (or their `when` names).
#[derive(Clone, Copy, Debug, Default)]
pub struct Switches {
    pub base: Option<bool>,
    pub or_null: Option<bool>,
    pub maybe: Option<bool>,
}

#[derive(Clone, Debug)]
pub struct Config {
    pub version: Version,
    /// The locked analyzer has no `InvalidType`: it says `dynamic`.
    pub invalid_is_dynamic: bool,
    /// The locked analyzer has extension types.
    pub knows_extension_types: bool,
    pub writes: Writes,
    pub union_key: String,
    pub union_value_case: Option<UnionCase>,
    pub fallback_union: Option<String>,
    pub copy_with: Option<bool>,
    pub equal: Option<bool>,
    pub to_string_override: Option<bool>,
    pub from_json: Option<bool>,
    pub to_json: Option<bool>,
    pub map: Switches,
    pub when: Switches,
    pub make_collections_unmodifiable: bool,
    /// These two are only read from the annotation.
    pub add_implicit_final: bool,
    pub generic_argument_factories: bool,
    /// Whether to format the output.
    pub format: bool,
}

impl Config {
    fn new(version: Version) -> Self {
        Config {
            version,
            invalid_is_dynamic: false,
            knows_extension_types: true,
            writes: Writes::default(),
            union_key: "runtimeType".to_owned(),
            union_value_case: None,
            fallback_union: None,
            copy_with: None,
            equal: None,
            to_string_override: None,
            from_json: None,
            to_json: None,
            map: Switches::default(),
            when: Switches::default(),
            make_collections_unmodifiable: true,
            add_implicit_final: true,
            generic_argument_factories: false,
            format: version < Version::V3_0_0,
        }
    }

    /// `Freezed.fromJson(options.config)`.
    pub fn from_yaml(options: &Mapping, version: Version) -> Result<Config> {
        let mut c = Config::new(version);
        for (key, value) in options {
            let key = key.as_str().unwrap_or_default();
            let flag = || {
                value
                    .as_bool()
                    .with_context(|| format!("freezed option `{key}` must be true or false"))
            };
            let text = || {
                value
                    .as_str()
                    .with_context(|| format!("freezed option `{key}` must be a string"))
            };
            if value.is_null() {
                continue;
            }
            match key {
                "union_key" => c.union_key = text()?.to_owned(),
                "union_value_case" => {
                    c.union_value_case = Some(match text()? {
                        "none" => UnionCase::None,
                        "kebab" => UnionCase::Kebab,
                        "pascal" => UnionCase::Pascal,
                        "snake" => UnionCase::Snake,
                        "screaming_snake" => UnionCase::ScreamingSnake,
                        other => bail!("unknown freezed `union_value_case`: {other}"),
                    });
                }
                "fallback_union" => c.fallback_union = Some(text()?.to_owned()),
                "copy_with" => c.copy_with = Some(flag()?),
                "equal" => c.equal = Some(flag()?),
                "to_string_override" => c.to_string_override = Some(flag()?),
                "from_json" => c.from_json = Some(flag()?),
                "to_json" => c.to_json = Some(flag()?),
                "map" => c.map = Switches::from_yaml(value, ["map", "map_or_null", "maybe_map"])?,
                "when" => {
                    c.when = Switches::from_yaml(value, ["when", "when_or_null", "maybe_when"])?;
                }
                "make_collections_unmodifiable" => c.make_collections_unmodifiable = flag()?,
                // Releases before 2.5.0 do not know this option.
                "format" => c.format = flag()? || version < Version::V2_5_0,
                // freezed reads `add_implicit_final` and
                // `generic_argument_factories` but never uses them, and it
                // ignores what it does not know.
                _ => {}
            }
        }
        Ok(c)
    }

    /// `_parseConfig`: the options of the value of an annotation, with `self`
    /// as the build.yaml defaults.
    pub fn with_annotation(&self, value: &Value) -> Result<Config> {
        let flag = |name: &str| field(value, name).and_then(Value::to_bool_value);
        let required = |name: &str| {
            flag(name).with_context(|| format!("`{name}` is not a field of the annotation"))
        };
        let mut c = self.clone();
        c.copy_with = flag("copyWith").or(c.copy_with);
        c.make_collections_unmodifiable =
            flag("makeCollectionsUnmodifiable").unwrap_or(c.make_collections_unmodifiable);
        c.equal = flag("equal").or(c.equal);
        c.to_string_override = flag("toStringOverride").or(c.to_string_override);
        c.from_json = flag("fromJson").or(c.from_json);
        c.to_json = flag("toJson").or(c.to_json);
        c.add_implicit_final = required("addImplicitFinal")?;
        c.generic_argument_factories = required("genericArgumentFactories")?;
        if let Some(name) = field(value, "fallbackUnion").and_then(Value::to_string_value) {
            c.fallback_union = Some(name.to_owned());
        }
        if let Some(key) = field(value, "unionKey").and_then(Value::to_string_value) {
            c.union_key = key.to_owned();
        }
        c.union_key = c.union_key.replace('\'', "\\'").replace('$', "\\$");
        if let Some(case) = field(value, "unionValueCase") {
            c.union_value_case = Some(
                match case.get_field("index").and_then(Value::to_int_value) {
                    Some(0) => UnionCase::None,
                    Some(1) => UnionCase::Kebab,
                    Some(2) => UnionCase::Pascal,
                    Some(3) => UnionCase::Snake,
                    Some(4) => UnionCase::ScreamingSnake,
                    _ => bail!("unknown `unionValueCase`"),
                },
            );
        }
        if let Some(map) = field(value, "map") {
            c.map.apply(map, ["map", "mapOrNull", "maybeMap"]);
        }
        if let Some(when) = field(value, "when") {
            c.when.apply(when, ["when", "whenOrNull", "maybeWhen"]);
        }
        Ok(c)
    }
}

/// `DartObject.decodeField`: the field [name], unless it is null.
fn field<'v>(value: &'v Value, name: &str) -> Option<&'v Value> {
    value.get_field(name).filter(|f| !f.is_null())
}

impl Switches {
    fn all(value: bool) -> Switches {
        Switches {
            base: Some(value),
            or_null: Some(value),
            maybe: Some(value),
        }
    }

    fn from_yaml(value: &Yaml, names: [&str; 3]) -> Result<Switches> {
        // `_FreezedMapOptionsConverter`: a single bool sets all of them.
        if let Some(all) = value.as_bool() {
            return Ok(Switches::all(all));
        }
        let map = value
            .as_mapping()
            .context("freezed option must be a bool or a map")?;
        // Other keys are ignored.
        let get = |name: &str| match map.get(name) {
            None | Some(Yaml::Null) => Ok(None),
            Some(value) => value
                .as_bool()
                .map(Some)
                .with_context(|| format!("freezed option `{name}` must be true or false")),
        };
        Ok(Switches {
            base: get(names[0])?,
            or_null: get(names[1])?,
            maybe: get(names[2])?,
        })
    }

    fn apply(&mut self, value: &Value, names: [&str; 3]) {
        let get = |name: &str| field(value, name).and_then(Value::to_bool_value);
        self.base = get(names[0]).or(self.base);
        self.or_null = get(names[1]).or(self.or_null);
        self.maybe = get(names[2]).or(self.maybe);
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn format_option_is_new_in_2_5_0() {
        let options: Mapping = serde_yaml_ng::from_str("format: false").unwrap();
        let format = |version| Config::from_yaml(&options, version).unwrap().format;
        assert!(format(Version::V2_4_8));
        assert!(!format(Version::V2_5_0));
    }

    #[test]
    fn unknown_options_are_ignored() {
        let text = "{unionKey: x, map: {maybeMap: false, map_or_null: false}}";
        let options: Mapping = serde_yaml_ng::from_str(text).unwrap();
        let config = Config::from_yaml(&options, Version::V2_5_2).unwrap();
        assert_eq!(config.union_key, "runtimeType");
        assert_eq!((config.map.or_null, config.map.maybe), (Some(false), None));
    }
}
