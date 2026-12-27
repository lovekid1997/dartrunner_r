//! `toJson` and the field helpers. Ported from
//! `lib/src/encoder_helper.dart`.

use anyhow::{Context, Result};
use dartr_element::TypeId;
use dartr_typesystem::TypeSystem;

use crate::Version;
use crate::class::Class;
use crate::fields::{Field, Key};
use crate::helpers::Helper;
use crate::literal::{escape, non_private};

type Fields = [(Field, Key)];

const INSTANCE: &str = "instance";

impl Class<'_, '_> {
    fn serialize_field(&self, field: &Field, access: &str) -> Result<String> {
        self.serialize_field_as(field, field.ty, access)
    }

    fn serialize_field_as(&self, field: &Field, ty: TypeId, access: &str) -> Result<String> {
        let code = Helper::new(self, field)
            .serialize(ty, access)
            .with_context(|| format!("Could not generate `toJson` code for `{}`.", field.name))?;
        Ok(code.to_string())
    }

    /// `_canWriteJsonWithoutNullCheck`.
    fn always_writes(&self, field: &Field, key: &Key) -> Result<bool> {
        if key.include_if_null {
            return Ok(true);
        }
        let helper = Helper::new(self, field);
        // Since 6.15.0, also a type that may be nullable, as `T` may.
        let may_be_null = |t| {
            if self.types.is_6_15() {
                TypeSystem::new(*self.types.ctx).is_potentially_nullable(t)
            } else {
                self.types.is_nullable(t)
            }
        };
        if let Some(convert) = helper.convert_data(false)? {
            return Ok(!may_be_null(convert.return_type));
        }
        let nullable = self.types.is_nullable(field.ty);
        if let Some(converter) = helper.converter(field.ty)? {
            let writes_null = self.types.is_nullable(converter.json_type);
            return Ok(if self.types.is_6_15() {
                !(writes_null || !self.types.is_nullable(converter.field_type) && nullable)
            } else {
                !writes_null && !nullable
            });
        }
        if let Some(null) = helper.enum_with_null(field.ty)? {
            return Ok(!null);
        }
        Ok(!may_be_null(field.ty))
    }

    fn factory_parameters(&self) -> String {
        if !self.config.generic_argument_factories {
            return String::new();
        }
        let names = self.type_parameter_names();
        let mut out: String = names
            .iter()
            .map(|name| format!(",Object? Function({name} value) toJson{name}"))
            .collect();
        if !names.is_empty() {
            out.push(',');
        }
        out
    }

    pub fn field_map(&self, fields: &Fields) -> String {
        let entries: String = fields
            .iter()
            .map(|(f, k)| format!("{}: {},\n", escape(&f.name), escape(&k.name)))
            .collect();
        format!(
            "const _${}FieldMap = <String, String> {{{entries}}};",
            non_private(&self.name)
        )
    }

    pub fn json_keys(&self, fields: &Fields) -> String {
        let entries: String = fields
            .iter()
            .map(|(f, k)| format!("static const String {} = {};\n", f.name, escape(&k.name)))
            .collect();
        format!(
            "abstract final class _${}JsonKeys {{{entries}}}",
            non_private(&self.name)
        )
    }

    pub fn per_field_to_json(&self, fields: &Fields) -> Result<String> {
        let mut out = format!(
            "// ignore: unused_element\nabstract class _${}PerFieldToJson {{\n",
            non_private(&self.name)
        );
        let generics = self.type_arguments(true)?;
        // Since 6.15.0 a field named `Object` hides the type.
        let is_hidden = self.types.is_6_15() && fields.iter().any(|(f, _)| f.name == "Object");
        let result = if is_hidden { "dynamic" } else { "Object?" };
        for (field, _) in fields {
            let ty = if !self.types.is_6_15() {
                self.types.display(field.ty)
            } else if is_hidden && self.types.is_object(field.ty) {
                "dynamic".to_owned()
            } else {
                self.types.code(field.ty)?
            };
            let mut factories = self.factory_parameters();
            if is_hidden {
                factories = factories.replace(",Object? Function(", ",dynamic Function(");
            }
            out.push_str(&format!(
                "  // ignore: unused_element\nstatic {result} {}{generics}({ty} {INSTANCE}{factories}) => {};\n",
                field.name,
                self.serialize_field(field, INSTANCE)?
            ));
        }
        out.push_str("}\n");
        Ok(out)
    }

    /// `createToJson`.
    pub fn to_json(&self, fields: &Fields) -> Result<String> {
        let mut out = format!(
            "Map<String, dynamic> {}ToJson{}({}{} {INSTANCE}{}) ",
            self.prefix(),
            self.type_arguments(true)?,
            self.name,
            self.type_arguments(false)?,
            self.factory_parameters()
        );
        if self.types.version >= Version::V6_9_0 {
            out.push_str("=> <String, dynamic>{\n");
            for (field, key) in fields {
                let name = self.safe_name(key);
                let access = format!("{INSTANCE}.{}", field.name);
                if key.is_tri_state {
                    let variable = if self.types.is_6_15() {
                        "$value"
                    } else {
                        "value"
                    };
                    let value =
                        self.serialize_field_as(field, self.types.non_null(field.ty), variable)?;
                    out.push_str(&format!(
                        "        if ({access} case final {variable}?) {name}: {value},\n"
                    ));
                    continue;
                }
                let value = self.serialize_field(field, &access)?;
                let entry = if self.always_writes(field, key)? {
                    format!("{name}: {value}")
                } else if self.types.version >= Version::V6_10_0 {
                    format!("{name}: ?{value}")
                } else {
                    format!("if ({value} case final value?) {name}: value")
                };
                out.push_str(&format!("        {entry},\n"));
            }
            out.push_str("};\n");
            return Ok(out);
        }
        self.to_json_before_6_9(fields, &mut out)?;
        Ok(out)
    }

    /// `_writeToJsonSimple` and `_writeToJsonWithNullChecks`.
    fn to_json_before_6_9(&self, fields: &Fields, out: &mut String) -> Result<()> {
        let mut checks = Vec::new();
        for (field, key) in fields {
            checks.push(self.always_writes(field, key)?);
        }
        let is_simple = checks.iter().all(|&c| c);
        out.push_str(if is_simple {
            "=> <String, dynamic>{\n"
        } else {
            "{\n    final val = <String, dynamic>{\n"
        });
        // Whether the map literal is still open.
        let mut direct = true;
        for ((field, key), always) in fields.iter().zip(checks) {
            let name = self.safe_name(key);
            let value = self.serialize_field(field, &format!("{INSTANCE}.{}", field.name))?;
            if always && direct {
                out.push_str(&format!("      {name}: {value},\n"));
            } else if always {
                out.push_str(&format!("    val[{name}] = {value};\n"));
            } else {
                if direct {
                    out.push_str(
                        "    };\n\n    void writeNotNull(String key, dynamic value) {\n      \
                         if (value != null) {\n        val[key] = value;\n      }\n    }\n\n",
                    );
                    direct = false;
                }
                out.push_str(&format!("    writeNotNull({name}, {value});\n"));
            }
        }
        out.push_str(if is_simple {
            "};\n"
        } else {
            "    return val;\n  }\n"
        });
        Ok(())
    }
}
