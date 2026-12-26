//! `hashCode` of the Dart VM. The original sorts by it and makes the prefixes
//! of imports from it.

pub const NULL: u32 = 2011;

/// `String.hashCode`.
pub fn string(text: &str) -> u32 {
    let mut hash = 0u32;
    for unit in text.encode_utf16() {
        hash = hash.wrapping_add(unit.into());
        hash = hash.wrapping_add(hash << 10);
        hash ^= hash >> 6;
    }
    hash = hash.wrapping_add(hash << 3);
    hash ^= hash >> 11;
    hash = hash.wrapping_add(hash << 15) & 0x3fff_ffff;
    hash.max(1)
}

pub fn optional(text: Option<&str>) -> u32 {
    text.map_or(NULL, string)
}

pub fn boolean(value: bool) -> u32 {
    if value { 1231 } else { 1237 }
}

/// `int.hashCode` since Dart 3.
pub fn integer(value: i64) -> u32 {
    let product = u128::from(value as u64) * 0x2d51;
    let hash = (product as u64) ^ ((product >> 64) as u64);
    ((hash ^ (hash >> 32)) & 0x3fff_ffff) as u32
}

const MASK: u32 = 0x7fff_ffff;

fn finish(hash: u32) -> u32 {
    let hash = hash.wrapping_add(hash << 3) & MASK;
    let hash = hash ^ (hash >> 11);
    hash.wrapping_add(hash << 15) & MASK
}

/// `ListEquality().hash`.
pub fn list(items: impl IntoIterator<Item = u32>) -> u32 {
    let mut hash = 0u32;
    for item in items {
        hash = hash.wrapping_add(item) & MASK;
        hash = hash.wrapping_add(hash << 10) & MASK;
        hash ^= hash >> 6;
    }
    finish(hash)
}

/// `SetEquality().hash`.
pub fn set(items: impl IntoIterator<Item = u32>) -> u32 {
    let sum = |hash: u32, item: u32| hash.wrapping_add(item) & MASK;
    finish(items.into_iter().fold(0, sum))
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Printed by Dart 3.5.
    #[test]
    fn hashes() {
        assert_eq!(string(""), 1);
        assert_eq!(string("a"), 170_824_770);
        assert_eq!(string("dart:core"), 915_557_746);
        assert_eq!(string("é中😀"), 15_908_013);
        let values = [0, 1, 2, 100, -1, -5, 1231, 1 << 40, -(1 << 40)];
        let hashes = [
            0,
            11601,
            23202,
            1_160_100,
            0,
            53188,
            14_280_831,
            2_969_856,
            1_070_760_528,
        ];
        assert_eq!(values.map(integer), hashes);
    }
}
