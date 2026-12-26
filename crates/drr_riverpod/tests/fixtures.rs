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

#[test]
fn riverpod_4() {
    compare("riverpod_4", ".g.dart", LOAD, &[]);
}

#[test]
fn riverpod_options_new() {
    compare("riverpod_options_new", ".g.dart", LOAD, &[]);
}

#[test]
fn riverpod_4_1() {
    compare("riverpod_4_1", ".g.dart", LOAD, &[]);
}

/// Since 4.0.10 each type of riverpod needs an import that has it.
#[test]
fn type_without_an_import() {
    let package = Path::new(env!("CARGO_TARGET_TMPDIR")).join("riverpod_4_1_wrong");
    empty_copy("riverpod_4_1", &package);
    let code = "import 'package:riverpod_annotation/riverpod_annotation.dart' \
                show riverpod, ProviderFor;\n\
                import 'package:riverpod/riverpod.dart' show Ref;\n\
                part 'case.g.dart';\n@riverpod int a(Ref ref) => 1;\n";
    fs::write(package.join("lib/case.dart"), code).unwrap();
    let results = generate(&package, &package, LOAD);
    let error = error_of(&results, "lib/case.g.dart");
    assert!(error.contains("Cannot find import for $"), "{error}");
}

/// The original refuses all of these.
#[test]
fn wrong_code_for_riverpod_4() {
    let cases = [
        (
            "@riverpod abstract class A extends _$A { int build() => 1; }",
            "cannot be abstract",
        ),
        (
            "@riverpod class A extends _$A { int x() => 1; }",
            "No \"build\"",
        ),
        (
            "@riverpod class A extends _$A { A(this.x); final int x; int build() => 1; }",
            "cannot have required parameters",
        ),
        (
            "@riverpod class A extends _$A { A.named(); int build() => 1; }",
            "must have a default constructor",
        ),
        ("@riverpod int a(Ref ref, int b()) => 1;", "Type name"),
        ("@riverpod int a(Ref ref, Missing b) => 1;", "Invalid type"),
        ("@riverpod Missing a(Ref ref) => 1;", "Invalid type"),
        (
            "const list = [g]; @riverpod int g(Ref ref) => 1; \
             @Riverpod(dependencies: list) int a(Ref ref) => 1;",
            "Only list literals",
        ),
        (
            "@Riverpod(dependencies: [f]) int a(Ref ref) => 1;",
            "Unsupported dependency",
        ),
        (
            "@Riverpod(retry: true ? null : null) int a(Ref ref) => 1;",
            "must be a variable",
        ),
        ("@riverpod int get a => 1;", "not for getters"),
        (
            "@riverpod @JsonPersist() class A<T> extends _$A<T> { int build() => 1; }",
            "generic notifiers",
        ),
        (
            "@riverpod int a(Ref ref, {HashMap<int, int>? b}) => 1;",
            "Invalid type",
        ),
        (
            "@riverpod int a(Ref ref, {Symbol b = #c}) => 1;",
            "Symbol literals",
        ),
    ];
    let package = Path::new(env!("CARGO_TARGET_TMPDIR")).join("riverpod_4_wrong");
    empty_copy("riverpod_4", &package);
    for (i, (code, _)) in cases.iter().enumerate() {
        let source = format!(
            "import 'package:riverpod_annotation/experimental/json_persist.dart';\n\
             import 'package:riverpod_annotation/riverpod_annotation.dart';\n\
             part 'case{i}.g.dart';\nint f(Ref ref) => 1;\n{code}\n"
        );
        fs::write(package.join(format!("lib/case{i}.dart")), source).unwrap();
    }
    let hidden = "import 'package:riverpod_annotation/riverpod_annotation.dart' hide AsyncValue;\n\
                  part 'hidden.g.dart';\n@riverpod Future<int> a(Ref ref) async => 1;\n";
    fs::write(package.join("lib/hidden.dart"), hidden).unwrap();
    let results = generate(&package, &package, LOAD);
    for (i, (code, message)) in cases.iter().enumerate() {
        let error = error_of(&results, &format!("lib/case{i}.g.dart"));
        assert!(error.contains(message), "{code}\n{error}");
    }
    let error = error_of(&results, "lib/hidden.g.dart");
    assert!(
        error.contains("Cannot find import for AsyncValue"),
        "{error}"
    );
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
