//! Reads `.env` files. Ported from envied_generator:
//! `lib/src/parser.dart` and `lib/src/load_envs.dart`.

use std::path::Path;
use std::sync::LazyLock;

use anyhow::{Context, Result, bail};
use regex::{Captures, Regex};

use crate::Version;

#[derive(Clone, Debug, PartialEq)]
pub struct EnvVal {
    pub raw: String,
    pub interpolated: String,
}

impl EnvVal {
    pub fn plain(raw: String) -> EnvVal {
        EnvVal {
            interpolated: raw.clone(),
            raw,
        }
    }
}

/// The variables of a file. The first of two equal keys counts: see `get`.
#[derive(Default)]
pub struct Env(Vec<(String, EnvVal)>);

impl Env {
    pub fn get(&self, key: &str) -> Option<&EnvVal> {
        self.0.iter().find(|(k, _)| k == key).map(|(_, v)| v)
    }

    /// `None` when there is no such file.
    pub fn load(path: &Path, version: Version) -> Result<Option<Env>> {
        if !path.is_file() {
            return Ok(None);
        }
        let bytes =
            std::fs::read(path).with_context(|| format!("cannot read {}", path.display()))?;
        let text = String::from_utf8(bytes)
            .ok()
            .with_context(|| format!("{} is not UTF-8", path.display()))?;
        Env::parse(&text, version).map(Some)
    }

    pub fn parse(text: &str, version: Version) -> Result<Env> {
        let mut env = Env::default();
        let text = text.strip_prefix('\u{FEFF}').unwrap_or(text);
        // An empty line between \r and \n has no variable.
        for line in text.split(['\n', '\r']) {
            env.0.extend(env.parse_line(line, version)?);
        }
        Ok(env)
    }

    fn parse_line(&self, line: &str, version: Version) -> Result<Option<(String, EnvVal)>> {
        static COMMENT: LazyLock<Regex> = LazyLock::new(|| pattern(r#"#[^'"]*$"#));
        static EXPORT: LazyLock<Regex> = LazyLock::new(|| pattern("^ *export ?"));
        let line = trim(&COMMENT.replace(line, "")).to_owned();
        let Some((key, value)) = line.split_once('=') else {
            return Ok(None);
        };
        if version == Version::V0_5_4 && value.contains('=') {
            bail!("envied_generator 0.5.4 cannot read a value with `=`");
        }
        let key = trim(&EXPORT.replace(key, "")).to_owned();
        if key.is_empty() {
            return Ok(None);
        }
        let value = trim(value);
        let (quote, mut value) = match quoted(value) {
            Some((quote, content)) => (Some(quote), content.to_owned()),
            None => (None, trim(value.split('#').next().unwrap_or("")).to_owned()),
        };
        if quote == Some('\'') {
            return Ok(Some((key, EnvVal::plain(value.replace(r"\'", "'")))));
        }
        if quote == Some('"') {
            value = value.replace(r#"\""#, "\"").replace(r"\n", "\n");
        }
        let interpolated = self.interpolate(&value).replace(r"\$", "$");
        let value = EnvVal {
            raw: value,
            interpolated,
        };
        Ok(Some((key, value)))
    }

    /// Replaces `$name` and `${name}`, except after a backslash.
    fn interpolate(&self, value: &str) -> String {
        static VARIABLE: LazyLock<Regex> =
            LazyLock::new(|| pattern(r"(\\)?\$\{?([a-zA-Z_][a-zA-Z0-9_]*)\}?"));
        VARIABLE
            .replace_all(value, |c: &Captures<'_>| {
                if c.get(1).is_some() {
                    c[0].to_owned()
                } else {
                    let value = self.get(&c[2]);
                    value.map_or_else(String::new, |v| v.interpolated.clone())
                }
            })
            .into_owned()
    }
}

fn pattern(source: &str) -> Regex {
    Regex::new(source).expect("the pattern is valid")
}

/// `String.trim` of Dart, which also removes byte order marks.
pub fn trim(text: &str) -> &str {
    text.trim_matches(|c: char| c.is_whitespace() || c == '\u{FEFF}')
}

/// `^(["'])(.*?[^\\])\1`: the quote and the shortest content. The content is
/// not empty and does not end with a backslash. Text after it is ignored.
fn quoted(value: &str) -> Option<(char, &str)> {
    let quote = value.chars().next().filter(|c| matches!(c, '"' | '\''))?;
    let rest = &value[1..];
    let mut previous = None;
    for (i, c) in rest.char_indices() {
        // `.` does not match these.
        if matches!(c, '\u{2028}' | '\u{2029}') {
            return None;
        }
        if c == quote && previous.is_some_and(|p| p != '\\') {
            return Some((quote, &rest[..i]));
        }
        previous = Some(c);
    }
    None
}

#[cfg(test)]
mod tests {
    use super::*;

    fn value(line: &str) -> Option<String> {
        let env = Env::parse(line, Version::V1_1_1).unwrap();
        env.0.into_iter().next().map(|(_, v)| v.interpolated)
    }

    #[test]
    fn quotes() {
        assert_eq!(value("a='it\\'s' # x").as_deref(), Some("it's"));
        assert_eq!(value("a=\"\"").as_deref(), Some("\"\""));
        assert_eq!(value("a='x").as_deref(), Some("'x"));
    }

    #[test]
    fn lines_without_a_variable() {
        assert_eq!(value("# a=1"), None);
        assert_eq!(value("a"), None);
        assert_eq!(value("=1"), None);
    }

    #[test]
    fn values_with_an_equals_sign() {
        assert_eq!(value("a=b=c").as_deref(), Some("b=c"));
        assert!(Env::parse("a=b=c", Version::V0_5_4).is_err());
        assert!(Env::parse("a=b # c=d", Version::V0_5_4).is_ok());
    }
}
