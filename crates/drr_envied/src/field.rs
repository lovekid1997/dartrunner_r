//! One field. Ported from envied_generator: `_generateFields` of
//! `lib/src/generator.dart`, `lib/src/generate_field.dart` and
//! `lib/src/generate_field_encrypted.dart`.

use anyhow::{Context, Result, bail};
use dartr_element::{Ctx, EnumElement, TypeId, TypeKind};
use dartr_link::dump;
use dartr_typesystem::TypeExt;
use drr_core::constants::{Value, peek, peek_string};
use drr_core::element::{display, has_question, interface_of, is_dart_core};
use drr_core::emit::double;
use drr_core::emit::{CodeBuilder, string};

use crate::dart::{constant_case, is_date_time, is_uri, parse_double, parse_int, parse_num};
use crate::keys::Keys;
use crate::{Env, EnvVal, Envied, Version, flag, seed};

enum Kind {
    Int,
    Double,
    Num,
    Bool,
    Uri,
    DateTime,
    String,
    Dynamic,
    /// The names of the values.
    Enum(Vec<String>),
}

pub struct Field {
    version: Version,
    name: String,
    kind: Kind,
    /// The type without `?`.
    plain_type: String,
    has_question: bool,
    value: Option<String>,
    optional: bool,
    raw_string: bool,
    style: CodeBuilder,
    obfuscate: bool,
    seed: Option<i64>,
    is_multiple: bool,
}

fn kind(ctx: &Ctx<'_>, ty: TypeId) -> Option<Kind> {
    if matches!(ctx.ty(ty), TypeKind::Dynamic) {
        return Some(Kind::Dynamic);
    }
    let class = interface_of(ctx, ty)?;
    if let Some(element) = class.raw().cast::<EnumElement>() {
        let fields = &ctx.get(element).fields;
        let constants = fields
            .iter()
            .filter(|f| dump::is_enum_constant(ctx, f.raw()));
        let names = constants.filter_map(|f| ctx.element_name(f.raw()));
        return Some(Kind::Enum(names.map(str::to_owned).collect()));
    }
    let kinds = [
        ("int", Kind::Int),
        ("double", Kind::Double),
        ("num", Kind::Num),
        ("bool", Kind::Bool),
        ("Uri", Kind::Uri),
        ("DateTime", Kind::DateTime),
        ("String", Kind::String),
    ];
    kinds
        .into_iter()
        .find(|(name, _)| is_dart_core(ctx, class, name))
        .map(|(_, kind)| kind)
}

/// `defaultValue.toString()`.
fn default_value(annotation: &Value) -> Result<Option<String>> {
    let Some(value) = peek(annotation, "defaultValue") else {
        return Ok(None);
    };
    let text = if let Some(v) = value.to_string_value() {
        v.to_owned()
    } else if let Some(v) = value.to_bool_value() {
        v.to_string()
    } else if let Some(v) = value.to_int_value() {
        v.to_string()
    } else if let Some(v) = value.to_double_value() {
        double(v)
    } else {
        bail!("`defaultValue` must be a string, a number or a boolean");
    };
    Ok(Some(text))
}

fn system_variable(name: &str) -> Option<EnvVal> {
    std::env::var(name).ok().map(EnvVal::plain)
}

impl Field {
    pub fn read(
        ctx: &Ctx<'_>,
        name: &str,
        ty: TypeId,
        annotation: &Value,
        envied: &Envied,
        env: &Env,
        is_multiple: bool,
    ) -> Result<Field> {
        let option = |name: &str, default: bool| -> Result<bool> {
            flag(annotation, name).map(|v| v.unwrap_or(default))
        };
        // An option that an older generator does not read.
        let since = |version: Version, name: &str, default: bool| -> Result<bool> {
            if envied.version < version {
                return Ok(default);
            }
            option(name, default)
        };
        let variable = match peek_string(annotation, "varName")? {
            Some(variable) => variable,
            None if since(Version::V0_5_2, "useConstantCase", envied.use_constant_case)? => {
                constant_case(name)
            }
            None => name.to_owned(),
        };
        let default = default_value(annotation)?;
        let value = if since(Version::V1_0_1, "environment", envied.environment)? {
            let key = env.get(&variable).with_context(|| {
                format!(
                    "Expected to find an .env entry with a key of `{variable}` but none was found."
                )
            })?;
            Some(system_variable(&key.raw).with_context(|| {
                format!("The System environment variable that `{variable}` names was not found.")
            })?)
        } else if let Some(value) = env.get(&variable) {
            Some(value.clone())
        } else if let Some(value) = system_variable(&variable) {
            Some(value)
        } else {
            default.map(EnvVal::plain)
        };

        let text = display(ctx, ty);
        if text.contains("InvalidType") {
            bail!("Envied requires types to be explicitly declared.");
        }
        let optional = since(Version::V0_5_0, "optional", envied.allow_optional_fields)?;
        let has_question = has_question(ctx, ty);
        let kind = kind(ctx, ty);
        let is_nullable = has_question || matches!(kind, Some(Kind::Dynamic));
        if value.is_none() && !(optional && is_nullable) {
            let hint = env.hint.iter().map(|h| format!(" ({h})"));
            bail!(
                "Environment variable not found.{}",
                hint.collect::<String>()
            );
        }
        let plain_type = text.replace('?', "");
        let kind = kind.with_context(|| {
            format!(
                "Envied can only handle types such as `int`, `double`, `num`, `bool`, `Uri`, \
                 `DateTime`, `Enum` and `String`. Type `{plain_type}` is not one of them."
            )
        })?;
        let obfuscate = option("obfuscate", envied.obfuscate)?;
        let is_old = envied.version < Version::V0_5_2;
        let is_known = match kind {
            Kind::Uri | Kind::DateTime | Kind::Enum(_) => !is_old,
            Kind::Double | Kind::Num => !(is_old && obfuscate),
            Kind::Int | Kind::Bool | Kind::String | Kind::Dynamic => true,
        };
        if !is_known {
            bail!("this version of envied_generator cannot handle the type `{plain_type}`.");
        }
        let interpolate = since(Version::V0_5_4, "interpolate", envied.interpolate)?;
        Ok(Field {
            version: envied.version,
            name: name.to_owned(),
            kind,
            plain_type,
            has_question,
            value: value.map(|v| if interpolate { v.interpolated } else { v.raw }),
            optional,
            style: envied.style,
            raw_string: since(Version::V0_5_4, "rawString", envied.raw_strings)?,
            obfuscate,
            seed: if envied.version >= Version::V1_0_0 {
                seed(annotation)?.or(envied.random_seed)
            } else {
                None
            },
            is_multiple,
        })
    }

    /// `None`: [keys] has no key for this field.
    pub fn generate(&self, keys: &mut Keys) -> Result<Option<String>> {
        if self.version == Version::V0_3_1 {
            return self.lines(keys);
        }
        match (&self.value, self.obfuscate) {
            (None, true) => Ok(Some(format!(
                "static final {}{} = null;\n\n",
                self.type_prefix(self.has_question),
                self.name
            ))),
            (Some(value), true) => self.encrypted(value, keys),
            (value, false) => self.plain(value.as_deref()).map(Some),
        }
    }

    /// The type and a space, or nothing for `dynamic`.
    fn type_prefix(&self, with_question: bool) -> String {
        if matches!(self.kind, Kind::Dynamic) {
            return String::new();
        }
        let question = if with_question { "?" } else { "" };
        format!("{}{question} ", self.plain_type)
    }

    fn mismatch(&self) -> anyhow::Error {
        anyhow::anyhow!("Type `{}` does not align with the value.", self.plain_type)
    }

    /// Fails unless [value] is a value of the type.
    fn validate(&self, value: &str) -> Result<()> {
        let is_valid = match &self.kind {
            Kind::Int => parse_int(value).is_some(),
            Kind::Double | Kind::Num => parse_num(value).is_some(),
            Kind::Bool => matches!(value, "true" | "false"),
            Kind::DateTime => is_date_time(value),
            Kind::Uri => {
                if !is_uri(value) {
                    bail!("the value is not a URI, or a form of URI that is not supported");
                }
                true
            }
            Kind::Enum(names) => {
                if !names.iter().any(|n| n == value) {
                    bail!(
                        "Enumerated type `{}` does not contain the value. Possible values are: `{}`.",
                        self.plain_type,
                        names.join("`, `")
                    );
                }
                true
            }
            Kind::String | Kind::Dynamic => true,
        };
        if is_valid {
            Ok(())
        } else {
            Err(self.mismatch())
        }
    }

    fn plain(&self, value: Option<&str>) -> Result<String> {
        let (modifier, code) = match value {
            None => ("const", "null".to_owned()),
            Some(value) => {
                // A plain `int` field takes every number.
                if !matches!(self.kind, Kind::Int) {
                    self.validate(value)?;
                }
                match &self.kind {
                    Kind::Int | Kind::Double | Kind::Num => {
                        ("const", parse_num(value).ok_or_else(|| self.mismatch())?)
                    }
                    Kind::Bool => ("const", value.to_owned()),
                    Kind::Uri => ("final", format!("Uri.parse({})", string(value))),
                    Kind::DateTime => ("final", format!("DateTime.parse({})", string(value))),
                    Kind::Enum(_) => (
                        "final",
                        format!("{}.values.byName({})", self.plain_type, string(value)),
                    ),
                    Kind::String if self.raw_string => ("const", self.style.raw_string(value)?),
                    Kind::String | Kind::Dynamic => ("const", string(value)),
                }
            }
        };
        let ty = self.type_prefix(self.optional && self.has_question);
        let start = if self.is_multiple {
            "@override final".to_owned()
        } else {
            format!("static {modifier}")
        };
        Ok(format!("{start} {ty}{} = {code};\n\n", self.name))
    }

    fn encrypted(&self, value: &str, keys: &mut Keys) -> Result<Option<String>> {
        self.validate(value)?;
        let name = &self.name;
        let ty = self.type_prefix(self.optional && self.has_question);
        let units: Vec<u16> = value.encode_utf16().collect();
        let count = match self.kind {
            Kind::Int | Kind::Bool => 1,
            _ => units.len(),
        };
        let Some(key) = keys.take(name, count, self.seed)? else {
            return Ok(None);
        };
        // These two ignore `is_multiple`, as the original does.
        if let Kind::Int = self.kind {
            let parsed = parse_int(value).ok_or_else(|| self.mismatch())?;
            let encrypted = parsed ^ i64::from(key[0]);
            return Ok(Some(format!(
                "static final int _enviedkey{name} = {};\n\n\
                 static final {ty}{name} = _enviedkey{name} ^ {encrypted};\n\n",
                key[0]
            )));
        }
        if let Kind::Bool = self.kind {
            let key = key[0] % 2 == 0;
            let encrypted = (value == "true") ^ key;
            return Ok(Some(format!(
                "static final bool _enviedkey{name} = {key};\n\n\
                 static final {ty}{name} = _enviedkey{name} ^ {encrypted};\n\n"
            )));
        }
        let list = |values: Vec<String>| {
            let comma = if values.len() > 1 { ", " } else { "" };
            format!("<int>[{}{comma}]", values.join(", "))
        };
        let data = units.iter().zip(&key).map(|(&u, k)| u32::from(u) ^ k);
        let data = list(data.map(|v| v.to_string()).collect());
        let key = list(key.iter().map(u32::to_string).collect());
        let text = format!(
            "String.fromCharCodes(List<int>.generate(_envieddata{name}.length, (int i) => i, \
             growable: false, ).map((int i) => _envieddata{name}[i] ^ _enviedkey{name}[i]))"
        );
        let code = match self.kind {
            Kind::Double => format!("double.parse({text})"),
            Kind::Num => format!("num.parse({text})"),
            Kind::Uri => format!("Uri.parse({text})"),
            Kind::DateTime => format!("DateTime.parse({text})"),
            Kind::Enum(_) => format!("{}.values.byName({text})", self.plain_type),
            _ => text,
        };
        let start = if self.is_multiple {
            "@override final"
        } else {
            "static final"
        };
        Ok(Some(format!(
            "static const List<int> _enviedkey{name} = {key};\n\n\
             static const List<int> _envieddata{name} = {data};\n\n\
             {start} {ty}{name} = {code};\n\n"
        )))
    }

    /// Version 0.3.0+1: `generate_line.dart` and `generate_line_encrypted.dart`.
    fn lines(&self, keys: &mut Keys) -> Result<Option<String>> {
        let value = self.value.as_deref().context("no value")?;
        let name = &self.name;
        let ty = self.type_prefix(false);
        let bool_value = value.to_lowercase();
        let value = match self.kind {
            Kind::Bool => &bool_value,
            _ => value,
        };
        self.validate(value)?;
        if !self.obfuscate {
            let code = match self.kind {
                Kind::Int => parse_int(value).ok_or_else(|| self.mismatch())?.to_string(),
                // An `int` of 64 bits stays an integer for `num`.
                Kind::Num => parse_num(value).ok_or_else(|| self.mismatch())?,
                Kind::Double => parse_double(value).ok_or_else(|| self.mismatch())?,
                Kind::Bool => value.to_owned(),
                _ => format!("'{value}'"),
            };
            return Ok(Some(format!("static const {ty}{name} = {code};")));
        }
        if matches!(self.kind, Kind::Int | Kind::Bool) {
            let code = self.encrypted(value, keys)?;
            return Ok(code.map(|c| c.replace("\n\n", "\n")));
        }
        let units: Vec<u16> = value.encode_utf16().collect();
        let Some(key) = keys.take(name, units.len(), None)? else {
            return Ok(None);
        };
        let data = units.iter().zip(&key).map(|(&u, k)| u32::from(u) ^ k);
        let data: Vec<String> = data.map(|v| v.to_string()).collect();
        let key: Vec<String> = key.iter().map(u32::to_string).collect();
        Ok(Some(format!(
            "static const List<int> _enviedkey{name} = [{}];\n\
             static const List<int> _envieddata{name} = [{}];\n\
             static final {ty}{name} = String.fromCharCodes(\n\
             List.generate(_envieddata{name}.length, (i) => i, growable: false)\n\
             .map((i) => _envieddata{name}[i] ^ _enviedkey{name}[i])\n\
             .toList(growable: false),\n);",
            key.join(", "),
            data.join(", ")
        )))
    }
}
