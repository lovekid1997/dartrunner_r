use std::fs;
use std::path::{Path, PathBuf};

use drr_testing::{Load, compare, empty_copy, error_of, generate};

const LOAD: &[Load] = &[drr_hive::load, drr_json::load];

#[test]
fn hive_2_0() {
    compare("hive_2_0", ".g.dart", LOAD, &[]);
}

/// A package with the library `lib/c<i>.dart` for each of [codes].
fn package(name: &str, codes: &[&str]) -> PathBuf {
    let package = Path::new(env!("CARGO_TARGET_TMPDIR")).join(name);
    empty_copy("hive_2_0", &package);
    for (i, code) in codes.iter().enumerate() {
        let source = format!(
            "import 'package:hive/hive.dart';\npart 'c{i}.g.dart';\nclass P {{ const P({{this.a, this.b}}); final int? a; final int? b; }}\n{code}\n"
        );
        fs::write(package.join(format!("lib/c{i}.dart")), source).unwrap();
    }
    package
}

#[test]
fn errors() {
    let cases = [
        ("@HiveType(typeId: 1) mixin M {}", "Only classes or enums"),
        ("@HiveType(typeId: 1) void f() {}", "Only classes or enums"),
        (
            "@HiveType(typeId: 1) int get g => 1;",
            "Only classes or enums",
        ),
        (
            "@HiveType(typeId: 1) class A { A.named(); }",
            "Provide an unnamed constructor.",
        ),
        (
            "@HiveType(typeId: 1) enum E { a }",
            "E does not have any enum value.",
        ),
        (
            "@HiveType(typeId: 1) class A { @HiveField(1) int? a; @HiveField(1) int? b; }",
            "Duplicate field number: 1. Fields \"a\" and \"b\"",
        ),
        (
            "@HiveType(typeId: 1) class A { @HiveField(256) int? a; }",
            "range 0-255",
        ),
        (
            "@HiveType(typeId: 1) class A { @HiveField(0) Iterable<List<int>>? a; }",
            "does not parse",
        ),
        (
            "@HiveType(typeId: 1) class A { @HiveField(0) Missing? a; }",
            "not resolved",
        ),
        (
            "@HiveType(typeId: 1) class A { @missing @HiveField(0) int? a; }",
            "cannot",
        ),
        (
            "@HiveType(typeId: 1) class A { @HiveField(0, defaultValue: #a) Symbol? a; }",
            "must be a literal",
        ),
        (
            "@HiveType(typeId: 1) class A { @HiveField(0, defaultValue: int) Type? a; }",
            "`defaultValue`",
        ),
        (
            "const f = HiveField(0, defaultValue: P(b: 1, a: 2));\n\
             @HiveType(typeId: 1) class A { @f P? a; }",
            "created in the annotation",
        ),
    ];
    let codes: Vec<&str> = cases.iter().map(|c| c.0).collect();
    let package = package("hive_errors", &codes);
    let results = generate(&package, &package, LOAD);
    for (i, (code, message)) in cases.iter().enumerate() {
        let error = error_of(&results, &format!("lib/c{i}.g.dart"));
        assert!(error.contains(message), "{code}: {error}");
    }
}
