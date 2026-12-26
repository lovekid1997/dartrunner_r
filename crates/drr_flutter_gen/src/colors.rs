//! `colors.gen.dart`. Ported from `lib/generators/colors_generator.dart` and
//! `lib/utils/color.dart`, with the conversions of `package:color` 3.0.0.

use std::fmt::Write;

use anyhow::{Context, Result, bail};

use crate::naming::camel_case;

struct Color {
    name: String,
    hex: String,
    types: Vec<String>,
}

/// The statements for the colors in [files]: a path and the XML text.
pub fn statements(files: &[(String, String)]) -> Result<String> {
    let mut colors: Vec<Color> = Vec::new();
    for (path, text) in files {
        for color in read(text).with_context(|| path.clone())? {
            if !colors.iter().any(|c| c.name == color.name) {
                colors.push(color);
            }
        }
    }
    colors.sort_by(|a, b| a.name.encode_utf16().cmp(b.name.encode_utf16()));
    let mut out = String::new();
    for color in &colors {
        statement(color, &mut out).with_context(|| format!("the color `{}`", color.name))?;
    }
    Ok(out)
}

fn read(text: &str) -> Result<Vec<Color>> {
    let text = text.strip_prefix('\u{feff}').unwrap_or(text);
    let document = roxmltree::Document::parse(text).context("invalid XML")?;
    let elements = document.descendants().filter(|n| n.has_tag_name("color"));
    elements
        .map(|element| {
            let texts = element.descendants().filter(|n| n.is_text());
            let types = element.attribute("type").map(|t| t.split(' '));
            Ok(Color {
                name: element
                    .attribute("name")
                    .context("a color has no `name`")?
                    .to_owned(),
                hex: texts.filter_map(|n| n.text()).collect(),
                types: types.into_iter().flatten().map(str::to_owned).collect(),
            })
        })
        .collect()
}

fn statement(color: &Color, out: &mut String) -> Result<()> {
    let name = camel_case(&color.name)?;
    let has = |name: &str| color.types.iter().any(|t| t == name);
    let list = |swatch: &[(u32, String)]| {
        let comments: Vec<String> = swatch
            .iter()
            .map(|(k, v)| format!("///   {k}: {}", v.replacen("0x", "#", 1).to_uppercase()))
            .collect();
        let entries: Vec<String> = swatch
            .iter()
            .map(|(k, v)| format!("{k}: Color({v}),"))
            .collect();
        (comments.join("\n"), entries.join("\n"))
    };
    if has("material") {
        let swatch = swatch(Rgb::parse(&color.hex)?);
        let (comments, entries) = list(&swatch);
        let primary = &swatch[5].1;
        write!(
            out,
            "/// MaterialColor: \n{comments}\nstatic const MaterialColor {name} = MaterialColor(\n\
             {primary},\n<int, Color>{{\n{entries}\n}},\n);\n"
        )?;
    }
    if has("material-accent") {
        let swatch = accent_swatch(Rgb::parse(&color.hex)?);
        let (comments, entries) = list(&swatch);
        let primary = &swatch[1].1;
        write!(
            out,
            "/// MaterialAccentColor: \n{comments}\n\
             static const MaterialAccentColor {name}Accent = MaterialAccentColor(\n\
             {primary},\n<int, Color>{{\n{entries}\n}},\n);\n"
        )?;
    }
    if color.types.is_empty() {
        let hex = color.hex.to_uppercase().replacen('#', "", 1);
        let alpha = if hex.encode_utf16().count() == 6 {
            "FF"
        } else {
            ""
        };
        write!(
            out,
            "/// Color: {}\nstatic const Color {name} = Color(0x{alpha}{hex});\n",
            color.hex
        )?;
    }
    Ok(())
}

#[derive(Clone, Copy)]
struct Rgb([f64; 3]);

/// Hue in degrees, saturation and luminance in percent.
#[derive(Clone, Copy)]
struct Hsl([f64; 3]);

impl Rgb {
    /// `HexColor`. The last part has all digits that are left.
    fn parse(hex: &str) -> Result<Rgb> {
        let digits = hex.strip_prefix('#').unwrap_or(hex);
        if !digits.is_ascii() || digits.len() < 5 {
            bail!("`{hex}` is not a color");
        }
        let part = |text: &str| -> Result<f64> {
            let value = i64::from_str_radix(text, 16);
            Ok(value.with_context(|| format!("`{hex}` is not a color"))? as f64)
        };
        Ok(Rgb([
            part(&digits[..2])?,
            part(&digits[2..4])?,
            part(&digits[4..])?,
        ]))
    }

    fn squared(self) -> Rgb {
        Rgb(self.0.map(|v| (v * v / 255.0).floor()))
    }

    fn mix(self, other: Rgb, amount: u32) -> Rgb {
        let p = f64::from(amount) / 100.0;
        Rgb(std::array::from_fn(|i| {
            ((other.0[i] - self.0[i]) * p + self.0[i]).round()
        }))
    }

    fn text(self) -> String {
        let hex = self.0.map(|v| format!("{:02X}", v as i64));
        format!("0xFF{}", hex.concat())
    }

    fn hsl(self) -> Hsl {
        let [r, g, b] = self.0.map(|v| v / 255.0);
        let max = r.max(g).max(b);
        let min = r.min(g).min(b);
        let delta = max - min;
        let hue = if max == r {
            60.0 * ((g - b) / delta).rem_euclid(6.0)
        } else if max == g {
            60.0 * ((b - r) / delta + 2.0)
        } else {
            60.0 * ((r - g) / delta + 4.0)
        };
        let luminance = (max + min) / 2.0;
        let saturation = if delta == 0.0 {
            0.0
        } else {
            delta / (1.0 - (luminance * 2.0 - 1.0).abs())
        };
        let hue = if hue.is_finite() { hue } else { 0.0 };
        Hsl([hue, saturation * 100.0, luminance * 100.0])
    }
}

impl Hsl {
    /// `saturate` and `lighten`.
    fn more(self, saturation: f64, luminance: f64) -> Hsl {
        let [h, s, l] = self.0;
        Hsl([
            h,
            (s + saturation).clamp(0.0, 100.0),
            (l + luminance).clamp(0.0, 100.0),
        ])
    }

    fn rgb(self) -> Rgb {
        let [h, s, l] = self.0;
        let hue = (h / 360.0).rem_euclid(1.0);
        let (saturation, luminance) = (s / 100.0, l / 100.0);
        let rgb = if hue < 1.0 / 6.0 {
            [1.0, hue * 6.0, 0.0]
        } else if hue < 2.0 / 6.0 {
            [2.0 - hue * 6.0, 1.0, 0.0]
        } else if hue < 3.0 / 6.0 {
            [0.0, 1.0, hue * 6.0 - 2.0]
        } else if hue < 4.0 / 6.0 {
            [0.0, 4.0 - hue * 6.0, 1.0]
        } else if hue < 5.0 / 6.0 {
            [hue * 6.0 - 4.0, 0.0, 1.0]
        } else {
            [1.0, 0.0, 6.0 - hue * 6.0]
        };
        Rgb(rgb.map(|v: f64| {
            let v = v + (1.0 - saturation) * (0.5 - v);
            let v = if luminance < 0.5 {
                luminance * 2.0 * v
            } else {
                luminance * 2.0 * (1.0 - v) + 2.0 * v - 1.0
            };
            (v * 255.0).round()
        }))
    }
}

/// `swatchFromPrimaryHex`.
fn swatch(primary: Rgb) -> Vec<(u32, String)> {
    let light = Rgb([255.0; 3]);
    let dark = primary.squared();
    let light = [
        (50, 12),
        (100, 30),
        (200, 50),
        (300, 70),
        (400, 85),
        (500, 100),
    ]
    .map(|(key, amount)| (key, light.mix(primary, amount).text()));
    let dark = [(600, 87), (700, 70), (800, 54), (900, 25)]
        .map(|(key, amount)| (key, dark.mix(primary, amount).text()));
    light.into_iter().chain(dark).collect()
}

/// `accentSwatchFromPrimaryHex`.
fn accent_swatch(primary: Rgb) -> Vec<(u32, String)> {
    let Hsl([h, s, l]) = primary.hsl();
    let triad = Hsl([(h + 270.0).rem_euclid(360.0), s, l]).rgb();
    let base = primary.squared().mix(triad, 15).hsl();
    [
        (100, 80.0, 48.0),
        (200, 80.0, 36.0),
        (400, 100.0, 31.0),
        (700, 100.0, 28.0),
    ]
    .map(|(key, s, l)| (key, base.more(s, 0.0).more(0.0, l).rgb().text()))
    .into_iter()
    .collect()
}
