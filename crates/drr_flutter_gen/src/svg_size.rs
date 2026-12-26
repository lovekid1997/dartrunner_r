//! The size of an SVG file. Ported from `_parseViewBox` of
//! vector_graphics_compiler, which reads the whole file: when it fails on
//! something else in the file, such as a wrong path, it gives no size.

use anyhow::{Context, Result, bail};

/// Width and height, `None` when the original finds no size.
pub fn size(text: &str) -> Result<Option<(f64, f64)>> {
    let text = text.strip_prefix('\u{feff}').unwrap_or(text);
    let options = roxmltree::ParsingOptions {
        allow_dtd: true,
        ..Default::default()
    };
    // The original reads some files that are not valid XML.
    let document = roxmltree::Document::parse_with_options(text, options)
        .context("`parse_metadata` needs valid XML")?;
    let root = document.root_element();
    if root.tag_name().name() != "svg" {
        return Ok(None);
    }
    let attribute = |name| root.attribute(name).unwrap_or_default();
    let [view_box, width, height] = ["viewBox", "width", "height"].map(attribute);
    if view_box.is_empty() {
        if attribute("style").contains("width") || attribute("style").contains("height") {
            bail!("a size in the `style` of an SVG file without `viewBox` is not supported");
        }
        if width.is_empty() && height.is_empty() {
            return Ok(None);
        }
        return Ok(Some((length(width)?, length(height)?)));
    }
    let parts: Vec<&str> = view_box
        .split([' ', ','])
        .enumerate()
        // Several separators are one, but there can be an empty first part.
        .filter(|(i, part)| *i == 0 || !part.is_empty())
        .map(|p| p.1)
        .collect();
    let numbers: Option<Vec<f64>> = parts.iter().take(4).map(|p| number(p)).collect();
    Ok(match numbers.as_deref() {
        Some(&[_, _, width, height]) => Some((width, height)),
        _ => None,
    })
}

/// `_parseRawWidthHeight`.
fn length(text: &str) -> Result<f64> {
    if text.is_empty() || text == "100%" {
        return Ok(f64::INFINITY);
    }
    if text.contains('%') {
        bail!("the size `{text}` of an SVG file without `viewBox` is not supported");
    }
    let unit = if text.contains("pt") {
        96.0 / 72.0
    } else if text.contains("em") {
        14.0
    } else if text.contains("ex") {
        7.0
    } else {
        1.0
    };
    Ok(number(text).map_or(f64::INFINITY, |n| n * unit))
}

/// `parseDouble`: `double.parse` without the unit.
fn number(text: &str) -> Option<f64> {
    let mut text = text.to_owned();
    for unit in ["rem", "em", "ex", "px", "pt", "%"] {
        text = text.replacen(unit, "", 1);
    }
    let text = text.trim();
    // Rust also reads `inf` and others.
    let is_number = |c: char| c.is_ascii_digit() || "+-.eE".contains(c);
    if !text.chars().all(is_number) || text.ends_with('.') {
        return None;
    }
    text.parse().ok()
}

#[cfg(test)]
mod tests {
    use super::size;

    #[test]
    fn sizes() {
        let of = |attributes: &str| size(&format!("<svg {attributes}/>")).unwrap();
        assert_eq!(of("viewBox='0 0 24 12.5'"), Some((24.0, 12.5)));
        assert_eq!(of("viewBox='0, 0,24 , 12' width='1'"), Some((24.0, 12.0)));
        assert_eq!(of("viewBox='0 0 24'"), None);
        assert_eq!(of("width='2em' height='3px'"), Some((28.0, 3.0)));
        assert_eq!(of("width='100%'"), Some((f64::INFINITY, f64::INFINITY)));
        assert_eq!(of(""), None);
        assert!(size("<svg width='50%'/>").is_err());
    }
}
