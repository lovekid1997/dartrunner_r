//! Behavior of the Dart core libraries that the generator depends on.

use std::sync::LazyLock;

use regex::Regex;

use crate::env_file::trim;

/// `int.tryParse`.
pub fn parse_int(text: &str) -> Option<i64> {
    let text = trim(text);
    let (negative, digits) = match text.as_bytes().first()? {
        b'-' => (true, &text[1..]),
        b'+' => (false, &text[1..]),
        _ => (false, text),
    };
    let hex = digits.strip_prefix("0x").or(digits.strip_prefix("0X"));
    if let Some(hex) = hex {
        if hex.is_empty() || !hex.bytes().all(|b| b.is_ascii_hexdigit()) {
            return None;
        }
        let value = u64::from_str_radix(hex, 16).ok()?;
        return match negative {
            // Without a sign, the value wraps.
            false => Some(value as i64),
            true => i64::try_from(-i128::from(value)).ok(),
        };
    }
    if digits.is_empty() || !digits.bytes().all(|b| b.is_ascii_digit()) {
        return None;
    }
    let value: i128 = digits
        .trim_start_matches('0')
        .parse()
        .or_else(|e| {
            // Only zeros.
            if digits.bytes().all(|b| b == b'0') {
                Ok(0)
            } else {
                Err(e)
            }
        })
        .ok()?;
    i64::try_from(if negative { -value } else { value }).ok()
}

/// `double.tryParse(text)?.toString()`.
pub fn parse_double(text: &str) -> Option<String> {
    if text.contains(['x', 'X']) {
        return None;
    }
    // This only checks the form: `-0` is an integer for `num`.
    let number = parse_num(text)?;
    let value = match number.as_str() {
        "NaN" => return Some(number),
        text if text.ends_with("Infinity") => return Some(number),
        _ => trim(text).parse().ok()?,
    };
    Some(double_to_string(value))
}

/// `num.tryParse(text)?.toString()`.
pub fn parse_num(text: &str) -> Option<String> {
    static DOUBLE: LazyLock<Regex> = LazyLock::new(|| {
        Regex::new(r"^[+-]?([0-9]+\.?[0-9]*|\.[0-9]+)([eE][+-]?[0-9]+)?$")
            .expect("the pattern is valid")
    });
    if let Some(value) = parse_int(text) {
        return Some(value.to_string());
    }
    let text = trim(text);
    match text.trim_start_matches(['+', '-']) {
        "NaN" if text.len() <= 4 => return Some("NaN".to_owned()),
        "Infinity" if text.len() <= 9 => {
            return Some(text.trim_start_matches('+').to_owned());
        }
        _ => {}
    }
    if !DOUBLE.is_match(text) {
        return None;
    }
    text.parse().ok().map(double_to_string)
}

/// `double.toString`.
pub fn double_to_string(value: f64) -> String {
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

/// Whether `Uri.tryParse` certainly accepts [text]. `false` means that this
/// port does not know.
pub fn is_uri(text: &str) -> bool {
    static URI: LazyLock<Regex> = LazyLock::new(|| {
        Regex::new(
            r"(?x)^(
              [a-zA-Z][a-zA-Z0-9+.\-]* : (//
                ([a-zA-Z0-9._~!$&'()*+,;=:\-]*@)? [a-zA-Z0-9._~\-]* (:[0-9]{0,5})?
                ([/?\#].*)?
              | [^/].* | /[^/].* | /? )
            | /([^/].*)? | [^:/?\#\[\]]*([/?\#].*)?
            )$",
        )
        .expect("the pattern is valid")
    });
    // `//host` without a scheme also has an authority.
    !text.starts_with("//") && URI.is_match(text)
}

/// `DateTime.tryParse(text) != null`.
pub fn is_date_time(text: &str) -> bool {
    static DATE: LazyLock<Regex> = LazyLock::new(|| {
        Regex::new(
            r"(?x)^([+-]?[0-9]{4,6})-?([0-9][0-9])-?([0-9][0-9])
              (?:[\ T]([0-9][0-9])(?::?([0-9][0-9])(?::?([0-9][0-9])(?:[.,]([0-9]+))?)?)?
              (\ ?[zZ]|\ ?([-+])([0-9][0-9])(?::?([0-9][0-9]))?)?)?$",
        )
        .expect("the pattern is valid")
    });
    DATE.is_match(text)
}

/// `constantCase` of recase 4.1.0.
pub fn constant_case(text: &str) -> String {
    let is_symbol = |c: char| matches!(c, ' ' | '.' | '/' | '_' | '\\' | '-');
    let is_all_caps = text.to_uppercase() == text;
    let mut words: Vec<String> = Vec::new();
    let mut word = String::new();
    let mut characters = text.chars().peekable();
    while let Some(c) = characters.next() {
        if is_symbol(c) {
            continue;
        }
        word.push(c);
        let is_end = characters
            .peek()
            .is_none_or(|&n| (n.is_ascii_uppercase() && !is_all_caps) || is_symbol(n));
        if is_end {
            words.push(std::mem::take(&mut word).to_uppercase());
        }
    }
    words.join("_")
}

/// `Random(seed)` of the Dart VM.
pub struct SeededRandom(u64);

impl SeededRandom {
    pub fn new(seed: i64) -> SeededRandom {
        // Thomas Wang's 64-bit mix.
        let mut n = seed as u64;
        n = (!n).wrapping_add(n << 21);
        n ^= n >> 24;
        n = n.wrapping_mul(265);
        n ^= n >> 14;
        n = n.wrapping_mul(21);
        n ^= n >> 28;
        n = n.wrapping_add(n << 31);
        let mut random = SeededRandom(if n == 0 { 0x5a17 } else { n });
        for _ in 0..4 {
            random.next_u32();
        }
        random
    }

    /// `nextInt(1 << 32)`.
    pub fn next_u32(&mut self) -> u32 {
        let (low, high) = (self.0 & 0xffff_ffff, self.0 >> 32);
        self.0 = 0xffff_da61 * low + high;
        self.0 as u32
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    // The expected values are the output of Dart 3.5.4.

    #[test]
    fn seeded_random() {
        for (seed, expected) in [
            (0, [1464685455, 1017419009, 3817575964, 3158328499]),
            (1, [709911204, 1094627187, 2500183295, 3710939259]),
            (42, [2895809587, 523363758, 376088004, 3372193885]),
            (-5, [3135565841, 1623854534, 1768466592, 3362399277]),
            (1 << 40, [4040855859, 1967270337, 2360973807, 985395733]),
        ] {
            let mut random = SeededRandom::new(seed);
            assert_eq!([(); 4].map(|()| random.next_u32()), expected, "{seed}");
        }
    }

    #[test]
    fn numbers() {
        for (text, expected) in [
            ("1.", Some("1.0")),
            (".5", Some("0.5")),
            ("1.e3", Some("1000.0")),
            ("+5", Some("5")),
            ("0x1F", Some("31")),
            ("-0x10", Some("-16")),
            ("0xFFFFFFFFFFFFFFFF", Some("-1")),
            ("0x1FFFFFFFFFFFFFFFF", None),
            ("-0x8000000000000001", None),
            ("9223372036854775807", Some("9223372036854775807")),
            ("9223372036854775808", Some("9223372036854776000.0")),
            ("-9223372036854775808", Some("-9223372036854775808")),
            ("1e21", Some("1e+21")),
            ("1e20", Some("100000000000000000000.0")),
            ("0.000001", Some("0.000001")),
            ("0.0000001", Some("1e-7")),
            ("1.5e-7", Some("1.5e-7")),
            ("NaN", Some("NaN")),
            ("-Infinity", Some("-Infinity")),
            ("-0", Some("0")),
            ("-0.0", Some("-0.0")),
            ("007", Some("7")),
            (" 3 ", Some("3")),
            ("1e400", Some("Infinity")),
            ("1.7976931348623157e308", Some("1.7976931348623157e+308")),
            ("100000000000000000000000", Some("1e+23")),
            ("1_000", None),
            ("", None),
            ("- 5", None),
            ("5e", None),
            ("inf", None),
            ("nan", None),
            ("1d", None),
        ] {
            assert_eq!(parse_num(text).as_deref(), expected, "{text}");
        }
    }

    #[test]
    fn uris() {
        for text in [
            "a:b",
            "%",
            "a/b:c",
            "",
            "foo bar",
            "http://u:p@h/",
            "http://h:/",
            "http://a_b/x?y#z",
            "https://example.com:8080",
        ] {
            assert!(is_uri(text), "{text}");
        }
        for text in ["::", "http://h:x/", "1a:b", "//h:x"] {
            assert!(!is_uri(text), "{text}");
        }
    }
}
