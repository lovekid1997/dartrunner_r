//! `drr`: generates Dart code without `build_runner`.

mod log;

use std::path::{Path, PathBuf};
use std::process::ExitCode;

use anyhow::{Context, Result, bail};
use clap::{Args, Parser, Subcommand};
use drr_core::generator::{Generator, SHARED_EXTENSION};
use drr_core::output;
use drr_core::package::Package;
use drr_core::run::{Output, Progress};

use log::{Change, Level, Log, Summary};

#[derive(Parser)]
#[command(version, about)]
struct Cli {
    #[command(subcommand)]
    command: Command,
}

#[derive(Subcommand)]
enum Command {
    /// Generates the outputs and writes the files that changed.
    Build(Options),
    /// Generates the outputs and compares them with the files on disk.
    /// Writes nothing. Fails when a file differs.
    Check(Options),
}

#[derive(Args)]
struct Options {
    /// The package folder.
    #[arg(default_value = ".")]
    package: PathBuf,
    /// The Dart SDK folder. Default: the SDK of the Flutter version that the
    /// package is resolved with.
    #[arg(long)]
    sdk: Option<PathBuf>,
    /// Only outputs that match one of these globs (relative to the package).
    #[arg(long, value_delimiter = ',')]
    build_filter: Vec<String>,
    /// Write the outputs below this folder instead of the package.
    #[arg(long)]
    output: Option<PathBuf>,
    /// Do not use what earlier runs saved, and link all imported code. Slow.
    /// The outputs must be the same.
    #[arg(long)]
    no_cache: bool,
    /// Print all files that changed, and which took the longest.
    #[arg(short, long)]
    verbose: bool,
    /// Print only problems.
    #[arg(short, long, conflicts_with = "verbose")]
    quiet: bool,
}

fn main() -> ExitCode {
    let cli = Cli::parse();
    drr_core::run::hide_reported_panics();
    let result = match &cli.command {
        Command::Build(options) => run(options, false),
        Command::Check(options) => run(options, true),
    };
    match result {
        Ok(true) => ExitCode::SUCCESS,
        Ok(false) => ExitCode::FAILURE,
        Err(e) => {
            log::fatal(&format!("{e:#}"));
            ExitCode::FAILURE
        }
    }
}

/// The generators that run in this package.
fn generators(package: &Package) -> Result<Vec<Box<dyn Generator>>> {
    let all = [
        drr_freezed::load(package)?,
        drr_json::load(package)?,
        drr_retrofit::load(package)?,
        drr_riverpod::load(package)?,
        drr_mockito::load(package)?,
        drr_injectable::load(package)?,
        drr_auto_route::load(package)?,
        drr_envied::load(package)?,
        drr_go_router::load(package)?,
        drr_hive::load(package)?,
    ];
    let mut out: Vec<_> = all.into_iter().flatten().collect();
    for load in drr_hive_ce::LOAD {
        out.extend(load(package)?);
    }
    out.retain(|g| package.has_builder(&g.builder().key));
    if out.is_empty() && !drr_flutter_gen::is_used(package) {
        if let Some(version) = drr_auto_route::unsupported_version(package)? {
            bail!("auto_route_generator {version} is not supported: 9.0.0 to 10.7.0 are");
        }
        if let Some(version) = package.foreign_go_router() {
            bail!("go_router_builder {version} is not supported: 4.0.0 to 4.5.5 are");
        }
        bail!("this package uses none of the supported generators");
    }
    Ok(out)
}

/// Returns whether everything succeeded.
fn run(options: &Options, check: bool) -> Result<bool> {
    let package = Package::load(&options.package)?;
    let generators = generators(&package)?;
    let level = match (options.quiet, options.verbose) {
        (true, _) => Level::Quiet,
        (_, true) => Level::Verbose,
        _ => Level::Normal,
    };
    let log = Log::new(level, check, &title(&package));
    if let Some(version) = drr_auto_route::unsupported_version(&package)? {
        log.progress(&Progress::Warning(&format!(
            "the .gr.dart files are not generated: auto_route_generator {version} is not supported"
        )));
    }
    let assets = assets(&package, &log);
    if generators.is_empty() {
        return finish(&package, options, check, log, assets?);
    }
    let sdk = match &options.sdk {
        Some(folder) => {
            let is_sdk = |f: &PathBuf| f.join("lib/core/core.dart").exists();
            // Also the folder of a Flutter SDK.
            let mut folders = [folder.clone(), folder.join("bin/cache/dart-sdk")].into_iter();
            let sdk = folders.find(is_sdk);
            let sdk = sdk.with_context(|| format!("no Dart SDK at {}", folder.display()))?;
            drr_core::package::real_path(&sdk)?
        }
        None if !package.root.join(".dart_tool/package_config.json").exists() => {
            anyhow::bail!("no .dart_tool/package_config.json: run `dart pub get`")
        }
        None => package
            .flutter_dart_sdk()
            // Set by the pub.dev package: the SDK that runs it.
            .or_else(|| std::env::var_os("DRR_DART_SDK").map(PathBuf::from))
            .context("cannot find the Dart SDK of this package: pass --sdk")?,
    };
    let is_selected = selection(&package, options)?;
    let target = options.output.as_deref().unwrap_or(&package.root);
    let run_options = drr_core::run::Options {
        sdk: &sdk,
        target,
        is_selected: &is_selected,
        cache: cache_folder(&package.root).filter(|_| !options.no_cache),
        complete: options.no_cache,
        progress: &|p| log.progress(p),
    };
    // Other generators can see the classes of the assets.
    for (output, result) in assets.iter().flatten() {
        if let Ok(Some(content)) = result {
            let path = drr_core::package::from_os(&package.root.join(output));
            drr_core::session::show_part(&path, content.clone());
        }
    }
    let mut results = drr_core::run::run(&package, &generators, &run_options)?;
    results.extend(assets.unwrap_or_else(|e| vec![("flutter_gen".to_owned(), Err(e))]));
    finish(&package, options, check, log, results)
}

/// Which outputs `--build-filter` selects.
fn selection(package: &Package, options: &Options) -> Result<impl Fn(&str) -> bool + Sync> {
    let all = options.build_filter.is_empty();
    let filters = options
        .build_filter
        .iter()
        .filter_map(|f| build_filter(f, package).transpose())
        .collect::<Result<Vec<_>>>()?;
    Ok(move |output: &str| all || filters.iter().any(|f| f.is_match(output)))
}

/// The outputs of flutter_gen. An older version is no error: other files do not
/// depend on it, and drr did not run it before 1.3.0.
fn assets(package: &Package, log: &Log) -> Result<Vec<Output>> {
    if let Some(version) = drr_flutter_gen::unsupported_version(package) {
        log.progress(&Progress::Warning(&format!(
            "the files of flutter_gen are not generated: flutter_gen_runner {version} is not \
             supported"
        )));
        return Ok(Vec::new());
    }
    drr_flutter_gen::generate(package)
}

/// Writes or compares the [results]. Returns whether everything succeeded.
fn finish(
    package: &Package,
    options: &Options,
    check: bool,
    log: Log,
    results: Vec<Output>,
) -> Result<bool> {
    let is_selected = selection(package, options)?;
    let target = options.output.as_deref().unwrap_or(&package.root);
    let mut summary = Summary::default();
    let mut counts = [0; GENERATORS.len()];
    for (output, result) in results {
        if output.ends_with(".gen.dart") && !is_selected(&output) {
            continue;
        }
        let result = result.and_then(|content| {
            let Some(content) = content else {
                return remove(package, &target.join(&output), &output, check);
            };
            let change = apply(&target.join(&output), &content, check)?;
            // Only `.g.dart` files can have parts of several generators.
            let is_shared = output.ends_with(SHARED_EXTENSION);
            for (count, (_, name, mark)) in counts.iter_mut().zip(GENERATORS) {
                let has_section = |mark: &str| content.contains(&format!("\n// {mark}\n"));
                *count += usize::from(if mark.starts_with('.') {
                    output.ends_with(mark)
                } else {
                    // hive and hive_ce write sections with the same name.
                    is_shared
                        && package.locked_version(name).is_some()
                        && mark.split('|').any(has_section)
                });
            }
            Ok(Some(change))
        });
        match result {
            Err(e) => summary.failed.push((output, format!("{e:#}"))),
            Ok(None) => {}
            Ok(Some(change)) => summary.files.push((output, change)),
        }
    }
    let names = GENERATORS.iter().map(|g| g.0).zip(counts);
    summary.generators = names.filter(|g| g.1 > 0).collect();
    let is_ok =
        summary.failed.is_empty() && !(check && summary.files.iter().any(|f| f.1 != Change::Same));
    log.finish(&summary, &package.root.to_string_lossy());
    Ok(is_ok)
}

/// Removes the file at [path] of a library that has nothing to generate any
/// more, as the original.
fn remove(package: &Package, path: &Path, output: &str, check: bool) -> Result<Option<Change>> {
    let is_old = |text: String| drr_core::run::is_generated(package, output, &text);
    if !std::fs::read_to_string(path).is_ok_and(is_old) {
        return Ok(None);
    }
    if !check {
        std::fs::remove_file(path).with_context(|| format!("cannot remove {}", path.display()))?;
    }
    Ok(Some(Change::Removed))
}

/// Resolves the segments `.` and `..` of a path, as `Uri.parse`.
fn without_dots(path: &str) -> String {
    let mut out: Vec<&str> = Vec::new();
    for segment in path.split('/') {
        match segment {
            "." => {}
            ".." if out.last().is_some_and(|s| *s != "..") => {
                out.pop();
            }
            _ => out.push(segment),
        }
    }
    out.join("/")
}

/// `BuildFilter.fromArg`: a glob for paths, or a `package:` URI. `None` when it
/// is for other packages.
fn build_filter(filter: &str, package: &Package) -> Result<Option<regex::Regex>> {
    let Some(rest) = filter.strip_prefix("package:") else {
        return package.glob(&without_dots(filter)).map(Some);
    };
    let (name, path) = rest
        .split_once('/')
        .with_context(|| format!("--build-filter {filter}: no path"))?;
    if !package.glob(name)?.is_match(&package.name) {
        return Ok(None);
    }
    package
        .glob(&format!("lib/{}", without_dots(path)))
        .map(Some)
}

/// The name of each generator, its package, and how to know its code: the end
/// of the file name, or the header of its part of a file.
const GENERATORS: [(&str, &str, &str); 12] = [
    ("flutter_gen", "flutter_gen_runner", ".gen.dart"),
    ("freezed", "freezed", ".freezed.dart"),
    ("json", "json_serializable", "JsonSerializableGenerator"),
    ("retrofit", "retrofit_generator", "RetrofitGenerator"),
    ("riverpod", "riverpod_generator", "RiverpodGenerator"),
    ("mockito", "mockito", ".mocks.dart"),
    ("injectable", "injectable_generator", ".config.dart"),
    ("auto_route", "auto_route_generator", ".gr.dart"),
    ("envied", "envied_generator", "EnviedGenerator"),
    ("go_router", "go_router_builder", "GoRouterGenerator"),
    ("hive", "hive_generator", "TypeAdapterGenerator"),
    (
        "hive_ce",
        "hive_ce_generator",
        "TypeAdapterGenerator|AdaptersGenerator",
    ),
];

/// What runs, and for which package.
fn title(package: &Package) -> [String; 2] {
    let version = |(_, name, _): &(&str, &str, &str)| {
        Some(format!("{name} {}", package.locked_version(name)?))
    };
    let versions: Vec<String> = GENERATORS.iter().filter_map(version).collect();
    [
        format!("drr {} · {}", env!("CARGO_PKG_VERSION"), package.name),
        versions.join(" · "),
    ]
}

/// The folder for the cache of the package at [root], outside of the package.
/// `DRR_CACHE` replaces the folder for all packages.
fn cache_folder(root: &Path) -> Option<PathBuf> {
    let variable = |name: &str| std::env::var_os(name).filter(|v| !v.is_empty());
    let all = if let Some(folder) = variable("DRR_CACHE") {
        PathBuf::from(folder)
    } else if cfg!(target_os = "macos") {
        PathBuf::from(variable("HOME")?).join("Library/Caches/drr")
    } else if cfg!(windows) {
        PathBuf::from(variable("LOCALAPPDATA")?).join("drr")
    } else {
        PathBuf::from(variable("HOME")?).join(".cache/drr")
    };
    let id: String = (root.to_string_lossy().chars())
        .map(|c| if c.is_alphanumeric() { c } else { '_' })
        .collect();
    // The name of a folder has at most 255 bytes. The end says the most.
    let start = id.char_indices().rev().nth(49).map_or(0, |(i, _)| i);
    let id = &id[start..];
    // Two paths can have the same letters.
    let hash = drr_core::cache::hash(root.to_string_lossy().as_bytes());
    Some(all.join(format!("{id}_{hash}")))
}

/// Writes the file if it is different, unless this is only a [check].
fn apply(path: &Path, content: &str, check: bool) -> Result<Change> {
    let change = match std::fs::read(path) {
        Ok(old) if old == content.as_bytes() && !output::has_other_case(path) => {
            return Ok(Change::Same);
        }
        Ok(_) => Change::Changed,
        Err(_) if path.exists() => Change::Changed,
        Err(_) => Change::New,
    };
    if !check {
        output::write_if_changed(path, content)?;
    }
    Ok(change)
}

#[cfg(test)]
mod tests {
    use super::without_dots;

    #[test]
    fn dots() {
        for path in ["./lib/a/**", "lib/./a/**", "lib/../lib/a/**", "lib/a/**"] {
            assert_eq!(without_dots(path), "lib/a/**");
        }
        assert_eq!(without_dots("../x/**"), "../x/**");
    }
}
