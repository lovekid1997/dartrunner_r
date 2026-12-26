//! The order of dependencies that the original does not put in order.
//!
//! It sorts by a hash that is the same for all dependencies without parameters,
//! and the rest is the order in which `build_runner` found the files: that of
//! the file system, and for a later build that of the first one. So the order
//! of the present file counts here, and that of the file system without one.

use std::collections::HashMap;
use std::path::Path;
use std::sync::LazyLock;

use regex::Regex;

use crate::config::Dep;
use crate::emit::relative_import;
use crate::model::Module;
use crate::types::Type;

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

static IMPORT: LazyLock<Regex> =
    LazyLock::new(|| Regex::new(r"(?m)^import\s+'([^']+)'\s+as\s+(\w+);").unwrap());
static REGISTRATION: LazyLock<Regex> =
    LazyLock::new(|| Regex::new(r"\bgh\s*\.\s*(?:factory|lazySingleton|singleton)\w*<").unwrap());

/// Sorts [all] as in the file [text], which belongs to the library [target]. What is not there comes last.
pub fn sort_as(text: &str, target: &str, all: &mut [Dep]) {
    let imports: HashMap<&str, &str> = (IMPORT.captures_iter(text))
        .filter_map(|c| Some((c.get(1)?.as_str(), c.get(2)?.as_str())))
        .collect();
    let starts: Vec<usize> = REGISTRATION.find_iter(text).map(|m| m.end()).collect();
    let ends = starts.iter().skip(1).copied().chain([text.len()]);
    let code: Vec<String> = (starts.iter().zip(ends))
        .map(|(&start, end)| text[start..end].split_whitespace().collect())
        .collect();
    let reference = |ty: &Type| {
        let import = ty.import.as_deref();
        match import {
            None => Some(ty.name.clone()),
            Some(import) => {
                // A record in the same file can have the absolute one too.
                let relative = relative_import(import, target);
                let prefix = imports
                    .get(relative.as_str())
                    .or_else(|| imports.get(import));
                Some(format!("{}.{}", *prefix?, ty.name))
            }
        }
    };
    let mut is_used = vec![false; code.len()];
    let mut place = |dep: &Dep| {
        let ty = reference(&dep.ty)?;
        let value = match &dep.module {
            Some(Module { initializer, .. }) => format!(".{initializer}"),
            None => reference(&dep.implementation)?,
        };
        let name = dep.instance_name.as_ref();
        let name = name.map(|n| format!("instanceName:{}", drr_core::emit::string(n)));
        let is_it = |code: &str| {
            let rest = code.strip_prefix(&ty);
            let is_type = rest.is_some_and(|r| r.starts_with(['<', '>', '?', ',']));
            let environments = dep.environments.iter();
            is_type && code.contains(&value) && name.as_ref().is_none_or(|n| code.contains(n)) && {
                environments
            }
            .all(|e| code.contains(&format!("_{e}")))
        };
        let at = (0..code.len()).find(|&i| !is_used[i] && is_it(&code[i]))?;
        is_used[at] = true;
        Some(at)
    };
    let places: Vec<usize> = all.iter().map(|d| place(d).unwrap_or(usize::MAX)).collect();
    let mut order: Vec<usize> = (0..all.len()).collect();
    order.sort_by_key(|&i| places[i]);
    let sorted: Vec<Dep> = order.into_iter().map(|i| all[i].clone()).collect();
    all.clone_from_slice(&sorted);
}
