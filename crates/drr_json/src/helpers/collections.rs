//! `IterableHelper` (`iterable_helper.dart`) and `MapHelper`
//! (`map_helper.dart`).

use anyhow::{Context, Result, bail};
use dartr_element::TypeId;

use crate::helpers::Helper;
use crate::helpers::scalars::STRING_TYPES;
use crate::types::{CLOSURE_ARG, Code};

/// The argument for keys.
const KEY: &str = "k";

impl Helper<'_, '_, '_> {
    pub(super) fn iterable_serialize(&self, t: TypeId, expression: &str) -> Result<Option<Code>> {
        let types = self.class.types;
        let Some(arguments) = types.args_of(t, "Iterable") else {
            return Ok(None);
        };
        let item = *arguments.first().context("no element type")?;
        let mut is_list = types.args_of(t, "List").is_some();
        let element = self.serialize(item, CLOSURE_ARG)?;
        let mut question = if types.is_nullable(t) { "?" } else { "" };
        let mut out = expression.to_owned();
        if !element.is(CLOSURE_ARG) {
            out = format!("{out}{question}.map({})", element.closure());
            is_list = false;
            question = "";
        }
        if !is_list {
            out = format!("{out}{question}.toList()");
        }
        Ok(Some(Code::Text(out)))
    }

    pub(super) fn iterable_deserialize(
        &self,
        t: TypeId,
        expression: &str,
        default_provided: bool,
    ) -> Result<Option<Code>> {
        let types = self.class.types;
        let is_list = types.is_core(t, "List");
        let is_set = types.is_core(t, "Set");
        if !(types.is_core(t, "Iterable") || is_list || is_set) {
            return Ok(None);
        }
        let item = *types.args(t).first().context("no element type")?;
        let element = self.deserialize(item, CLOSURE_ARG, None)?;
        let mut out = format!("{expression} as List<dynamic>");
        let mut question = if default_provided || types.is_nullable(t) {
            out.push('?');
            "?"
        } else {
            ""
        };
        if element.is(CLOSURE_ARG) && !is_set {
            return Ok(Some(Code::Text(out)));
        }
        out = format!("({out})");
        if !element.is(CLOSURE_ARG) {
            out = format!("{out}{question}.map({})", element.closure());
            question = "";
        }
        if is_list {
            out = format!("{out}{question}.toList()");
        } else if is_set {
            out = format!("{out}{question}.toSet()");
        }
        Ok(Some(Code::Text(out)))
    }

    /// The type as a map key that is a `String`: `parse` and `toString`.
    fn string_key(&self, t: TypeId) -> Option<(&'static str, &'static str)> {
        let types = self.class.types;
        if types.is_core(t, "int") {
            return Some(("int.parse", "toString()"));
        }
        let found = STRING_TYPES.iter().find(|s| types.is_core(t, s.0))?;
        Some((found.1, found.2))
    }

    /// `_checkSafeKeyType`.
    fn check_key(&self, key: TypeId) -> Result<()> {
        let types = self.class.types;
        let safe = types.is_dynamic(key)
            || !types.is_nullable(key)
                && (types.is_object(key)
                    || types.is_core(key, "String")
                    || types.is_enum(key)
                    || self.string_key(key).is_some());
        if !safe {
            bail!(
                "the type `{}` is not supported. Map keys must be one of: Object, dynamic, enum, \
                 String, BigInt, DateTime, int, Uri.",
                types.display(key)
            );
        }
        Ok(())
    }

    fn map_arguments(&self, arguments: &[TypeId]) -> Result<(TypeId, TypeId)> {
        match *arguments {
            [key, value] => Ok((key, value)),
            _ => bail!("a map without two type arguments"),
        }
    }

    pub(super) fn map_serialize(&self, t: TypeId, expression: &str) -> Result<Option<Code>> {
        let types = self.class.types;
        let Some(arguments) = types.args_of(t, "Map") else {
            return Ok(None);
        };
        let (key, value) = self.map_arguments(&arguments)?;
        self.check_key(key)?;
        let value = self.serialize(value, CLOSURE_ARG)?;
        let key = match self.string_key(key) {
            // The key type is not nullable.
            Some((_, to_string)) => Code::Text(format!("{KEY}.{to_string}")),
            None => self.serialize(key, KEY)?,
        };
        if value.is(CLOSURE_ARG) && key.is(KEY) {
            return Ok(Some(Code::Text(expression.to_owned())));
        }
        let question = if types.is_nullable(t) { "?" } else { "" };
        Ok(Some(Code::Text(format!(
            "{expression}{question}.map(({KEY}, {CLOSURE_ARG}) => MapEntry({key}, {value}))"
        ))))
    }

    pub(super) fn map_deserialize(
        &self,
        t: TypeId,
        expression: &str,
        default_provided: bool,
    ) -> Result<Option<Code>> {
        let types = self.class.types;
        if !types.is_core(t, "Map") {
            return Ok(None);
        }
        let (key, value) = self.map_arguments(&types.args(t))?;
        self.check_key(key)?;
        let any_value = types.is_like_dynamic(value);
        let any_map = self.class.config.any_map;
        let nullable = default_provided || types.is_nullable(t);
        let question = if nullable { "?" } else { "" };
        if !(types.is_enum(key) || self.string_key(key).is_some()) {
            if any_value {
                if !any_map {
                    return Ok(Some(Code::Text(format!(
                        "{expression} as Map<String, dynamic>{question}"
                    ))));
                }
                if types.is_like_dynamic(key) {
                    return Ok(Some(Code::Text(format!("{expression} as Map{question}"))));
                }
            }
            let simple = !types.is_core(value, "double") && types.is_simple(value);
            if !nullable && (any_value || simple) {
                return Ok(Some(Code::Text(format!(
                    "Map<String, {}>.from({expression} as Map)",
                    types.display(value)
                ))));
            }
        }
        let item = self.deserialize(value, CLOSURE_ARG, None)?;
        let cast = if any_map {
            "as Map"
        } else {
            "as Map<String, dynamic>"
        };
        let any_key = types.is_object(key) || types.is_dynamic(key);
        let mut usage = if types.is_enum(key) {
            self.deserialize(key, KEY, None)?.to_string()
        } else if any_map && !any_key {
            format!("{KEY} as String")
        } else if any_map && types.is_object(key) && !types.is_nullable(key) {
            format!("{KEY} as Object")
        } else {
            KEY.to_owned()
        };
        if let Some((parse, _)) = self.string_key(key) {
            usage = format!("{parse}({usage})");
        }
        Ok(Some(Code::Text(format!(
            "({expression} {cast}{question}){question}.map( ({KEY}, {CLOSURE_ARG}) => \
             MapEntry({usage}, {item}),)"
        ))))
    }
}
