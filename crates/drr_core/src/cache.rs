//! What `drr` keeps between runs: the [Index] and the outputs, each with a
//! key made of everything that it depends on.

use std::collections::HashMap;
use std::path::{Path, PathBuf};
use std::sync::Mutex;

use dartr_driver::cache_store::{
    ByteReader, ByteWriter, Hash128, content_hash_bytes, executable_fingerprint, unwrap_payload,
    wrap_payload,
};

use crate::index::Index;

/// What a generator wrote for one library.
#[derive(Clone, Debug, PartialEq)]
pub struct Saved {
    /// `None`: nothing to generate.
    pub content: Option<String>,
    pub language_override: Option<(u32, u32)>,
    pub part_of: String,
}

pub struct Cache {
    folder: Option<PathBuf>,
    salt: Hash128,
    pub index: Index,
    outputs: HashMap<String, (Hash128, Saved)>,
    new: Mutex<HashMap<String, (Hash128, Saved)>>,
}

impl Cache {
    /// Without a [folder], nothing is read or saved. [environment]: what all
    /// outputs depend on.
    pub fn open(folder: Option<PathBuf>, environment: &[Vec<u8>]) -> Cache {
        let mut all = ByteWriter::new();
        all.write_hash128(&executable_fingerprint());
        for part in environment {
            all.write_bytes(part);
        }
        // The index does not depend on the environment.
        let index = match &folder {
            Some(folder) => Index::load(&folder.join("index"), &executable_fingerprint()),
            None => Index::default(),
        };
        let salt = content_hash_bytes(all.as_slice());
        let outputs = folder.as_ref().and_then(|folder| {
            let bytes = std::fs::read(folder.join("outputs")).ok()?;
            decode(unwrap_payload(&bytes, &salt)?)
        });
        Cache {
            folder,
            salt,
            index,
            outputs: outputs.unwrap_or_default(),
            new: Mutex::default(),
        }
    }

    /// The saved result with this name and key, also of this run.
    pub fn get(&self, name: &str, key: &Hash128) -> Option<Saved> {
        let is_same = |(saved, result): &(Hash128, Saved)| (saved == key).then(|| result.clone());
        (self.outputs.get(name).and_then(is_same))
            .or_else(|| self.new.lock().unwrap().get(name).and_then(is_same))
    }

    pub fn put(&self, name: String, key: Hash128, result: Saved) {
        self.new.lock().unwrap().insert(name, (key, result));
    }

    /// Saves for the next run. A problem here only makes that run slower.
    pub fn save(&mut self) {
        let Some(folder) = &self.folder else {
            return;
        };
        let _ = self
            .index
            .save(&folder.join("index"), &executable_fingerprint());
        let new = std::mem::take(self.new.get_mut().unwrap());
        if !new.is_empty() {
            self.outputs.extend(new);
            let _ = write(&folder.join("outputs"), &self.salt, &encode(&self.outputs));
        }
    }
}

/// A short text for [bytes].
pub fn hash(bytes: &[u8]) -> String {
    let hash = content_hash_bytes(bytes);
    hash[..4].iter().map(|b| format!("{b:02x}")).collect()
}

/// Replaces the file at [path], so that another run never reads half of it.
pub(crate) fn write(path: &Path, salt: &Hash128, payload: &[u8]) -> std::io::Result<()> {
    if let Some(folder) = path.parent() {
        std::fs::create_dir_all(folder)?;
    }
    let temporary = path.with_extension(std::process::id().to_string());
    let result = std::fs::write(&temporary, wrap_payload(payload, salt))
        .and_then(|()| std::fs::rename(&temporary, path));
    if result.is_err() {
        let _ = std::fs::remove_file(&temporary);
    }
    result
}

fn encode(outputs: &HashMap<String, (Hash128, Saved)>) -> Vec<u8> {
    let mut out = ByteWriter::new();
    out.write_u32(outputs.len() as u32);
    for (name, (key, saved)) in outputs {
        out.write_str(name);
        out.write_hash128(key);
        out.write_opt_str(saved.content.as_deref());
        out.write_opt_u32(saved.language_override.map(|v| v.0));
        out.write_opt_u32(saved.language_override.map(|v| v.1));
        out.write_str(&saved.part_of);
    }
    out.into_bytes()
}

fn decode(bytes: &[u8]) -> Option<HashMap<String, (Hash128, Saved)>> {
    let mut input = ByteReader::new(bytes);
    let mut out = HashMap::new();
    for _ in 0..input.read_u32()? {
        let name = input.read_string()?;
        let key = input.read_hash128()?;
        let content = input.read_opt_string()?;
        let (major, minor) = (input.read_opt_u32()?, input.read_opt_u32()?);
        let saved = Saved {
            content,
            language_override: major.zip(minor),
            part_of: input.read_string()?,
        };
        out.insert(name, (key, saved));
    }
    Some(out)
}
