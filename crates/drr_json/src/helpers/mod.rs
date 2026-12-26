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
use crate::types::{Code, if_null, wrap_default};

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
        let types = self.class.types;
        let mut code = self.decode(t, expression, default.is_some())?;
        let nullable = types.is_nullable(t);
        // Since 6.15.0, `null` around `fromJson` of `@JsonKey`.
        if types.is_6_15()
            && let Some(convert) = self.convert_data(true)?
        {
            if let Some(default) = default
                && !nullable
                && types.is_nullable(convert.return_type)
            {
                let value = format!("{code} ?? {}", wrap_default(default));
                return Ok(Code::Text(if_null(expression, default, &value)));
            }
            if default.is_none() && nullable && !types.is_nullable(convert.param_type) {
                code = Code::default_of(expression, code);
            }
        }
        Ok(code.with_default(nullable, default, types.is_6_15()))
    }

    /// `deserializePresentJsonValue`: without a check for `null`.
    pub fn deserialize_present(&self, t: TypeId, expression: &str) -> Result<Code> {
        let types = self.class.types;
        if !types.is_6_15() {
            let code = self.decode(t, expression, false)?;
            return Ok(code.with_default(false, None, false));
        }
        let is_factory =
            self.class.config.generic_argument_factories && types.type_parameter(t).is_some();
        let effective = if is_factory { types.non_null(t) } else { t };
        let code = self.decode(effective, expression, false)?;
        let nullable = types.is_nullable(t) && !self.passes_null(t)?;
        Ok(code.with_default(nullable, None, true))
    }

    /// `passesExplicitNullToFromJson`.
    fn passes_null(&self, t: TypeId) -> Result<bool> {
        let types = self.class.types;
        Ok(self.convert_data(true)?.is_some()
            || self.converter(t)?.is_some()
            || self.class.config.generic_argument_factories && types.type_parameter(t).is_some()
            || self.json_input_of(t).is_some())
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
        } else if records && let Some(code) = self.record_deserialize(t, expression, provided)? {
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
