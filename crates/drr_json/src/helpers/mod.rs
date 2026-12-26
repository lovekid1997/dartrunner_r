//! The type helpers, in the order of `Settings.allHelpers`
//! (`lib/src/settings.dart`) and `lib/src/type_helper_ctx.dart`.

mod collections;
mod convert;
mod converter;
mod enum_helper;
mod generic;
mod json;
mod record;
mod scalars;

use anyhow::{Result, bail};
use dartr_element::TypeId;

use crate::Version;
use crate::class::Class;
use crate::fields::Field;
use crate::types::Code;

/// `TypeHelperCtx`: the helpers for one field.
#[derive(Clone, Copy)]
pub struct Helper<'h, 'c, 'a> {
    class: &'h Class<'c, 'a>,
    field: &'h Field,
}

impl<'h, 'c, 'a> Helper<'h, 'c, 'a> {
    pub fn new(class: &'h Class<'c, 'a>, field: &'h Field) -> Self {
        Helper { class, field }
    }

    pub fn serialize(&self, t: TypeId, expression: &str) -> Result<Code> {
        let records = self.class.types.version >= Version::V6_7_0;
        let found = if let Some(code) = self.convert_serialize(expression)? {
            Some(code)
        } else if let Some(code) = self.converter_serialize(t, expression)? {
            Some(code)
        } else if let Some(code) = self.generic_serialize(t, expression) {
            Some(code)
        } else if let Some(code) = self.scalar_serialize(t, expression) {
            Some(code)
        } else if let Some(code) = self.json_serialize(t, expression)? {
            Some(code)
        } else if let Some(code) = self.iterable_serialize(t, expression)? {
            Some(code)
        } else if let Some(code) = self.map_serialize(t, expression)? {
            Some(code)
        } else if let Some(code) = self.enum_serialize(t, expression)? {
            Some(code)
        } else if records && let Some(code) = self.record_serialize(t, expression)? {
            Some(code)
        } else {
            self.value_serialize(t, expression)
        };
        match found {
            Some(code) => Ok(code),
            None => bail!(
                "the type `{}` is not supported",
                self.class.types.display(t)
            ),
        }
    }

    pub fn deserialize(&self, t: TypeId, expression: &str, default: Option<&str>) -> Result<Code> {
        let code = self.decode(t, expression, default.is_some())?;
        Ok(code.with_default(self.class.types.is_nullable(t), default))
    }

    /// `deserializePresentJsonValue`: without a check for `null`.
    pub fn deserialize_present(&self, t: TypeId, expression: &str) -> Result<Code> {
        Ok(self.decode(t, expression, false)?.with_default(false, None))
    }

    /// `validateExplicitJsonNullDeserialize`.
    pub fn check_accepts_null(&self, t: TypeId) -> Result<()> {
        let types = self.class.types;
        let input = if let Some(convert) = self.convert_data(true)? {
            Some(convert.param_type)
        } else if let Some(converter) = self.converter(t)? {
            Some(converter.json_type)
        } else {
            self.json_input_of(t)
        };
        if input.is_some_and(|input| !types.is_nullable(input)) {
            bail!("`explicitJsonNullWhenNonNullField` needs a `fromJson` that accepts null");
        }
        Ok(())
    }

    fn decode(&self, t: TypeId, expression: &str, provided: bool) -> Result<Code> {
        let records = self.class.types.version >= Version::V6_7_0;
        let found = if let Some(code) = self.convert_deserialize(expression)? {
            Some(code)
        } else if let Some(code) = self.converter_deserialize(t, expression)? {
            Some(code)
        } else if let Some(code) = self.generic_deserialize(t, expression) {
            Some(code)
        } else if let Some(code) = self.scalar_deserialize(t, expression) {
            Some(code)
        } else if let Some(code) = self.json_deserialize(t, expression)? {
            Some(code)
        } else if let Some(code) = self.iterable_deserialize(t, expression, provided)? {
            Some(code)
        } else if let Some(code) = self.map_deserialize(t, expression, provided)? {
            Some(code)
        } else if let Some(code) = self.enum_deserialize(t, expression, provided)? {
            Some(code)
        } else if records && let Some(code) = self.record_deserialize(t, expression)? {
            Some(code)
        } else {
            self.class
                .types
                .default_decode(t, expression, provided)?
                .map(Code::Text)
        };
        match found {
            Some(code) => Ok(code),
            None => bail!(
                "the type `{}` is not supported",
                self.class.types.display(t)
            ),
        }
    }
}
