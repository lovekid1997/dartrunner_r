//! Ported from `lib/src/type_helpers/enum_helper.dart`.

use anyhow::{Result, bail};
use dartr_element::TypeId;

use crate::enums::{entries, enum_of, map_code, map_name};
use crate::fields::NULL_FOR_UNDEFINED;
use crate::helpers::Helper;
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
        let unknown = self.class.key(self.field)?.unknown_enum_value;
        let nullable = types.is_nullable(t);
        if !nullable && unknown.as_deref() == Some(NULL_FOR_UNDEFINED) {
            bail!(
                "`{NULL_FOR_UNDEFINED}` cannot be used with `JsonKey.unknownEnumValue` unless \
                 the field is nullable."
            );
        }
        let function = if nullable || default_provided {
            "$enumDecodeNullable"
        } else {
            "$enumDecode"
        };
        self.class.add_member(member);
        let unknown = unknown
            .map(|v| format!(", unknownValue: {v}"))
            .unwrap_or_default();
        let map = map_name(types.ctx, class);
        Ok(Some(Code::Text(format!(
            "{function}({map}, {expression}{unknown})"
        ))))
    }
}
