//! Writes code as `DartEmitter` of code_builder 4.10.0 does. Trailing commas
//! and line breaks decide how the formatter splits the code, so they are the
//! same as in the original.

use anyhow::{Result, bail};

/// `InvokeExpression`.
pub fn call(target: &str, types: &[&str], positional: &[&str], named: &[(&str, String)]) -> String {
    let mut out = target.to_owned();
    if !types.is_empty() {
        out.push_str(&format!("<{}>", types.join(", ")));
    }
    let mut arguments: Vec<String> = positional.iter().map(|&a| a.to_owned()).collect();
    arguments.extend(named.iter().map(|(name, value)| format!("{name}: {value}")));
    out.push_str(&format!("({}", arguments.join(", ")));
    if arguments.len() > 1 {
        out.push_str(", ");
    }
    out.push(')');
    out
}

/// `literalMap`. [prefix] holds the type arguments.
pub fn map(prefix: &str, entries: &[(String, String)]) -> String {
    let entries: Vec<String> = entries.iter().map(|(k, v)| format!("{k}: {v}")).collect();
    let comma = if entries.len() > 1 { ", " } else { "" };
    format!("{prefix}{{{}{comma}}}", entries.join(", "))
}

/// `literalString`. A `$` is not escaped.
pub fn string(value: &str) -> String {
    format!("'{}'", value.replace('\'', "\\'").replace('\n', "\\n"))
}

/// `literalString(raw: true)`.
pub fn raw_string(value: &str) -> Result<String> {
    if value.contains('\'') {
        bail!("Cannot include a single quote in a raw string");
    }
    Ok(format!("r'{}'", value.replace('\n', "\\n")))
}

/// `literal` of a nullable string.
pub fn string_or_null(value: Option<&str>) -> String {
    value.map_or_else(|| "null".to_owned(), string)
}

/// The parameter list of a constructor or method, without parentheses.
pub fn parameters(required: &[String], optional: &[String], named: bool) -> String {
    let count = required.len() + optional.len();
    let mut out = String::new();
    for parameter in required {
        out.push_str(parameter);
        if count > 1 {
            out.push_str(", ");
        }
    }
    if !optional.is_empty() {
        out.push(if named { '{' } else { '[' });
        for parameter in optional {
            out.push_str(parameter);
            if count > 1 {
                out.push_str(", ");
            }
        }
        out.push(if named { '}' } else { ']' });
    }
    out
}
