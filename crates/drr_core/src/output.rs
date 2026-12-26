//! Output files. Ported from source_gen 1.5.0: `lib/src/builder.dart`.

use std::fs;
use std::path::Path;
use std::sync::atomic::{AtomicUsize, Ordering};

use anyhow::{Context, Result, anyhow, bail};
pub use dartr_format::Release;
use dartr_format::{DartFormatter, FormatError, Version};
use serde_yaml_ng::{Mapping, Value};

use crate::package::Package;

/// The language version that generated code is parsed with. It is the last
/// version of the "short" style, which dart_style 2 always writes.
const FORMAT_VERSION: Version = Version::new(3, 6);

/// The comment that names the generator, then its output.
fn section(generator: &str, output: &str) -> String {
    let line = format!("// {}", "*".repeat(74));
    format!("{line}\n// {generator}\n{line}\n\n{}\n", output.trim())
}

/// [part_of] is the result of `element::part_of`.
fn part_of_directive(language_override: Option<(u32, u32)>, part_of: &str) -> String {
    let language = match language_override {
        Some((major, minor)) => format!("// @dart={major}.{minor}\n"),
        None => String::new(),
    };
    format!("{language}part of {part_of};\n")
}

/// The content of a `PartBuilder` output before formatting.
pub fn part_file(
    header: &str,
    language_override: Option<(u32, u32)>,
    part_of: &str,
    generator: &str,
    output: &str,
) -> String {
    format!(
        "{}\n\n{}\n{}",
        header.trim(),
        part_of_directive(language_override, part_of),
        section(generator, output),
    )
}

/// The `.g.part` file that a `SharedPartBuilder` with one generator writes.
pub fn shared_part(generator: &str, output: &str, release: Release) -> Result<String> {
    shared_parts(&[(generator, output)], release)
}

/// The `.g.part` file of a `SharedPartBuilder`: the generators that have
/// output, each with its output.
pub fn shared_parts(outputs: &[(&str, &str)], release: Release) -> Result<String> {
    let sections: Vec<String> = outputs.iter().map(|(g, o)| section(g, o)).collect();
    format(&sections.join("\n"), release)
}

/// The options of `source_gen:combining_builder`.
#[derive(Clone, Debug, Default)]
pub struct Combining {
    include_part_name: bool,
    ignore_for_file: Vec<String>,
    preamble: String,
}

impl Combining {
    pub fn from_yaml(options: &Mapping) -> Result<Combining> {
        let mut out = Combining::default();
        for (key, value) in options {
            match (key.as_str(), value) {
                (Some("include_part_name"), Value::Bool(b)) => out.include_part_name = *b,
                (Some("preamble"), Value::String(s)) => out.preamble = s.clone(),
                (Some("ignore_for_file"), Value::Sequence(items)) => {
                    for item in items {
                        let rule = item.as_str().context("`ignore_for_file` needs names")?;
                        // The original makes a set of them.
                        if !out.ignore_for_file.iter().any(|r| r == rule) {
                            out.ignore_for_file.push(rule.to_owned());
                        }
                    }
                }
                (Some("include_part_name" | "preamble" | "ignore_for_file"), Value::Null) => {}
                _ => bail!(
                    "build.yaml: this option of source_gen:combining_builder is not supported: `{}`",
                    crate::package::option_name(key)
                ),
            }
        }
        Ok(out)
    }
}

/// The `.g.dart` file that `CombiningBuilder` makes from `.g.part` files,
/// given as id and content. It is not formatted again. [base] is the name of
/// the library file without `.dart`.
pub fn combine(
    options: &Combining,
    language_override: Option<(u32, u32)>,
    part_of: &str,
    base: &str,
    parts: &[(&str, String)],
) -> String {
    let content = |(id, content): &(&str, String)| {
        let content = content.trim();
        if options.include_part_name {
            format!("// Part: {base}.{id}.g.part\n{content}")
        } else {
            content.to_owned()
        }
    };
    let parts: Vec<String> = parts.iter().map(content).collect();
    let language = match language_override {
        Some((major, minor)) => format!("// @dart={major}.{minor}\n"),
        None => String::new(),
    };
    let ignore = match options.ignore_for_file.as_slice() {
        [] => String::new(),
        rules => format!("\n// ignore_for_file: {}\n", rules.join(", ")),
    };
    let preamble = match options.preamble.as_str() {
        "" => String::new(),
        text => format!("\n{text}\n"),
    };
    format!(
        "// GENERATED CODE - DO NOT MODIFY BY HAND\n{language}{ignore}{preamble}\npart of {part_of};\n\n{}\n",
        parts.join("\n\n"),
    )
}

/// The line breaks of the locked dart_style.
pub fn release(package: &Package) -> Release {
    if package.is_older("dart_style", [2, 3, 0]) {
        Release::V2_2_0
    } else if package.is_older("dart_style", [2, 3, 2]) {
        Release::V2_3_0
    } else if package.is_older("dart_style", [2, 3, 3]) {
        Release::V2_3_2
    } else {
        Release::V2_3_3
    }
}

/// `DartFormatter.format` of dart_style 2.
pub fn format(source: &str, release: Release) -> Result<String> {
    let mut formatter = DartFormatter::new(FORMAT_VERSION);
    formatter.release = release;
    formatter.format(source, None).map_err(|e| match e {
        FormatError::Formatter(e) => {
            let first = e.errors.first();
            let message = first.map_or("unknown error", |e| e.message.as_str());
            let code = first.and_then(|e| line_at(source, e.offset));
            anyhow!(
                "the generated code does not parse: {message}: `{}`",
                code.unwrap_or_default().trim()
            )
        }
        e => anyhow!("cannot format the generated code: {e}"),
    })
}

/// The line of [source] at [offset] (UTF-16), shortened.
fn line_at(source: &str, offset: usize) -> Option<String> {
    let mut position = 0;
    for line in source.split_inclusive('\n') {
        position += line.encode_utf16().count();
        if position > offset {
            return Some(line.chars().take(200).collect());
        }
    }
    None
}

fn next_id() -> usize {
    static LAST: AtomicUsize = AtomicUsize::new(0);
    LAST.fetch_add(1, Ordering::Relaxed)
}

/// Whether the file at [path] has this name only for a file system that ignores
/// upper and lower case: `a.g.dart` after `a.dart` became `A.dart`.
pub fn has_other_case(path: &Path) -> bool {
    if !cfg!(target_os = "macos") {
        return false;
    }
    let real = fs::canonicalize(path).ok();
    let (Some(name), Some(real)) = (path.file_name(), real.as_deref().and_then(Path::file_name))
    else {
        return false;
    };
    // The name of the target of a link is another one.
    name != real && name.to_string_lossy().to_lowercase() == real.to_string_lossy().to_lowercase()
}

/// Writes [content] unless the file already has it. Readers never see a
/// partial file. Returns whether the file changed.
pub fn write_if_changed(path: &Path, content: &str) -> Result<bool> {
    let is_renamed = has_other_case(path);
    if !is_renamed && fs::read(path).is_ok_and(|old| old == content.as_bytes()) {
        return Ok(false);
    }
    let folder = path.parent().context("output has no parent folder")?;
    fs::create_dir_all(folder)?;
    if is_renamed {
        // A new file at an old name keeps the letters of the old one.
        fs::remove_file(path).with_context(|| format!("cannot remove {}", path.display()))?;
    }
    // Whole or not at all, and without a file in `lib/` when the run is killed.
    let tools = folder.ancestors().map(|f| f.join(".dart_tool"));
    let tools = tools.into_iter().find(|f| f.is_dir());
    let temporary = format!(".drr.{}.{}.tmp", std::process::id(), next_id());
    let write = |folder: &Path| {
        let temporary = folder.join(&temporary);
        let result = fs::write(&temporary, content).and_then(|()| fs::rename(&temporary, path));
        if result.is_err() {
            let _ = fs::remove_file(&temporary);
        }
        result
    };
    // `.dart_tool` can be on another disk.
    let is_done = tools.is_some_and(|f| write(&f).is_ok());
    if !is_done {
        write(folder).with_context(|| format!("cannot write {}", path.display()))?;
    }
    Ok(true)
}
