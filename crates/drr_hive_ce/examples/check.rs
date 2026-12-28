use std::path::Path;
use std::process::ExitCode;

use drr_testing::{Load, check, differences_from_inputs};

/// Twice: from the inputs, and with the schemas of the original. Those must not
/// change again.
fn main() -> ExitCode {
    let mut load: Vec<Load> = vec![drr_freezed::load, drr_json::load];
    load.extend(drr_hive_ce::LOAD);
    let mut arguments = std::env::args().skip(1);
    let extension = arguments.next().expect("an extension");
    let package = arguments.next().expect("a package folder");
    let copy = format!("{package}-inputs");
    let package = drr_core::package::real_path(Path::new(&package)).expect("a package folder");
    let problems = differences_from_inputs(&package, Path::new(&copy), &extension, &load);
    std::fs::remove_dir_all(&copy).expect("the copy is there");
    for problem in &problems {
        println!("  from the inputs: {problem}");
    }
    match check(&load) {
        ExitCode::SUCCESS if problems.is_empty() => ExitCode::SUCCESS,
        _ => ExitCode::FAILURE,
    }
}
