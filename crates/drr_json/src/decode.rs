//! `fromJson`. Ported from `lib/src/decode_helper.dart`.

use anyhow::{Context, Result, bail};
use dartr_ast::ParameterKind;
use dartr_element::TypeId;

use crate::Version;
use crate::class::{Class, parameters};
use crate::fields::{Field, Key};
use crate::helpers::Helper;
use crate::literal::{Literal, escape};

type Accessible = [(Field, Key)];

/// The arguments of the constructor call.
struct Invocation {
    code: String,
    /// Fields that are set after the call.
    to_set: Vec<String>,
    /// Parameters and fields, in order.
    used: Vec<String>,
}

fn find<'f>(accessible: &'f Accessible, name: &str) -> Option<&'f (Field, Key)> {
    accessible.iter().find(|(f, _)| f.name == name)
}

/// `json_key: json_key, ...` for `$checkKeys`. Since 6.15.2 each key once.
fn key_list(
    version: Version,
    fields: &[&(Field, Key)],
    keep: impl Fn(&Key) -> bool,
) -> Result<String> {
    let mut names: Vec<Literal> = Vec::new();
    for (_, key) in fields.iter().filter(|(_, k)| keep(k)) {
        let name = Literal::String(key.name.clone());
        if version < Version::V6_15_2 || !names.contains(&name) {
            names.push(name);
        }
    }
    Ok(format!("const {}", Literal::List(names).to_dart()?))
}

impl Class<'_, '_> {
    /// `_deserializeForField`.
    fn deserialize_field(
        &self,
        field: &Field,
        key: &Key,
        target: TypeId,
        checked_property: bool,
    ) -> Result<String> {
        let name = self.safe_name(key);
        let helper = Helper::new(self, field);
        let deserialize = |expression: &str| -> Result<String> {
            let code = if key.is_tri_state {
                helper.deserialize_present(target, expression)
            } else {
                helper.deserialize(target, expression, key.default_value.as_deref())
            };
            let code = code.with_context(|| {
                format!("Could not generate `fromJson` code for `{}`.", field.name)
            })?;
            let code = code.to_string();
            if !key.is_tri_state {
                return Ok(code);
            }
            helper.check_accepts_null(target)?;
            Ok(format!("!json.containsKey({name}) ? null : {code}"))
        };
        if self.config.checked {
            let value = deserialize("v")?;
            if checked_property {
                return Ok(value);
            }
            let read_value = key
                .read_value
                .as_ref()
                .map(|f| format!(",readValue: {f},"))
                .unwrap_or_default();
            return Ok(format!(
                "$checkedConvert({name}, (v) => {value}{read_value})"
            ));
        }
        deserialize(&match &key.read_value {
            Some(function) => format!("{function}(json, {name})"),
            None => format!("json[{name}]"),
        })
    }

    /// `_writeConstructorInvocation`.
    fn invocation(
        &self,
        accessible: &Accessible,
        unavailable: &[(String, &str)],
    ) -> Result<Invocation> {
        let ctx = self.types.ctx;
        let constructor = self.constructor()?;
        let mut used: Vec<String> = Vec::new();
        let mut positional = Vec::new();
        let mut named = Vec::new();
        for parameter in parameters(ctx, constructor.raw()) {
            if find(accessible, &parameter.name).is_none() {
                if matches!(
                    parameter.kind,
                    ParameterKind::Required | ParameterKind::NamedRequired
                ) {
                    let reason = unavailable.iter().find(|u| u.0 == parameter.name);
                    bail!(
                        "Cannot populate the required constructor argument: {}. {}",
                        parameter.name,
                        reason.map_or("", |u| u.1)
                    );
                }
                continue;
            }
            used.push(parameter.name.clone());
            if matches!(
                parameter.kind,
                ParameterKind::Named | ParameterKind::NamedRequired
            ) {
                named.push(parameter);
            } else {
                positional.push(parameter);
            }
        }
        let to_set: Vec<String> = accessible
            .iter()
            .map(|(f, _)| &f.name)
            .filter(|name| !used.contains(name) && self.has_setter(name))
            .cloned()
            .collect();

        let mut code = format!(
            "{}{}{}(",
            self.name,
            self.type_arguments(false)?,
            self.constructor_suffix()
        );
        for (parameters, is_named) in [(positional, false), (named, true)] {
            if !parameters.is_empty() && self.types.version < Version::V6_9_4 {
                code.push('\n');
            }
            for parameter in parameters {
                let (field, key) =
                    find(accessible, &parameter.name).context("parameter without a field")?;
                let value = self.deserialize_field(field, key, parameter.ty, false)?;
                if is_named {
                    code.push_str(&format!("      {}: {value},\n", parameter.name));
                } else {
                    code.push_str(&format!("      {value},\n"));
                }
            }
        }
        code.push(')');
        used.extend(to_set.iter().cloned());
        Ok(Invocation { code, to_set, used })
    }

    /// `_checkKeys`. Since 6.15.0 the keys of [explicit] are allowed too.
    fn check_keys(&self, fields: &[&(Field, Key)], explicit: &Accessible) -> Result<String> {
        let version = self.types.version;
        let mut arguments = Vec::new();
        if self.config.disallow_unrecognized_keys {
            let mut allowed = fields.to_vec();
            let more = explicit
                .iter()
                .filter(|(e, _)| !fields.iter().any(|(f, _)| f.id == e.id));
            allowed.extend(more);
            arguments.push(format!(
                "allowedKeys: {}",
                key_list(version, &allowed, |_| true)?
            ));
        }
        if fields.iter().any(|(_, k)| k.required) {
            arguments.push(format!(
                "requiredKeys: {}",
                key_list(version, fields, |k| k.required)?
            ));
        }
        if fields.iter().any(|(_, k)| k.disallow_null_value) {
            arguments.push(format!(
                "disallowNullValues: {}",
                key_list(version, fields, |k| k.disallow_null_value)?
            ));
        }
        if arguments.is_empty() {
            return Ok(String::new());
        }
        let arguments: String = arguments.iter().map(|a| format!("{a}, ")).collect();
        Ok(format!("$checkKeys(json, {arguments});\n"))
    }

    /// `createFactory`: the function and the names of the fields it uses.
    pub fn factory(
        &self,
        accessible: &Accessible,
        unavailable: &[(String, &str)],
        explicit: &Accessible,
    ) -> Result<(String, Vec<String>)> {
        let map = if self.config.any_map {
            "Map"
        } else {
            "Map<String, dynamic>"
        };
        let mut out = format!(
            "{}{} {}FromJson{}({map} json",
            self.name,
            self.type_arguments(false)?,
            self.prefix(),
            self.type_arguments(true)?
        );
        if self.config.generic_argument_factories {
            let names = self.type_parameter_names();
            for name in &names {
                out.push_str(&format!(", {name} Function(Object? json) fromJson{name}"));
            }
            if !names.is_empty() {
                out.push(',');
            }
        }
        out.push(')');

        let data = self.invocation(accessible, unavailable)?;
        let used: Vec<&(Field, Key)> = accessible
            .iter()
            .filter(|(f, _)| data.used.contains(&f.name))
            .collect();
        let checks = self.check_keys(&used, explicit)?;
        let lines = if self.config.checked {
            vec![self.checked_body(accessible, &data, &checks)?]
        } else {
            let mut body = format!("\n  {}", data.code);
            for name in &data.to_set {
                let (field, key) = find(accessible, name).context("no field")?;
                let value = self.deserialize_field(field, key, field.ty, false)?;
                body.push_str(&format!("\n    ..{name} = {value}"));
            }
            body.push_str(";\n");
            [checks, body]
                .into_iter()
                .filter(|l| !l.is_empty())
                .collect()
        };
        match lines.as_slice() {
            [single] => out.push_str(&format!("=>{single}")),
            [first @ .., last] => {
                out.push_str(&format!("{{{}return {last}}}", first.concat()));
            }
            [] => bail!("empty factory"),
        }
        Ok((out, data.used))
    }

    fn checked_body(
        &self,
        accessible: &Accessible,
        data: &Invocation,
        checks: &str,
    ) -> Result<String> {
        let mut out = format!(
            "  $checkedCreate(\n    {},\n    json,\n    ($checkedConvert) {{\n{checks}    \
             final val = {};",
            escape(&self.name),
            data.code
        );
        for name in &data.to_set {
            let (field, key) = find(accessible, name).context("no field")?;
            let value = self.deserialize_field(field, key, field.ty, true)?;
            out.push_str(&format!(
                "\n    $checkedConvert({}, (v) => val.{name} = {value}",
                self.safe_name(key)
            ));
            if let Some(function) = &key.read_value {
                out.push_str(&format!(",readValue: {function},\n"));
            }
            out.push_str(");");
        }
        out.push_str("\n    return val;\n  }");
        let renamed = data
            .used
            .iter()
            .map(|name| {
                let (_, key) = find(accessible, name).context("no field")?;
                Ok((name, &key.name))
            })
            .collect::<Result<Vec<_>>>()?;
        let renamed: Vec<(Literal, Literal)> = renamed
            .into_iter()
            .filter(|(name, key)| name != key)
            .map(|(name, key)| (Literal::String(name.clone()), Literal::String(key.clone())))
            .collect();
        if !renamed.is_empty() {
            out.push_str(&format!(
                ", fieldKeyMap: const {}",
                Literal::Map(renamed).to_dart()?
            ));
        }
        out.push_str(",);");
        Ok(out)
    }
}
