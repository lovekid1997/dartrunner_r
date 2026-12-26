//! Ported from `lib/src/type_helpers/enum_helper.dart`.

use anyhow::{Result, bail};
use dartr_element::TypeId;

use crate::enums::{entries, enum_of, map_code, map_name, value_for_null};
use crate::fields::NULL_FOR_UNDEFINED;
use crate::helpers::Helper;
use crate::helpers::collections::KEY;
use crate::literal::Literal;
use crate::types::Code;

impl Helper<'_, '_, '_> {
    /// `enumFieldWithNullInEncodeMap`; `None` when [t] is not an enum.
    pub fn enum_with_null(&self, t: TypeId) -> Result<Option<bool>> {
        let types = self.class.types;
        let Some(class) = enum_of(types.ctx, t) else {
            return Ok(None);
        };
        let entries = entries(self.class.constants, self.class.types.version, class)?;
        Ok(Some(
            types.is_nullable(t) || entries.iter().any(|e| e.1 == Literal::Null),
        ))
    }

    pub(super) fn enum_serialize(&self, t: TypeId, expression: &str) -> Result<Option<Code>> {
        let types = self.class.types;
        let Some(class) = enum_of(types.ctx, t) else {
            return Ok(None);
        };
        self.class
            .add_member(map_code(self.class.constants, types.version, class)?);
        let bang = if types.is_nullable(t) || self.enum_with_null(t)? == Some(true) {
            ""
        } else {
            "!"
        };
        let map = map_name(types.ctx, class);
        Ok(Some(Code::Text(format!("{map}[{expression}]{bang}"))))
    }

    pub(super) fn enum_deserialize(
        &self,
        t: TypeId,
        expression: &str,
        default_provided: bool,
    ) -> Result<Option<Code>> {
        let types = self.class.types;
        let Some(class) = enum_of(types.ctx, t) else {
            return Ok(None);
        };
        let member = map_code(self.class.constants, types.version, class)?;
        // Since 6.15.0, the keys of a map have no `unknownValue`, and numbers
        // are parsed from them.
        let is_new = types.is_6_15();
        let is_key = is_new && expression == KEY;
        let unknown = if is_key {
            None
        } else {
            self.class.key(self.field)?.unknown_enum_value
        };
        let mut expression = expression.to_owned();
        if is_key {
            let values = entries(self.class.constants, types.version, class)?;
            if values.iter().any(|v| matches!(v.1, Literal::Int(_))) {
                let key = if self.class.config.any_map {
                    format!("{expression} as String")
                } else {
                    expression.clone()
                };
                let is_int = |v: &Literal| matches!(v, Literal::Int(_) | Literal::Null);
                expression = if values.iter().all(|v| is_int(&v.1)) {
                    format!("int.parse({key})")
                } else {
                    format!("int.tryParse({key}) ?? {key}")
                };
            }
        }
        let null = if is_new {
            value_for_null(self.class.constants, types.version, class)?
        } else {
            None
        };
        let nullable = types.is_nullable(t);
        if !nullable && unknown.as_deref() == Some(NULL_FOR_UNDEFINED) {
            bail!(
                "`{NULL_FOR_UNDEFINED}` cannot be used with `JsonKey.unknownEnumValue` unless \
                 the field is nullable."
            );
        }
        let function = if nullable || default_provided || null.is_some() {
            "$enumDecodeNullable"
        } else {
            "$enumDecode"
        };
        self.class.add_member(member);
        let unknown = unknown
            .map(|v| format!(", unknownValue: {v}"))
            .unwrap_or_default();
        let map = map_name(types.ctx, class);
        let decoded = format!("{function}({map}, {expression}{unknown})");
        let Some(null) = null.filter(|_| !nullable) else {
            return Ok(Some(Code::Text(decoded)));
        };
        let output = format!("{decoded} ?? {null}");
        Ok(Some(if default_provided {
            Code::Default {
                expression,
                output: Box::new(Code::Text(output)),
                checks_key: true,
            }
        } else {
            Code::Text(output)
        }))
    }
}
