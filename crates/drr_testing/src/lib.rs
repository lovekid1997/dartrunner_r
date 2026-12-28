//! Compares the output of generators with the files that the originals wrote
//! for the packages in `fixtures`, byte for byte.
//!
//! Needs a Dart SDK (`DRR_SDK`, or `dart` on `PATH`) and `dart pub get` in
//! the fixture packages.

use std::fs;
use std::path::{Path, PathBuf};

use anyhow::Result;
use drr_core::generator::Generator;
use drr_core::package::{Package, from_os, real_path};
use drr_core::run::{Options, Output, run};

/// The `load` function of a generator crate.
pub type Load = fn(&Package) -> Result<Option<Box<dyn Generator>>>;

pub fn sdk() -> PathBuf {
    if let Some(sdk) = std::env::var_os("DRR_SDK") {
        return sdk.into();
    }
    let path = std::env::var_os("PATH").expect("PATH is not set");
    std::env::split_paths(&path)
        .filter_map(|folder| {
            let name = if cfg!(windows) { "dart.exe" } else { "dart" };
            fs::canonicalize(folder.join(name)).ok()
        })
        .filter_map(|dart| Some(dart.parent()?.parent()?.to_path_buf()))
        .find(|sdk| sdk.join("lib/core/core.dart").exists())
        .expect("no Dart SDK: set DRR_SDK")
}

pub fn fixture(name: &str) -> PathBuf {
    let folder = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../fixtures");
    let path = folder.join(name);
    real_path(&path).unwrap_or_else(|e| panic!("{}: {e}", path.display()))
}

/// An empty package in [folder] with the dependencies of a fixture. Pass
/// `env!("CARGO_TARGET_TMPDIR")` joined with a name as [folder].
pub fn empty_copy(name: &str, folder: &Path) {
    let _ = fs::remove_dir_all(folder);
    fs::create_dir_all(folder.join("lib")).unwrap();
    fs::create_dir_all(folder.join(".dart_tool")).unwrap();
    for file in [
        "pubspec.yaml",
        "pubspec.lock",
        ".dart_tool/package_config.json",
    ] {
        fs::copy(fixture(name).join(file), folder.join(file)).unwrap();
    }
    // A path to a package next to the fixture.
    let config = folder.join(".dart_tool/package_config.json");
    let text = fs::read_to_string(&config).unwrap();
    let fixtures = format!(
        "\"rootUri\": \"file://{}/",
        from_os(&fixture("")).trim_end_matches('/')
    );
    let text = text.replace("\"rootUri\": \"../../", &fixtures);
    fs::write(&config, text).unwrap();
}

/// All outputs for [package], with the present outputs in [target]. Without
/// the freezed generator, freezed files on disk count as its output.
pub fn generate(
    package: &Path,
    target: &Path,
    load: &[Load],
) -> Vec<(String, Result<Option<String>>)> {
    generate_with(package, target, load, false)
}

/// [complete]: link all imported code, see [Options::complete].
fn generate_with(
    package: &Path,
    target: &Path,
    load: &[Load],
    complete: bool,
) -> Vec<(String, Result<Option<String>>)> {
    let package = Package::load(package).unwrap();
    let generators: Vec<_> = load
        .iter()
        .filter_map(|load| load(&package).unwrap())
        .collect();
    assert!(!generators.is_empty(), "no generator is in the lock");
    let sdk = sdk();
    let options = Options {
        sdk: &sdk,
        target,
        is_selected: &|_| true,
        cache: None,
        progress: &|_| {},
        complete,
    };
    run(&package, &generators, &options).unwrap()
}

/// The message of the error for [output].
pub fn error_of(results: &[(String, Result<Option<String>>)], output: &str) -> String {
    let result = results.iter().find(|r| r.0 == output);
    match result.map(|r| &r.1) {
        Some(Err(e)) => format!("{e:#}"),
        Some(Ok(_)) => panic!("{output} is not refused"),
        None => panic!("{output} is not an output"),
    }
}

/// Files where only line breaks may differ from the original.
pub type LineBreaks<'n> = &'n [&'n str];

/// Generates for the fixture [name] and compares all files with
/// [extension]. Both sides must have the same files.
pub fn compare(name: &str, extension: &str, load: &[Load], line_breaks: LineBreaks<'_>) {
    let (files, problems) = differences(&fixture(name), extension, load, line_breaks);
    assert!(files > 0, "no expected files in {name}");
    assert!(
        problems.is_empty(),
        "{} of {files} files:\n{}",
        problems.len(),
        problems.join("\n")
    );
}

/// As [compare], for a generator that changes its own inputs: from a copy of the
/// package at [folder] without the outputs. A file `x.in` is `x` before the first
/// run. Gives what is wrong.
pub fn differences_from_inputs(
    package: &Path,
    folder: &Path,
    extension: &str,
    load: &[Load],
) -> Vec<String> {
    let _ = fs::remove_dir_all(folder);
    copy_inputs(package, folder, extension);
    let results = generate(folder, folder, load);
    let (files, mut problems) = compare_files(package, extension, results, &[]);
    if files == 0 {
        problems.push("no expected files".to_owned());
    }
    problems
}

fn copy_inputs(from: &Path, to: &Path, extension: &str) {
    fs::create_dir_all(to).unwrap();
    for entry in fs::read_dir(from).unwrap() {
        let path = entry.unwrap().path();
        let name = path.file_name().unwrap().to_string_lossy().into_owned();
        if path.is_dir() {
            // The files of build_runner.
            if from.ends_with(".dart_tool") && name != "package_config_subset" {
                continue;
            }
            copy_inputs(&path, &to.join(name), extension);
        } else if let Some(output) = name.strip_suffix(".in") {
            fs::copy(&path, to.join(output)).unwrap();
        } else if !has_extension(&name, extension) {
            fs::copy(&path, to.join(name)).unwrap();
        }
    }
}

/// The main function of the example `check` of a generator crate, which
/// `tools/matrix.py` runs. Arguments: an extension, a package folder, then the
/// files where only line breaks may differ.
pub fn check(load: &[Load]) -> std::process::ExitCode {
    let mut arguments = std::env::args().skip(1);
    let extension = arguments.next().expect("an extension");
    let folder = arguments.next().expect("a package folder");
    let line_breaks: Vec<String> = arguments.collect();
    let line_breaks: Vec<&str> = line_breaks.iter().map(String::as_str).collect();
    let path = real_path(Path::new(&folder)).expect("a package folder");
    let (files, problems) = differences(&path, &extension, load, &line_breaks);
    println!("{files} files, {} problems: {folder}", problems.len());
    for problem in &problems {
        println!("  {problem}");
    }
    if files == 0 || !problems.is_empty() {
        return std::process::ExitCode::FAILURE;
    }
    std::process::ExitCode::SUCCESS
}

/// The number of expected files, and what is wrong.
fn differences(
    package: &Path,
    extension: &str,
    load: &[Load],
    line_breaks: LineBreaks<'_>,
) -> (usize, Vec<String>) {
    let mut problems = Vec::new();
    let results = generate(package, package, load);
    let complete = generate_with(package, package, load, true);
    for ((output, result), (_, complete)) in results.iter().zip(&complete) {
        if format!("{result:?}") != format!("{complete:?}") {
            problems.push(format!("{output}: differs when all code is linked"));
        }
    }
    if results.len() != complete.len() {
        problems.push("other outputs when all code is linked".to_owned());
    }
    let (files, others) = compare_files(package, extension, results, line_breaks);
    problems.extend(others);
    (files, problems)
}

/// As [compare], for a generator that runs once for a package. Gives what is
/// wrong.
pub fn differences_of(
    package: &Path,
    extension: &str,
    generate: fn(&Package) -> Result<Vec<Output>>,
) -> Vec<String> {
    let results = Package::load(package).and_then(|p| generate(&p));
    match results {
        Err(e) => vec![format!("{e:#}")],
        Ok(results) => match compare_files(package, extension, results, &[]) {
            (0, _) => vec!["no expected files".to_owned()],
            (_, problems) => problems,
        },
    }
}

fn compare_files(
    package: &Path,
    extension: &str,
    results: Vec<Output>,
    line_breaks: LineBreaks<'_>,
) -> (usize, Vec<String>) {
    let mut expected = Vec::new();
    for folder in ["lib", "test", "tool", "example"] {
        let folder = package.join(folder);
        if folder.is_dir() {
            collect(&folder, package, extension, &mut expected);
        }
    }
    let mut problems = Vec::new();
    let mut seen = Vec::new();
    for (output, result) in results {
        if !has_extension(&output, extension) {
            continue;
        }
        let actual = match result {
            Err(e) => {
                problems.push(format!("{output}: {e:#}"));
                seen.push(output);
                continue;
            }
            Ok(None) => continue,
            Ok(Some(actual)) => actual,
        };
        match fs::read_to_string(package.join(&output)) {
            Err(_) => problems.push(format!("{output}: the original wrote no file")),
            Ok(text) if text == actual => {}
            Ok(text) if line_breaks.contains(&output.as_str()) && same_code(&text, &actual) => {}
            Ok(text) => {
                let pairs = || text.lines().zip(actual.lines());
                let line = pairs().position(|(a, b)| a != b);
                let (a, b) = line.and_then(|l| pairs().nth(l)).unwrap_or_default();
                problems.push(format!(
                    "{output}:{}: differs\n  expected: {a}\n  actual:   {b}",
                    line.map_or(0, |l| l + 1)
                ));
            }
        }
        seen.push(output);
    }
    for path in &expected {
        if !seen.contains(path) {
            problems.push(format!("{path}: not generated"));
        }
    }
    (expected.len(), problems)
}

fn same_code(a: &str, b: &str) -> bool {
    let code = |text: &str| -> String { text.split_whitespace().collect() };
    code(a) == code(b)
}

/// [extensions] can be several, with commas.
fn has_extension(file: &str, extensions: &str) -> bool {
    extensions.split(',').any(|e| file.ends_with(e))
}

/// The files below [folder] that end with [extension], relative to [root].
fn collect(folder: &Path, root: &Path, extension: &str, out: &mut Vec<String>) {
    for entry in fs::read_dir(folder).unwrap() {
        let path = entry.unwrap().path();
        if path.is_dir() {
            collect(&path, root, extension, out);
        } else if has_extension(&path.to_string_lossy(), extension) {
            let relative = path.strip_prefix(root).unwrap();
            out.push(relative.to_string_lossy().replace('\\', "/"));
        }
    }
}

/// Changes the locked version of [name] in the package at [package].
pub fn lock_version(package: &Path, name: &str, version: &str) {
    let path = package.join("pubspec.lock");
    let lock = fs::read_to_string(&path).unwrap();
    let start = lock.find(&format!("\n  {name}:\n")).unwrap();
    let start = start + lock[start..].find("version: ").unwrap();
    let end = start + lock[start..].find('\n').unwrap();
    let lock = format!("{}version: \"{version}\"{}", &lock[..start], &lock[end..]);
    fs::write(&path, lock).unwrap();
}
