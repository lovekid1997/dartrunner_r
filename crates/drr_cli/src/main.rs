//! `drr`: generates Dart code without `build_runner`.

use std::path::{Path, PathBuf};
use std::process::ExitCode;
use std::time::Instant;

use anyhow::{Context, Result, bail};
use clap::{Args, Parser, Subcommand};
use drr_core::generator::Generator;
use drr_core::output;
use drr_core::package::Package;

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
    #[arg(long)]
    build_filter: Vec<String>,
    /// Write the outputs below this folder instead of the package.
    #[arg(long)]
    output: Option<PathBuf>,
    /// Do not use what earlier runs saved, and link all imported code. Slow.
    /// The outputs must be the same.
    #[arg(long)]
    no_cache: bool,
}

fn main() -> ExitCode {
    let cli = Cli::parse();
    let result = match &cli.command {
        Command::Build(options) => run(options, false),
        Command::Check(options) => run(options, true),
    };
    match result {
        Ok(true) => ExitCode::SUCCESS,
        Ok(false) => ExitCode::FAILURE,
        Err(e) => {
            eprintln!("error: {e:#}");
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
        drr_envied::load(package)?,
    ];
    let out: Vec<_> = all.into_iter().flatten().collect();
    if out.is_empty() {
        bail!("this package uses none of the supported generators");
    }
    Ok(out)
}

/// Returns whether everything succeeded.
fn run(options: &Options, check: bool) -> Result<bool> {
    let start = Instant::now();
    let package = Package::load(&options.package)?;
    let generators = generators(&package)?;
    let sdk = match &options.sdk {
        Some(sdk) => std::fs::canonicalize(sdk)
            .with_context(|| format!("no Dart SDK at {}", sdk.display()))?,
        None => package
            .flutter_dart_sdk()
            // Set by the pub.dev package: the SDK that runs it.
            .or_else(|| std::env::var_os("DRR_DART_SDK").map(PathBuf::from))
            .context("cannot find the Dart SDK of this package: pass --sdk")?,
    };
    let filters = options
        .build_filter
        .iter()
        .map(|f| drr_core::glob::compile(f))
        .collect::<Result<Vec<_>>>()?;
    let is_selected =
        |output: &str| filters.is_empty() || filters.iter().any(|f| f.is_match(output));
    let target = options.output.as_deref().unwrap_or(&package.root);
    let run_options = drr_core::run::Options {
        sdk: &sdk,
        target,
        is_selected: &is_selected,
        cache: cache_folder(&package.root).filter(|_| !options.no_cache),
        complete: options.no_cache,
    };
    let results = drr_core::run::run(&package, &generators, &run_options)?;

    let (mut generated, mut changed, mut failed) = (0, 0, 0);
    for (output, result) in results {
        match result {
            Err(e) => {
                failed += 1;
                eprintln!("error: {output}: {e:#}");
            }
            Ok(None) => {}
            Ok(Some(content)) => {
                generated += 1;
                match apply(&target.join(&output), &content, check) {
                    Ok(false) => {}
                    Ok(true) => {
                        changed += 1;
                        if check {
                            eprintln!("differs: {output}");
                        }
                    }
                    // The other files can still be written.
                    Err(e) => {
                        failed += 1;
                        eprintln!("error: {output}: {e:#}");
                    }
                }
            }
        }
    }
    let verb = if check { "differ" } else { "written" };
    println!(
        "{generated} outputs, {changed} {verb}, {failed} failed in {:.2}s",
        start.elapsed().as_secs_f64()
    );
    Ok(failed == 0 && !(check && changed > 0))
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

/// Returns whether the file on disk is (or was) different.
fn apply(path: &Path, content: &str, check: bool) -> Result<bool> {
    if check {
        return Ok(!std::fs::read(path).is_ok_and(|old| old == content.as_bytes()));
    }
    output::write_if_changed(path, content)
}
