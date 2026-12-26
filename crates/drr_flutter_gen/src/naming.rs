//! Names for assets. Ported from `lib/utils/string.dart`,
//! `lib/utils/identifer.dart` and `lib/settings/asset_type.dart`.

use anyhow::{Context, Result};

/// Words that cannot be identifiers.
const INVALID: &[&str] = &[
    "await", "yield", "assert", "break", "case", "catch", "class", "const", "continue", "default",
    "do", "else", "enum", "extends", "false", "final", "finally", "for", "if", "in", "is", "new",
    "null", "rethrow", "return", "super", "switch", "this", "throw", "true", "try", "var", "void",
    "when", "while", "with",
];

#[derive(Clone, Copy)]
pub enum Style {
    Camel,
    Snake,
}

impl Style {
    fn apply(self, text: &str) -> Result<String> {
        match self {
            Style::Camel => camel_case(text),
            Style::Snake => Ok(snake_case(text)),
        }
    }
}

pub fn camel_case(text: &str) -> Result<String> {
    let words = words(text);
    let mut out = words
        .first()
        .with_context(|| format!("`{text}` has no letters for a name"))?
        .to_lowercase();
    for word in &words[1..] {
        let mut chars = word.chars();
        out.extend(chars.next().into_iter().flat_map(char::to_uppercase));
        out.push_str(&chars.as_str().to_lowercase());
    }
    Ok(out)
}

fn snake_case(text: &str) -> String {
    let words: Vec<String> = words(text).iter().map(|w| w.to_lowercase()).collect();
    words.join("_")
}

/// `_intoWords`.
fn words(text: &str) -> Vec<String> {
    let is_symbol = |c: char| " ./_\\-@".contains(c);
    let has_small = text.contains(|c: char| c.is_ascii_lowercase());
    let mut words = Vec::new();
    let mut word = String::new();
    let mut chars = text.chars().peekable();
    while let Some(c) = chars.next() {
        if is_symbol(c) {
            continue;
        }
        word.push(c);
        let is_end = chars
            .peek()
            .is_none_or(|&n| n.is_ascii_uppercase() && has_small || is_symbol(n));
        if is_end {
            words.push(std::mem::take(&mut word));
        }
    }
    words
}

/// `capitalize` of dartx.
pub fn capitalize(text: &str) -> String {
    let mut chars = text.chars();
    let first = chars.next().into_iter().flat_map(char::to_uppercase);
    first.chain(chars.as_str().chars()).collect()
}

/// `convertToIdentifier`.
fn identifier(text: &str) -> String {
    let mut out = String::new();
    for c in text.chars() {
        if c.is_ascii_alphanumeric() || c == '_' {
            out.push(c);
        } else {
            // One for each UTF-16 unit.
            out.extend(std::iter::repeat_n('_', c.len_utf16()));
        }
    }
    if !out.starts_with(|c: char| c.is_ascii_alphabetic()) {
        out.insert(0, 'a');
    }
    out
}

/// `isValidVariableIdentifier`.
fn is_valid(name: &str) -> bool {
    let is_part = |c: char| c.is_ascii_alphanumeric() || c == '_';
    !INVALID.contains(&name)
        && name.starts_with(|c: char| c.is_ascii_alphabetic() || c == '_')
        && name.chars().all(is_part)
}

/// The name of the file or folder at [path].
pub fn base_name(path: &str) -> &str {
    path.rsplit('/').next().unwrap_or(path)
}

/// `extension` of `package:path`, with the dot.
pub fn extension(path: &str) -> &str {
    let name = base_name(path);
    match name.rfind('.') {
        Some(at) if at > 0 && name != ".." => &name[at..],
        _ => "",
    }
}

pub fn without_extension(path: &str) -> &str {
    path.strip_suffix(extension(path)).unwrap_or(path)
}

struct Unique<'p> {
    index: usize,
    path: &'p str,
    needs_extension: bool,
    suffix: String,
}

impl Unique<'_> {
    fn name(&self, style: Style, base_name_only: bool) -> Result<String> {
        let mut path = self.path;
        for folder in ["assets/", "asset/"] {
            if let Some(rest) = self.path.strip_prefix(folder) {
                path = rest;
                break;
            }
        }
        if base_name_only {
            path = base_name(path);
        }
        if !self.needs_extension {
            path = without_extension(path);
        }
        Ok(style.apply(&identifier(path))? + &self.suffix)
    }
}

/// `mapToUniqueAssetType`: the indexes of [paths] in the order of the output,
/// each with a name.
pub fn unique(paths: &[&str], style: Style, base_name_only: bool) -> Result<Vec<(usize, String)>> {
    let mut assets: Vec<Unique<'_>> = paths
        .iter()
        .enumerate()
        .map(|(index, path)| Unique {
            index,
            path,
            needs_extension: false,
            suffix: String::new(),
        })
        .collect();
    loop {
        // In the order of the first one of each name.
        let mut groups: Vec<(String, Vec<Unique<'_>>)> = Vec::new();
        let mut places = std::collections::HashMap::new();
        for asset in assets {
            let name = asset.name(style, base_name_only)?;
            let place = *places.entry(name.clone()).or_insert(groups.len());
            if place == groups.len() {
                groups.push((name, Vec::new()));
            }
            groups[place].1.push(asset);
        }
        if groups.iter().all(|g| g.1.len() == 1) {
            let named = |(name, group): (String, Vec<Unique<'_>>)| (group[0].index, name);
            return Ok(groups.into_iter().map(named).collect());
        }
        for (name, group) in &mut groups {
            let is_valid = is_valid(name);
            if group.len() == 1 && is_valid {
                continue;
            }
            if !group.iter().all(|a| a.needs_extension) {
                group.iter_mut().for_each(|a| a.needs_extension = true);
                continue;
            }
            let mut suffix = String::new();
            for asset in group.iter_mut().skip(usize::from(is_valid)) {
                suffix.push('_');
                asset.suffix.push_str(&suffix);
            }
        }
        assets = groups.into_iter().flat_map(|g| g.1).collect();
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn names() {
        for (text, camel, snake) in [
            ("foo_bar", "fooBar", "foo_bar"),
            ("fooBar", "fooBar", "foo_bar"),
            ("FOO", "foo", "foo"),
            ("FOO.bar", "fOOBar", "f_o_o_bar"),
            ("a@2x", "a2x", "a_2x"),
        ] {
            assert_eq!(camel_case(text).unwrap(), camel);
            assert_eq!(snake_case(text), snake);
        }
        assert!(camel_case("..").is_err());
        assert_eq!(identifier("1é.b"), "a1__b");
        assert_eq!(extension("a/.DS_Store"), "");
    }

    #[test]
    fn unique_names() {
        let names = |paths: &[&str]| -> Vec<String> {
            let names = unique(paths, Style::Camel, true).unwrap();
            names.into_iter().map(|n| n.1).collect()
        };
        assert_eq!(names(&["assets/a.png", "assets/a.jpg"]), ["aPng", "aJpg"]);
        assert_eq!(names(&["a-b.png", "a_b.png"]), ["aBPng", "aBPng_"]);
        // Only when there is another conflict.
        assert_eq!(names(&["class.png"]), ["class"]);
        assert_eq!(
            names(&["class.png", "a.png", "a.jpg"]),
            ["classPng", "aPng", "aJpg"]
        );
    }
}
