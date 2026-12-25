//! Ported from `lib/src/type_helpers/generic_factory_helper.dart`.

use dartr_element::TypeId;

use crate::helpers::Helper;
use crate::types::Code;

const FROM_JSON: &str = "\
T? _$nullableGenericFromJson<T>(
  Object? input,
  T Function(Object? json) fromJson,
) =>
    input == null ? null : fromJson(input);
";

const TO_JSON: &str = "\
Object? _$nullableGenericToJson<T>(
  T? input,
  Object? Function(T value) toJson,
) =>
    input == null ? null : toJson(input);
";

impl Helper<'_, '_, '_> {
    pub(super) fn generic_serialize(&self, t: TypeId, expression: &str) -> Option<Code> {
        self.generic(t, expression, "toJson", "_$nullableGenericToJson", TO_JSON)
    }

    pub(super) fn generic_deserialize(&self, t: TypeId, expression: &str) -> Option<Code> {
        self.generic(
            t,
            expression,
            "fromJson",
            "_$nullableGenericFromJson",
            FROM_JSON,
        )
    }

    fn generic(
        &self,
        t: TypeId,
        expression: &str,
        prefix: &str,
        helper: &str,
        member: &str,
    ) -> Option<Code> {
        let types = self.class.types;
        if !self.class.config.generic_argument_factories || types.type_parameter(t).is_none() {
            return None;
        }
        let function = format!("{prefix}{}", types.plain(t));
        if types.is_nullable(t) {
            self.class.add_member(member.trim().to_owned());
            return Some(Code::Text(format!("{helper}({expression}, {function})")));
        }
        Some(Code::lambda(expression, &function))
    }
}
