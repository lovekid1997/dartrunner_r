//! Writes code as `DartEmitter` of code_builder 4.10.0 does. Trailing commas
//! and line breaks decide how the formatter splits the code, so they are the
//! same as in the original.

use std::collections::HashMap;

use crate::package::Package;
use anyhow::{Result, bail};

/// Around the URI and the name of a [reference].
/// Not a character of any text.
const MARK: char = '\u{fdd0}';

/// `Reference(symbol, url)`.
pub fn reference(symbol: &str, url: &str) -> String {
    format!("{MARK}{url}{MARK}{symbol}{MARK}")
}

/// `_AvoidConflictsAllocator`: gives each imported library a prefix, in the
/// order of their first use in [body]. Returns the directives and the body.
/// [conflicts]: names of `dart:core` that a mock hides. [prefix]: for a URI and
/// its index.
pub fn link(
    body: &str,
    conflicts: &[String],
    prefix: &dyn Fn(&str, usize) -> String,
) -> (String, String) {
    let mut out = String::with_capacity(body.len());
    let mut prefixes: HashMap<&str, String> = HashMap::new();
    let mut imports: Vec<&str> = Vec::new();
    let mut parts = body.split(MARK);
    out.push_str(parts.next().unwrap_or_default());
    while let (Some(url), Some(symbol), Some(rest)) = (parts.next(), parts.next(), parts.next()) {
        if url != "dart:core" || conflicts.iter().any(|c| c == symbol) {
            let prefix = prefixes.entry(url).or_insert_with(|| {
                imports.push(url);
                prefix(url, imports.len() - 1)
            });
            out.push_str(&format!("{prefix}."));
        }
        out.push_str(symbol);
        out.push_str(rest);
    }

    let mut directives: Vec<(&str, String)> = Vec::new();
    if imports.contains(&"dart:core") {
        let hidden = conflicts.join(", ");
        directives.push(("dart:core", format!("import 'dart:core' hide {hidden};")));
    }
    for url in &imports {
        directives.push((url, format!("import '{url}' as {};", prefixes[url])));
    }
    crate::sort::sort(&mut directives, &|a, b| compare(a.0, b.0));
    let mut code = String::new();
    let mut previous = None;
    for (url, directive) in directives {
        let scheme = scheme(url).map(str::to_ascii_lowercase);
        if previous.is_some_and(|p| p != scheme) {
            code.push_str("\n\n");
        }
        code.push_str(&directive);
        previous = Some(scheme);
    }
    (code, out)
}

fn scheme(url: &str) -> Option<&str> {
    let (scheme, _) = url.split_once(':')?;
    (!scheme.contains('/')).then_some(scheme)
}

/// `_compareDirectives`.
fn compare(a: &str, b: &str) -> i32 {
    let rank = |url| match scheme(url) {
        Some(scheme) => (0, scheme.to_ascii_lowercase()),
        None => (1, String::new()),
    };
    let path = |url: &str| {
        let path = scheme(url).map_or(url, |s| &url[s.len() + 1..]);
        path.to_ascii_lowercase()
    };
    (rank(a), path(a)).cmp(&(rank(b), path(b))) as i32
}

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

/// `literalList` or `literalSet`.
pub fn sequence(open: char, items: &[String], close: char) -> String {
    let comma = if items.len() > 1 { ", " } else { "" };
    format!("{open}{}{comma}{close}", items.join(", "))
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

/// `escapeDartString` of source_helper.
pub fn escape(value: &str) -> String {
    let (mut single, mut double, mut dollar, mut can_be_raw) = (false, false, false, true);
    let mut out = String::new();
    for c in value.chars() {
        let escaped = match c {
            '\'' => {
                single = true;
                None
            }
            '"' => {
                double = true;
                None
            }
            '$' => {
                dollar = true;
                None
            }
            '\u{8}' => Some(r"\b".to_owned()),
            '\t' => Some(r"\t".to_owned()),
            '\n' => Some(r"\n".to_owned()),
            '\u{b}' => Some(r"\v".to_owned()),
            '\u{c}' => Some(r"\f".to_owned()),
            '\r' => Some(r"\r".to_owned()),
            '\u{7f}' => Some(r"\x7F".to_owned()),
            '\\' => Some(r"\\".to_owned()),
            '\0'..='\u{7}' | '\u{e}'..='\u{1f}' => Some(format!("\\x{:02X}", u32::from(c))),
            _ => None,
        };
        match escaped {
            Some(text) => {
                can_be_raw = false;
                out.push_str(&text);
            }
            None => out.push(c),
        }
    }
    if !dollar {
        if !single {
            return format!("'{out}'");
        }
        if !double {
            return format!("\"{out}\"");
        }
    } else if can_be_raw {
        if !single {
            return format!("r'{out}'");
        }
        if !double {
            return format!("r\"{out}\"");
        }
    }
    format!("'{}'", out.replace('$', "\\$").replace('\'', "\\'"))
}

/// `double.toString`.
pub fn double(value: f64) -> String {
    if value.is_nan() {
        return "NaN".to_owned();
    }
    let sign = if value.is_sign_negative() { "-" } else { "" };
    let value = value.abs();
    if value.is_infinite() {
        return format!("{sign}Infinity");
    }
    if value != 0.0 && !(1e-6..1e21).contains(&value) {
        let text = format!("{value:e}");
        let (digits, exponent) = text.split_once('e').unwrap_or((&text, "0"));
        let plus = if exponent.starts_with('-') { "" } else { "+" };
        return format!("{sign}{digits}e{plus}{exponent}");
    }
    let text = format!("{value}");
    let zero = if text.contains('.') { "" } else { ".0" };
    format!("{sign}{text}{zero}")
}

/// What the locked version of code_builder writes.
#[derive(Clone, Copy, Debug)]
pub struct CodeBuilder {
    /// Before 4.7.0, no empty line after a member with `=>`.
    is_dense: bool,
    /// Since 4.12.0, `literalString(raw: true)` can write any text.
    escapes_raw: bool,
    /// Since 4.12.0, an empty line after `// ignore_for_file` of the library.
    separates_ignores: bool,
}

impl CodeBuilder {
    pub fn of(package: &Package) -> CodeBuilder {
        CodeBuilder {
            is_dense: package.is_older("code_builder", [4, 7, 0]),
            escapes_raw: !package.is_older("code_builder", [4, 12, 0]),
            separates_ignores: !package.is_older("code_builder", [4, 12, 0]),
        }
    }

    /// The end of a member with `=>`.
    pub fn end_of_lambda(self) -> &'static str {
        if self.is_dense { ";\n" } else { ";\n\n" }
    }

    /// The end of the comment `// ignore_for_file` before the directives.
    pub fn end_of_ignores(self) -> &'static str {
        if self.separates_ignores { "\n\n" } else { "\n" }
    }

    /// `literalString(raw: true)`.
    pub fn raw_string(self, value: &str) -> Result<String> {
        if self.escapes_raw {
            return Ok(escape_string(value));
        }
        if value.contains('\'') {
            bail!("Cannot include a single quote in a raw string");
        }
        Ok(format!("r'{}'", value.replace('\n', "\\n")))
    }
}

/// `_escapeString(preferRaw: true)` of code_builder 4.12.
fn escape_string(value: &str) -> String {
    let (single, double) = (value.contains('\''), value.contains('"'));
    let (dollar, backslash) = (value.contains('$'), value.contains('\\'));
    let is_control = |c: char| matches!(c, '\0'..='\u{1f}' | '\u{7f}');
    if !value.contains(is_control) {
        if !single {
            return format!("r'{value}'");
        }
        if (dollar || backslash) && !double {
            return format!("r\"{value}\"");
        }
    }
    let mut out = String::new();
    for c in value.chars() {
        match c {
            '\u{8}' => out.push_str(r"\b"),
            '\t' => out.push_str(r"\t"),
            '\n' => out.push_str(r"\n"),
            '\u{b}' => out.push_str(r"\v"),
            '\u{c}' => out.push_str(r"\f"),
            '\r' => out.push_str(r"\r"),
            '\\' => out.push_str(r"\\"),
            c if is_control(c) => out.push_str(&format!("\\x{:02X}", u32::from(c))),
            c => out.push(c),
        }
    }
    if !dollar {
        if !single {
            return format!("'{out}'");
        }
        if !double {
            return format!("\"{out}\"");
        }
    }
    format!("'{}'", out.replace('$', "\\$").replace('\'', "\\'"))
}

#[cfg(test)]
mod tests {
    use super::*;

    /// The results of `literalString(raw: true)` of code_builder 4.13.0.
    #[test]
    fn raw_strings() {
        for (value, code) in [
            ("a", "r'a'"),
            ("it's", "\"it's\""),
            ("a\nb", r"'a\nb'"),
            ("it's $a", "r\"it's $a\""),
            ("'\"", "'\\'\"'"),
            ("'\"$", "'\\'\"\\$'"),
            ("$\n", "'\\$\\n'"),
            ("\\", "r'\\'"),
            ("'\\", "r\"'\\\""),
            ("\u{1}", "'\\x01'"),
        ] {
            assert_eq!(escape_string(value), code, "{value:?}");
        }
    }
}
