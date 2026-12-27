//! Ported from `lib/src/type_helpers/config_types.dart` and `mergeConfig` of
//! `utils.dart`. The options of `build.yaml` are those of `JsonSerializable`
//! of json_annotation.

use anyhow::{Result, bail};
use serde_yaml_ng::{Mapping, Value};

use crate::Version;
use crate::literal::Rename;

/// `ClassConfig`, without what comes from the class.
#[derive(Clone, Copy, Debug)]
pub struct ClassConfig {
    pub any_map: bool,
    pub checked: bool,
    pub create_factory: bool,
    pub create_to_json: bool,
    pub create_field_map: bool,
    pub create_json_keys: bool,
    pub create_json_schema: bool,
    pub create_per_field_to_json: bool,
    pub date_time_utc: bool,
    pub disallow_unrecognized_keys: bool,
    pub explicit_to_json: bool,
    pub field_rename: Rename,
    pub generic_argument_factories: bool,
    pub ignore_unannotated: bool,
    pub include_if_null: bool,
}

impl Default for ClassConfig {
    fn default() -> ClassConfig {
        ClassConfig {
            any_map: false,
            checked: false,
            create_factory: true,
            create_to_json: true,
            create_field_map: false,
            create_json_keys: false,
            create_json_schema: false,
            create_per_field_to_json: false,
            date_time_utc: false,
            disallow_unrecognized_keys: false,
            explicit_to_json: false,
            field_rename: Rename::None,
            generic_argument_factories: false,
            ignore_unannotated: false,
            include_if_null: true,
        }
    }
}

/// The boolean options that [version] knows: the name in `build.yaml`, the
/// name in the annotation and the field.
type Flag = (
    &'static str,
    &'static str,
    fn(&mut ClassConfig) -> &mut bool,
);

pub fn flags(version: Version) -> Vec<Flag> {
    let mut flags: Vec<Flag> = vec![
        ("any_map", "anyMap", |c| &mut c.any_map),
        ("checked", "checked", |c| &mut c.checked),
        ("create_factory", "createFactory", |c| &mut c.create_factory),
        ("create_to_json", "createToJson", |c| &mut c.create_to_json),
        ("create_field_map", "createFieldMap", |c| {
            &mut c.create_field_map
        }),
        (
            "disallow_unrecognized_keys",
            "disallowUnrecognizedKeys",
            |c| &mut c.disallow_unrecognized_keys,
        ),
        ("explicit_to_json", "explicitToJson", |c| {
            &mut c.explicit_to_json
        }),
        (
            "generic_argument_factories",
            "genericArgumentFactories",
            |c| &mut c.generic_argument_factories,
        ),
        ("ignore_unannotated", "ignoreUnannotated", |c| {
            &mut c.ignore_unannotated
        }),
        ("include_if_null", "includeIfNull", |c| {
            &mut c.include_if_null
        }),
    ];
    if version >= Version::V6_6_0 {
        flags.push(("create_per_field_to_json", "createPerFieldToJson", |c| {
            &mut c.create_per_field_to_json
        }));
    }
    if version >= Version::V6_8_0 {
        flags.push(("create_json_keys", "createJsonKeys", |c| {
            &mut c.create_json_keys
        }));
    }
    if version >= Version::V6_12_0 {
        flags.push(("create_json_schema", "createJsonSchema", |c| {
            &mut c.create_json_schema
        }));
    }
    if version >= Version::V6_13_0 {
        flags.push(("date_time_utc", "dateTimeUtc", |c| &mut c.date_time_utc));
    }
    flags
}

/// The defaults of all classes, and the default constructor name.
#[derive(Clone, Debug, Default)]
pub struct Options {
    pub class: ClassConfig,
    pub constructor: String,
    /// Before analyzer 6.5.0.
    pub old_analyzer: bool,
    /// Since analyzer 14.7.0, `toSource()` writes the `const` of a record.
    pub record_const: bool,
    /// Since analyzer 14.8.0, also the `,` of a record with one field.
    pub record_comma: bool,
}

impl ClassConfig {
    pub fn from_options(options: &Mapping, version: Version) -> Result<Options> {
        let mut out = Options::default();
        let flags = flags(version);
        for (key, value) in options {
            let key = key.as_str().unwrap_or_default();
            let flag = flags.iter().find(|f| f.0 == key);
            match (key, value) {
                (_, Value::Null) if flag.is_some() => {}
                // Of build_runner.
                ("run_only_if_triggered", _) if version >= Version::V6_11_2 => {}
                ("constructor" | "field_rename", Value::Null) => {}
                (_, Value::Bool(b)) if flag.is_some() => {
                    if let Some(flag) = flag {
                        *(flag.2)(&mut out.class) = *b;
                    }
                }
                ("constructor", Value::String(s)) => out.constructor = s.clone(),
                ("field_rename", Value::String(s)) => {
                    let Some(rename) = Rename::ALL.iter().find(|r| r.0 == s) else {
                        bail!("build.yaml: `{s}` is not a value of `field_rename`");
                    };
                    out.class.field_rename = rename.1;
                }
                _ => bail!("build.yaml: unknown option or value of json_serializable: {key}"),
            }
        }
        Ok(out)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn options(yaml: &str, version: Version) -> Result<Options> {
        ClassConfig::from_options(&serde_yaml_ng::from_str(yaml)?, version)
    }

    /// The options that old versions do not have are not in the fixtures.
    #[test]
    fn newer_build_options() {
        let yaml = "{create_per_field_to_json: true, create_json_keys: true}";
        let found = options(yaml, Version::V6_8_0).unwrap().class;
        assert!(found.create_per_field_to_json && found.create_json_keys);
        assert!(options("create_json_keys: true", Version::V6_7_0).is_err());
        assert!(options("create_per_field_to_json: true", Version::V6_5_4).is_err());
        let yaml = "{create_json_schema: true, date_time_utc: true, run_only_if_triggered: true}";
        let found = options(yaml, Version::V6_13_0).unwrap().class;
        assert!(found.create_json_schema && found.date_time_utc);
        assert!(options("create_json_schema: true", Version::V6_11_2).is_err());
        assert!(options("date_time_utc: true", Version::V6_12_0).is_err());
        assert!(options("run_only_if_triggered: true", Version::V6_11_0).is_err());
        assert!(options("no_such_option: true", Version::V6_9_0).is_err());
    }
}
