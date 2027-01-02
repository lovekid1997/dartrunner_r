//! `path_utils.dart`, and `joinAll` of `package:path` for URLs.

use crate::Version;

struct Parameter<'p> {
    /// The place of the `:`.
    start: usize,
    /// After the constraint.
    end: usize,
    name: &'p str,
    /// `(...)`, or empty.
    constraint: &'p str,
}

/// `\w` of Dart.
fn is_word(c: u8) -> bool {
    c.is_ascii_alphanumeric() || c == b'_'
}

fn parameters_of(pattern: &str, version: Version) -> Vec<Parameter<'_>> {
    let bytes = pattern.as_bytes();
    let mut out = Vec::new();
    let mut at = 0;
    while at < bytes.len() {
        let length = bytes[at + 1..].iter().take_while(|&&c| is_word(c)).count();
        if bytes[at] != b':' || length == 0 {
            at += 1;
            continue;
        }
        let name_end = at + 1 + length;
        let constraint = if version >= Version::V4_5_4 {
            closing_parenthesis(&bytes[name_end..])
        } else {
            simple_constraint(&bytes[name_end..])
        };
        let end = name_end + constraint;
        out.push(Parameter {
            start: at,
            end,
            name: &pattern[at + 1..name_end],
            constraint: &pattern[name_end..end],
        });
        at = end;
    }
    out
}

/// The length of `\((?:\\.|[^\\()])+\)` at the start of [text], or 0. So a group
/// inside of the constraint is not supported before 4.5.4.
fn simple_constraint(text: &[u8]) -> usize {
    if text.first() != Some(&b'(') {
        return 0;
    }
    let mut at = 1;
    while let Some(&c) = text.get(at) {
        match c {
            b')' if at > 1 => return at + 1,
            b'(' | b')' => return 0,
            // `.` is no line break.
            b'\\' if !matches!(text.get(at + 1), None | Some(b'\n' | b'\r')) => at += 2,
            b'\\' => return 0,
            _ => at += 1,
        }
    }
    0
}

/// `_closingParenIndex`, as the length up to there, or 0.
fn closing_parenthesis(text: &[u8]) -> usize {
    if text.first() != Some(&b'(') {
        return 0;
    }
    let (mut depth, mut in_class, mut at) = (0, false, 0);
    while let Some(&c) = text.get(at) {
        match c {
            b'\\' => at += 1,
            b']' if in_class => in_class = false,
            _ if in_class => {}
            b'[' => in_class = true,
            b'(' => depth += 1,
            b')' => {
                depth -= 1;
                if depth == 0 {
                    return at + 1;
                }
            }
            _ => {}
        }
        at += 1;
    }
    0
}

/// `pathParametersFromPattern`, a set.
pub fn parameter_names(pattern: &str, version: Version) -> Vec<String> {
    let mut out: Vec<String> = Vec::new();
    for parameter in parameters_of(pattern, version) {
        if !out.iter().any(|n| n == parameter.name) {
            out.push(parameter.name.to_owned());
        }
    }
    out
}

/// `_replacePathParameters`: [value] gets the name and the constraint.
pub fn replace(pattern: &str, version: Version, value: impl Fn(&str, &str) -> String) -> String {
    let (mut out, mut start) = (String::new(), 0);
    for parameter in parameters_of(pattern, version) {
        out.push_str(&pattern[start..parameter.start]);
        out.push_str(&value(parameter.name, parameter.constraint));
        start = parameter.end;
    }
    out.push_str(&pattern[start..]);
    out
}

/// The path of a route from those of its ancestors and its own.
pub fn join(segments: &[String], version: Version) -> String {
    if version >= Version::V4_5_5 {
        join_segments(segments)
    } else {
        join_urls(segments)
    }
}

/// `joinRoutePaths`.
fn join_segments(segments: &[String]) -> String {
    let (mut out, mut ends_with_slash) = (String::new(), false);
    for segment in segments {
        if out.is_empty() {
            out.push_str(segment);
        } else {
            let rest = segment.trim_start_matches('/');
            if rest.is_empty() {
                continue;
            }
            if !ends_with_slash {
                out.push('/');
            }
            out.push_str(rest);
        }
        ends_with_slash = segment.ends_with('/');
    }
    out
}

/// `UrlStyle.rootLength`.
fn root_length(path: &str) -> usize {
    if path.starts_with('/') {
        return 1;
    }
    let colon = path.find(['/', ':']).filter(|&i| i > 0);
    let Some(colon) = colon.filter(|&i| path.as_bytes()[i] == b':') else {
        return 0;
    };
    let from = if path[colon + 1..].starts_with("//") {
        colon + 3
    } else {
        colon
    };
    path[from..].find('/').map_or(path.len(), |i| from + i)
}

/// `url.joinAll`: an absolute path starts again, and `a:b` counts as one.
fn join_urls(segments: &[String]) -> String {
    let (mut out, mut needs_separator, mut has_scheme) = (String::new(), false, false);
    for part in segments.iter().filter(|p| !p.is_empty()) {
        if part.starts_with('/') && has_scheme {
            // Keeps the root, and replaces the path after it.
            let root = out[..root_length(&out)].to_owned();
            out = root;
            out.push_str(part);
        } else if root_length(part) > 0 {
            has_scheme = !part.starts_with('/');
            out.clone_from(part);
        } else {
            if needs_separator {
                out.push('/');
            }
            out.push_str(part);
        }
        needs_separator =
            !part.ends_with('/') || (part.ends_with("://") && root_length(part) == part.len());
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    fn join_with(version: Version, parts: &[&str]) -> String {
        let parts: Vec<String> = parts.iter().map(|&p| p.to_owned()).collect();
        join(&parts, version)
    }

    #[test]
    fn joins() {
        let (old, new) = (Version::V4_5_4, Version::V4_5_5);
        for version in [old, new] {
            assert_eq!(join_with(version, &["/", "a", "b"]), "/a/b");
            assert_eq!(join_with(version, &["/a/", "b/", "c"]), "/a/b/c");
            assert_eq!(join_with(version, &["/", ":id", ""]), "/:id");
        }
        assert_eq!(join_with(old, &["/a", "/b", "c"]), "/b/c");
        assert_eq!(join_with(new, &["/a", "/b", "c"]), "/a/b/c");
        assert_eq!(join_with(old, &["/a", "item:id", "c"]), "item:id/c");
        assert_eq!(join_with(new, &["/a", "item:id", "c"]), "/a/item:id/c");
        assert_eq!(join_with(old, &["/a", "x:y/z", "/c"]), "x:y/c");
        assert_eq!(join_with(new, &["/a", "/"]), "/a");
    }

    #[test]
    fn constraints() {
        let (old, new) = (Version::V4_5_0, Version::V4_5_4);
        let names = |p: &str, v| parameter_names(p, v).join(" ");
        for version in [old, new] {
            assert_eq!(names("/", version), "");
            assert_eq!(names("/user/:id/book/:bookId", version), "id bookId");
            assert_eq!(names(r"/a/:x(\d+)/:y/:x", version), "x y");
            assert_eq!(names(r"/a/:x(a\)b)/:y", version), "x y");
            assert_eq!(names("/a/:x(/:y", version), "x y");
        }
        let pattern = "/user/:id((?:abc)+)/:b";
        assert_eq!(names(pattern, old), "id abc b");
        assert_eq!(names(pattern, new), "id b");
        assert_eq!(names("/a/:x([()])/:y", new), "x y");
        let normal = replace(pattern, new, |_, constraint| format!(":_{constraint}"));
        assert_eq!(normal, "/user/:_((?:abc)+)/:_");
    }
}
