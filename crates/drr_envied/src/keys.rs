//! The random keys of obfuscated values.

use std::collections::VecDeque;
use std::sync::LazyLock;

use anyhow::{Result, anyhow};
use regex::Regex;

use crate::dart::SeededRandom;

/// Where the keys come from when the annotation has no `randomSeed`.
pub enum Keys {
    /// The operating system.
    Secure,
    /// The keys of a generated file, by field, in the order of the file.
    Existing(VecDeque<(String, Vec<u32>)>),
}

impl Keys {
    /// Reads the keys of the generated file [source].
    pub fn existing(source: &str) -> Keys {
        static KEY: LazyLock<Regex> = LazyLock::new(|| {
            Regex::new(
                r"_enviedkey([\w$]+)\s*=\s*(?:(?:<int>)?\[([0-9,\s]*)\]|([0-9]+|true|false));",
            )
            .expect("the pattern is valid")
        });
        let keys = KEY.captures_iter(source).map(|c| {
            let values = c.get(2).or(c.get(3)).map_or("", |m| m.as_str());
            let values = values
                .split(',')
                .map(str::trim)
                .filter(|v| !v.is_empty())
                // `nextBool` is true for an even number.
                .map(|v| match v {
                    "true" => 0,
                    "false" => 1,
                    // A number that does not fit gives another file, which
                    // is then replaced.
                    v => v.parse().unwrap_or_default(),
                })
                .collect();
            (c[1].to_owned(), values)
        });
        Keys::Existing(keys.collect())
    }

    /// [count] keys for [field]. `None`: the existing file has no such keys.
    pub fn take(
        &mut self,
        field: &str,
        count: usize,
        seed: Option<i64>,
    ) -> Result<Option<Vec<u32>>> {
        let existing = match self {
            Keys::Secure => None,
            Keys::Existing(keys) => match keys.pop_front() {
                Some((name, values)) if name == field && values.len() == count => Some(values),
                _ => return Ok(None),
            },
        };
        if let Some(seed) = seed {
            let mut random = SeededRandom::new(seed);
            return Ok(Some((0..count).map(|_| random.next_u32()).collect()));
        }
        if existing.is_some() {
            return Ok(existing);
        }
        let mut bytes = vec![0; count * 4];
        getrandom::fill(&mut bytes).map_err(|e| anyhow!("no secure random numbers: {e}"))?;
        let keys = bytes.as_chunks::<4>().0.iter();
        let keys = keys.map(|&b| u32::from_ne_bytes(b));
        Ok(Some(keys.collect()))
    }
}
