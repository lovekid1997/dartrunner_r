//! `BigIntHelper`, `DateTimeHelper`, `DurationHelper`, `UriHelper`
//! (`to_from_string.dart`) and `ValueHelper`.

use dartr_element::TypeId;

use crate::Version;
use crate::helpers::Helper;
use crate::types::Code;

/// `ToFromStringHelper`: the type, `parse` and `toString`.
pub const STRING_TYPES: &[(&str, &str, &str)] = &[
    ("BigInt", "BigInt.parse", "toString()"),
    ("DateTime", "DateTime.parse", "toIso8601String()"),
    ("Uri", "Uri.parse", "toString()"),
];

impl Helper<'_, '_, '_> {
    fn question(&self, t: TypeId) -> &'static str {
        if self.class.types.is_nullable(t) {
            "?"
        } else {
            ""
        }
    }

    pub(super) fn scalar_serialize(&self, t: TypeId, expression: &str) -> Option<Code> {
        let question = self.question(t);
        let types = self.class.types;
        if types.is_core(t, "Duration") {
            return Some(Code::Text(format!("{expression}{question}.inMicroseconds")));
        }
        let (name, _, to_string) = STRING_TYPES.iter().find(|s| types.is_core(t, s.0))?;
        let utc = if *name == "DateTime" && self.class.config.date_time_utc {
            "toUtc()."
        } else {
            ""
        };
        Some(Code::Text(format!(
            "{expression}{question}.{utc}{to_string}"
        )))
    }

    pub(super) fn scalar_deserialize(&self, t: TypeId, expression: &str) -> Option<Code> {
        let types = self.class.types;
        let output = if types.is_core(t, "Duration") {
            let microseconds = if types.version >= Version::V6_8_0 {
                format!("({expression} as num).toInt()")
            } else {
                format!("{expression} as int")
            };
            format!("Duration(microseconds: {microseconds})")
        } else {
            let (_, parse, _) = STRING_TYPES.iter().find(|s| types.is_core(t, s.0))?;
            format!("{parse}({expression} as String)")
        };
        Some(Code::Default {
            expression: expression.to_owned(),
            output: Box::new(Code::Text(output)),
        })
    }

    pub(super) fn value_serialize(&self, t: TypeId, expression: &str) -> Option<Code> {
        let types = self.class.types;
        (types.is_object(t) || types.is_dynamic(t) || types.is_simple(t))
            .then(|| Code::Text(expression.to_owned()))
    }
}
