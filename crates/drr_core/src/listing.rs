//! The order in which `build_runner` finds the files of a package.

use std::collections::HashMap;
use std::path::Path;

/// The place of each of [files] (relative to [root]) in a listing of their
/// top-level folders.
pub fn places<'f>(root: &Path, files: impl Iterator<Item = &'f str>) -> HashMap<String, usize> {
    let mut folders: Vec<&str> = files.map(|f| f.split('/').next().unwrap_or(f)).collect();
    folders.sort_unstable();
    folders.dedup();
    let mut out = HashMap::new();
    for folder in folders {
        list(&root.join(folder), folder, &mut out);
    }
    out
}

/// `Directory.list(recursive: true)`.
fn list(folder: &Path, name: &str, out: &mut HashMap<String, usize>) {
    for entry in std::fs::read_dir(folder).into_iter().flatten().flatten() {
        let name = format!("{name}/{}", entry.file_name().to_string_lossy());
        if entry.file_type().is_ok_and(|t| t.is_dir()) {
            list(&entry.path(), &name, out);
        } else {
            out.insert(name, out.len());
        }
    }
}
