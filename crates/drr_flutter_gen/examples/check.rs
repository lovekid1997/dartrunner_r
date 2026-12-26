//! Compares the outputs for a package with its files, for `tools/matrix.py`.
//! Arguments: an extension, and a package folder.

fn main() -> std::process::ExitCode {
    let folder = std::env::args().nth(2).expect("a package folder");
    let problems = drr_testing::differences_of(
        std::path::Path::new(&folder),
        ".gen.dart",
        drr_flutter_gen::generate,
    );
    println!("{}", problems.join("\n"));
    std::process::ExitCode::from(u8::from(!problems.is_empty()))
}
