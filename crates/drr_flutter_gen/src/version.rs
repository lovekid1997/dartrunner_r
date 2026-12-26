//! Version constraints, as far as flutter_gen looks at them. Ported from
//! `package:pub_semver`.

/// Major, minor and patch, and whether it is a release: `3.7.0-1` is before
/// `3.7.0`, and `3.7.0-0` before all others.
pub type Version = ([u64; 3], bool);

pub fn parse(text: &str) -> Option<Version> {
    let text = text.split('+').next()?;
    let (numbers, pre) = match text.split_once('-') {
        Some((numbers, pre)) => (numbers, Some(pre)),
        None => (text, None),
    };
    let mut parts = numbers.split('.');
    let mut number = || -> Option<u64> {
        let part = parts.next()?;
        let is_number = !part.is_empty() && part.bytes().all(|b| b.is_ascii_digit());
        is_number.then(|| part.parse().ok())?
    };
    let version = [number()?, number()?, number()?];
    if parts.next().is_some() || pre.is_some_and(str::is_empty) {
        return None;
    }
    Some((version, pre.is_none()))
}

/// The lowest version and the end of a constraint, both `None` without one.
/// The end is without the version itself, except when it is included.
#[derive(Clone, Copy, Debug, Default, PartialEq)]
pub struct Range {
    pub min: Option<Version>,
    pub max: Option<Version>,
    pub includes_max: bool,
}

/// `VersionConstraint.parse`.
pub fn range(text: &str) -> Option<Range> {
    let text = text.trim();
    let mut out = Range::default();
    if text == "any" {
        return Some(out);
    }
    if let Some(version) = text.strip_prefix('^') {
        let (min, is_release) = parse(version.trim())?;
        let next = match min {
            [0, minor, _] => [0, minor + 1, 0],
            [major, ..] => [major + 1, 0, 0],
        };
        out.min = Some((min, is_release));
        out.max = Some((next, false));
        return Some(out);
    }
    let mut rest = text;
    while !rest.is_empty() {
        let operator = ["<=", ">=", "<", ">"]
            .into_iter()
            .find(|o| rest.starts_with(o));
        rest = rest[operator.map_or(0, str::len)..].trim_start();
        let end = rest.find([' ', '<', '>', '\t', '\n']).unwrap_or(rest.len());
        let version = parse(&rest[..end])?;
        rest = rest[end..].trim_start();
        match operator {
            Some("<") => out.max = Some((version.0, false)),
            Some("<=") => (out.max, out.includes_max) = (Some(version), true),
            Some(_) => out.min = Some(version),
            None => {
                (out.min, out.max, out.includes_max) = (Some(version), Some(version), true);
            }
        }
    }
    (!text.is_empty()).then_some(out)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn ranges() {
        let of = |text| range(text).unwrap();
        assert_eq!(of("any"), Range::default());
        assert_eq!(of("^3.5.0").min, Some(([3, 5, 0], true)));
        assert_eq!(of("^0.13.2").max, Some(([0, 14, 0], false)));
        assert_eq!(of(">=3.0.0 <4.0.0"), of("^3.0.0"));
        assert_eq!(of(">=3.7.0-0").min, Some(([3, 7, 0], false)));
        assert!(range("3.x").is_none());
    }
}
