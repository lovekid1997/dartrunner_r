//! The size of an image. Ported from image_size_getter 2.4: only what it
//! reads, so a wrong file can have a size too.

/// Width and height, `None` when the original finds no size.
pub fn size(data: &[u8]) -> Option<(f64, f64)> {
    let (width, height) = if data.starts_with(b"GIF87a") || data.starts_with(b"GIF89a") {
        data.ends_with(b"\x3b").then_some(())?;
        (little(data, 6..8)?, little(data, 8..10)?)
    } else if data.starts_with(b"\xff\xd8") {
        jpeg(data)?
    } else if data.starts_with(b"BM") {
        (little(data, 0x12..0x16)?, little(data, 0x16..0x1a)?)
    } else if data.starts_with(b"\x89PNG\r\n\x1a\n") {
        data.ends_with(b"\0\0\0\0IEND\xaeB`\x82").then_some(())?;
        (big(data, 0x10..0x14)?, big(data, 0x14..0x18)?)
    } else if data.starts_with(b"RIFF") && data.get(8..12) == Some(b"WEBP") {
        webp(data)?
    } else {
        return None;
    };
    Some((width as f64, height as f64))
}

fn big(data: &[u8], range: std::ops::Range<usize>) -> Option<u64> {
    let bytes = data.get(range)?.iter();
    Some(bytes.fold(0, |n, b| n << 8 | u64::from(*b)))
}

fn little(data: &[u8], range: std::ops::Range<usize>) -> Option<u64> {
    let bytes = data.get(range)?.iter().rev();
    Some(bytes.fold(0, |n, b| n << 8 | u64::from(*b)))
}

fn jpeg(data: &[u8]) -> Option<(u64, u64)> {
    let mut start = 2;
    loop {
        if *data.get(start)? != 0xff {
            return None;
        }
        let length = big(data, start + 2..start + 4)? as usize + 2;
        if matches!(data[start + 1], 0xc0 | 0xc2) {
            let width = big(data, start + 7..start + 9)?;
            return Some((width, big(data, start + 5..start + 7)?));
        }
        start += length;
    }
}

fn webp(data: &[u8]) -> Option<(u64, u64)> {
    match data.get(12..16)? {
        // It only reads two of the three bytes of the height.
        b"VP8X" => Some((little(data, 0x18..0x1b)? + 1, little(data, 0x1b..0x1d)? + 1)),
        b"VP8L" => {
            let bits = little(data, 0x15..0x19)?;
            Some(((bits & 0x3fff) + 1, (bits >> 14 & 0x3fff) + 1))
        }
        _ => Some((little(data, 0x1a..0x1c)?, little(data, 0x1c..0x1e)?)),
    }
}
