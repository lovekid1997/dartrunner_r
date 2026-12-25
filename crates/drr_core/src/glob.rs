//! The part of `package:glob` that `build.yaml` files use.

use anyhow::{Context, Result, bail};
use regex::Regex;

/// Compiles a `package:glob` pattern. Unlike most glob dialects, `**` is
/// also allowed inside a path segment (`lib/**_bloc.dart`). From glob 2.2.0,
/// [matches_no_folder] is set: as a whole segment, `**` also stands for no
/// folder.
pub fn compile(pattern: &str, matches_no_folder: bool) -> Result<Regex> {
    let mut out = String::from("^(?:");
    let mut chars = pattern.chars().peekable();
    let mut depth = 0u32;
    // Of a segment, or of an option in braces.
    let mut is_start = true;
    while let Some(c) = chars.next() {
        let was_start = std::mem::replace(&mut is_start, c == '/');
        match c {
            '*' if chars.peek() == Some(&'*') => {
                chars.next();
                if matches_no_folder && was_start && chars.peek() == Some(&'/') {
                    chars.next();
                    out.push_str("(?:.*/)?");
                    is_start = true;
                } else {
                    out.push_str(".*");
                }
            }
            '*' => out.push_str("[^/]*"),
            '?' => out.push_str("[^/]"),
            '{' => {
                depth += 1;
                is_start = true;
                out.push_str("(?:");
            }
            '}' if depth > 0 => {
                depth -= 1;
                out.push(')');
            }
            ',' if depth > 0 => {
                is_start = true;
                out.push('|');
            }
            ']' | '(' | ')' => bail!("invalid glob `{pattern}`: `{c}` needs a backslash"),
            '[' => {
                out.push('[');
                if chars.next_if(|c| matches!(c, '!' | '^')).is_some() {
                    out.push_str("^/");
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
        let g = compile("lib/src/**_bloc.dart", true).unwrap();
        assert!(g.is_match("lib/src/a/b/x_bloc.dart"));
        assert!(g.is_match("lib/src/x_bloc.dart"));
        assert!(!g.is_match("lib/src/x_cubit.dart"));
    }

    #[test]
    fn single_star_stays_in_one_segment() {
        let g = compile("lib/*.{dart,yaml}", true).unwrap();
        assert!(g.is_match("lib/a.dart"));
        assert!(g.is_match("lib/a.yaml"));
        assert!(!g.is_match("lib/a/b.dart"));
    }

    /// What `Glob.matches` of `package:glob` says: one glob in each line, with
    /// the paths that it matches. `null`: the glob is an error.
    #[test]
    fn matches_like_dart() {
        let old = include_str!("../tests/glob_2.1.3.jsonl");
        let new = include_str!("../tests/glob_2.2.0.jsonl");
        assert_ne!(old, new);
        for (text, matches_no_folder) in [(old, false), (new, true)] {
            let table: Vec<(String, Option<Vec<String>>)> = text
                .lines()
                .map(|l| serde_json::from_str(l).unwrap())
                .collect();
            let mut paths: Vec<&String> = table.iter().flat_map(|t| t.1.iter().flatten()).collect();
            paths.sort();
            paths.dedup();
            assert!(paths.len() > 20);
            for (glob, expected) in &table {
                let Some(expected) = expected else {
                    assert!(compile(glob, matches_no_folder).is_err(), "{glob}");
                    continue;
                };
                let compiled = compile(glob, matches_no_folder).unwrap();
                for path in &paths {
                    let is_match = compiled.is_match(path);
                    assert_eq!(is_match, expected.contains(path), "{glob}: {path}");
                }
            }
        }
    }
}
