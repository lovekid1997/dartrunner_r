//! The part of `package:glob` that `build.yaml` files use.

use anyhow::{Context, Result};
use regex::Regex;

/// Compiles a `package:glob` pattern. Unlike most glob dialects, `**` is
/// also allowed inside a path segment (`lib/**_bloc.dart`).
pub fn compile(pattern: &str) -> Result<Regex> {
    let mut out = String::from("^(?:");
    let mut chars = pattern.chars().peekable();
    let mut depth = 0u32;
    while let Some(c) = chars.next() {
        match c {
            '*' if chars.peek() == Some(&'*') => {
                chars.next();
                out.push_str(".*");
            }
            '*' => out.push_str("[^/]*"),
            '?' => out.push_str("[^/]"),
            '{' => {
                depth += 1;
                out.push_str("(?:");
            }
            '}' if depth > 0 => {
                depth -= 1;
                out.push(')');
            }
            ',' if depth > 0 => out.push('|'),
            '[' => {
                out.push('[');
                if chars.peek() == Some(&'!') {
                    chars.next();
                    out.push('^');
                }
                for c in chars.by_ref() {
                    out.push(c);
                    if c == ']' {
                        break;
                    }
                }
            }
            '\\' => {
                let escaped = chars.next().context("glob ends with a backslash")?;
                out.push_str(&regex::escape(&escaped.to_string()));
            }
            c => out.push_str(&regex::escape(&c.to_string())),
        }
    }
    out.push_str(")$");
    Regex::new(&out).with_context(|| format!("invalid glob `{pattern}`"))
}

#[cfg(test)]
mod tests {
    use super::compile;

    #[test]
    fn double_star_inside_a_segment() {
        let g = compile("lib/src/**_bloc.dart").unwrap();
        assert!(g.is_match("lib/src/a/b/x_bloc.dart"));
        assert!(g.is_match("lib/src/x_bloc.dart"));
        assert!(!g.is_match("lib/src/x_cubit.dart"));
    }

    #[test]
    fn single_star_stays_in_one_segment() {
        let g = compile("lib/*.{dart,yaml}").unwrap();
        assert!(g.is_match("lib/a.dart"));
        assert!(g.is_match("lib/a.yaml"));
        assert!(!g.is_match("lib/a/b.dart"));
    }
}
