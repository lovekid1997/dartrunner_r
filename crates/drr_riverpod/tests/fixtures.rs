use std::fs;
use std::path::Path;

use drr_testing::{Load, compare, empty_copy, error_of, generate};

const LOAD: &[Load] = &[drr_json::load, drr_riverpod::load];

#[test]
fn riverpod_2_6() {
    compare("riverpod_2_6", ".g.dart", LOAD, &[]);
}

#[test]
fn riverpod_options() {
    compare("riverpod_options", ".g.dart", LOAD, &[]);
}

/// The original refuses all of these, except for the last.
#[test]
fn wrong_code() {
    let cases = [
        (
            "abstract class A extends _$A { int build() => 1; }",
            "concrete classes",
        ),
        ("class A extends _$A { int x() => 1; }", "No \"build\""),
        (
            "class A extends _$A { A(this.x); final int x; int build() => 1; }",
            "default constructor",
        ),
        (
            "class A extends _$A { A.named(); int build() => 1; }",
            "default constructor",
        ),
        ("F a(Ref ref) async => 1;", "Returning a typedef"),
        (
            "int a(Ref ref) { @riverpod int b(Ref ref) => 1; return 1; }",
            "a function in a function",
        ),
        (
            "int a(Ref ref) => 1;\nset b(int value) {}\n@riverpod\nset c(int value) {}",
            "setters",
        ),
        (
            "int a(Ref ref) => 1;\n@nothing\nint get b => 1;",
            "cannot resolve",
        ),
    ];
    let of_dependencies = [
        ("null", "only support list literals"),
        ("all", "only support list literals"),
        ("[f]", "Unsupported dependency"),
        ("[missing]", "Unsupported dependency"),
        // The value is a provider, but the name is not.
        ("[sameAsG]", "Unsupported dependency"),
    ];
    let package = Path::new(env!("CARGO_TARGET_TMPDIR")).join("riverpod_wrong");
    empty_copy("riverpod_2_6", &package);
    let mut expected = Vec::new();
    let mut add = |annotation: &str, code: &str, error: &'static str| {
        let name = format!("case_{}", expected.len());
        let text = format!(
            "import 'package:riverpod_annotation/riverpod_annotation.dart';\n\
             import 'package:riverpod/riverpod.dart';\n\
             part '{name}.g.dart';\ntypedef F = Future<int>;\n\
             const all = <Object>[f];\nconst sameAsG = g;\n\
             int f(Ref ref) => 1;\n@riverpod\nint g(Ref ref) => 1;\n{annotation}\n{code}\n"
        );
        fs::write(package.join(format!("lib/{name}.dart")), text).unwrap();
        expected.push((format!("lib/{name}.g.dart"), error));
    };
    for (code, error) in cases {
        add("@riverpod", code, error);
    }
    for (dependencies, error) in of_dependencies {
        let annotation = format!("@Riverpod(dependencies: {dependencies})");
        add(&annotation, "int a(Ref ref) => 1;", error);
    }
    add(
        "@nothing\n@riverpod",
        "int a(Ref ref) => 1;",
        "cannot evaluate",
    );
    let results = generate(&package, &package, LOAD);
    for (output, error) in expected {
        let found = error_of(&results, &output);
        assert!(found.contains(error), "{output}: {found}");
    }
}
