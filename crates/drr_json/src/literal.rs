//! Dart literals. Ported from `jsonLiteralAsDart` and, of source_helper,
//! `lib/src/escape_dart_string.dart` and `string_utils.dart`.

use anyhow::{Context, Result};

/// A value that has a literal in Dart.
#[derive(Clone, Debug, PartialEq)]
pub enum Literal {
    Null,
    Bool(bool),
    Int(i64),
    Double(f64),
    String(String),
    List(Vec<Literal>),
    Set(Vec<Literal>),
    Map(Vec<(Literal, Literal)>),
    /// Positional and named fields, since 6.15.0.
    Record(Vec<Literal>, Vec<(String, Literal)>),
}

impl Literal {
    /// `jsonLiteralAsDart`.
    pub fn to_dart(&self) -> Result<String> {
        Ok(match self {
            Literal::Null => "null".to_owned(),
            Literal::Bool(b) => b.to_string(),
            Literal::Int(i) => i.to_string(),
            Literal::Double(d) => double(*d),
            Literal::String(s) => escape(s),
            Literal::List(items) => format!("[{}]", join(items)?),
            Literal::Set(items) => format!("{{{}}}", join(items)?),
            Literal::Map(entries) => {
                let entries = entries
                    .iter()
                    .map(|(key, value)| Ok(format!("{}: {}", key.to_dart()?, value.to_dart()?)))
                    .collect::<Result<Vec<_>>>()?;
                format!("{{{}}}", entries.join(",\n"))
            }
            Literal::Record(positional, named) => {
                if let ([only], []) = (positional.as_slice(), named.as_slice()) {
                    return Ok(format!("({},)", only.to_dart()?));
                }
                let mut parts = Vec::new();
                for value in positional {
                    parts.push(value.to_dart()?);
                }
                for (name, value) in named {
                    parts.push(format!("{name}: {}", value.to_dart()?));
                }
                format!("({})", parts.join(", "))
            }
        })
    }
}

fn join(items: &[Literal]) -> Result<String> {
    let items = items
        .iter()
        .map(Literal::to_dart)
        .collect::<Result<Vec<_>>>()?;
    Ok(items.join(", "))
}

/// `double.toString` of Dart.
fn double(value: f64) -> String {
    if value.is_nan() {
        return "double.nan".to_owned();
    }
    if value.is_infinite() {
        let name = if value < 0.0 {
            "negativeInfinity"
        } else {
            "infinity"
        };
        return format!("double.{name}");
    }
    let magnitude = value.abs();
    if magnitude != 0.0 && !(1e-6..1e21).contains(&magnitude) {
        let text = format!("{value:e}");
        return match text.split_once('e') {
            Some((m, e)) if !e.starts_with('-') => format!("{m}e+{e}"),
            _ => text,
        };
    }
    let text = value.to_string();
    if text.contains('.') {
        text
    } else {
        format!("{text}.0")
    }
}

/// `escapeDartString`.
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

fn fix_case(name: &str, separator: char) -> String {
    let mut out = String::new();
    for (i, c) in name.chars().enumerate() {
        if c.is_ascii_uppercase() {
            if i > 0 {
                out.push(separator);
            }
            out.push(c.to_ascii_lowercase());
        } else {
            out.push(c);
        }
    }
    out
}

/// `FieldRename`, in the order of the enum.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Rename {
    None,
    Kebab,
    Snake,
    Pascal,
    ScreamingSnake,
}

impl Rename {
    pub const ALL: [(&str, Rename); 5] = [
        ("none", Rename::None),
        ("kebab", Rename::Kebab),
        ("snake", Rename::Snake),
        ("pascal", Rename::Pascal),
        ("screamingSnake", Rename::ScreamingSnake),
    ];

    /// `encodedFieldName`.
    pub fn apply(self, name: &str) -> String {
        match self {
            Rename::None => name.to_owned(),
            Rename::Snake => fix_case(name, '_'),
            Rename::ScreamingSnake => fix_case(name, '_').to_uppercase(),
            Rename::Kebab => fix_case(name, '-'),
            Rename::Pascal => {
                let mut chars = name.chars();
                chars.next().map_or_else(String::new, |first| {
                    first.to_uppercase().chain(chars).collect()
                })
            }
        }
    }
}

/// `String.nonPrivate`.
pub fn non_private(name: &str) -> &str {
    name.trim_start_matches('_')
}

/// `json.decode`: keeps the order of keys, the last of equal keys wins.
pub fn parse_json(text: &str) -> Result<Literal> {
    // Checks the syntax; the reading below trusts it.
    // A number can be too large for `Value`, but not for Dart.
    serde_json::from_str::<serde::de::IgnoredAny>(text)?;
    Reader { text, at: 0 }.value()
}

struct Reader<'t> {
    text: &'t str,
    at: usize,
}

impl Reader<'_> {
    fn peek(&mut self) -> Result<u8> {
        let rest = &self.text[self.at..];
        self.at += rest.len() - rest.trim_start().len();
        self.text
            .as_bytes()
            .get(self.at)
            .copied()
            .context("the JSON ends too early")
    }

    /// The length of the string that starts here.
    fn string_length(&self) -> usize {
        let bytes = &self.text.as_bytes()[self.at..];
        let mut i = 1;
        while bytes[i] != b'"' {
            i += if bytes[i] == b'\\' { 2 } else { 1 };
        }
        i + 1
    }

    /// The text of the number or word that starts here.
    fn word(&mut self) -> &str {
        let rest = &self.text[self.at..];
        let end = rest
            .find(|c: char| !(c.is_ascii_alphanumeric() || "+-.".contains(c)))
            .unwrap_or(rest.len());
        self.at += end;
        &rest[..end]
    }

    fn value(&mut self) -> Result<Literal> {
        Ok(match self.peek()? {
            b'"' => {
                let end = self.at + self.string_length();
                let value = serde_json::from_str(&self.text[self.at..end])?;
                self.at = end;
                Literal::String(value)
            }
            open @ (b'[' | b'{') => self.collection(open)?,
            _ => match self.word() {
                "null" => Literal::Null,
                "true" => Literal::Bool(true),
                "false" => Literal::Bool(false),
                number => match number.parse() {
                    Ok(int) => Literal::Int(int),
                    Err(_) => Literal::Double(number.parse()?),
                },
            },
        })
    }

    fn collection(&mut self, open: u8) -> Result<Literal> {
        let close = if open == b'[' { b']' } else { b'}' };
        let mut items = Vec::new();
        let mut entries: Vec<(Literal, Literal)> = Vec::new();
        self.at += 1;
        while self.peek()? != close {
            let value = self.value()?;
            if open == b'[' {
                items.push(value);
            } else {
                self.peek()?;
                self.at += 1; // `:`
                let entry = self.value()?;
                match entries.iter_mut().find(|(key, _)| *key == value) {
                    Some(existing) => existing.1 = entry,
                    None => entries.push((value, entry)),
                }
            }
            if self.peek()? == b',' {
                self.at += 1;
            }
        }
        self.at += 1;
        Ok(if open == b'[' {
            Literal::List(items)
        } else {
            Literal::Map(entries)
        })
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn strings() {
        assert_eq!(escape("a"), "'a'");
        assert_eq!(escape("a'b"), "\"a'b\"");
        assert_eq!(escape("a$b"), "r'a$b'");
        assert_eq!(escape("$'"), "r\"$'\"");
        assert_eq!(escape("'\""), r#"'\'"'"#);
        assert_eq!(escape("$\n\u{1}"), r"'\$\n\x01'");
    }

    #[test]
    fn doubles() {
        assert_eq!(double(1.0), "1.0");
        assert_eq!(double(-0.5), "-0.5");
        assert_eq!(double(1e21), "1e+21");
        assert_eq!(double(1.5e-7), "1.5e-7");
    }

    #[test]
    fn json() {
        let text = r#"{"b": [1, 2.0, "a\"}"], "a": null, "b": {}}"#;
        assert_eq!(
            parse_json(text).unwrap().to_dart().unwrap(),
            "{'b': {},\n'a': null}"
        );
    }
}
