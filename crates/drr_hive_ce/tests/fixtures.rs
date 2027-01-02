use std::fs;
use std::path::{Path, PathBuf};

use drr_testing::{
    Load, compare, differences_from_inputs, empty_copy, error_of, fixture, generate, lock_version,
};

const EXTENSIONS: &str = ".g.dart,.g.yaml";

fn load() -> Vec<Load> {
    let mut load: Vec<Load> = vec![drr_freezed::load, drr_json::load];
    load.extend(drr_hive_ce::LOAD);
    load
}

fn copy(name: &str) -> PathBuf {
    Path::new(env!("CARGO_TARGET_TMPDIR")).join(name)
}

/// From the inputs, and again with the schema that the original wrote.
fn both(name: &str) {
    let folder = copy(&format!("{name}_inputs"));
    let problems = differences_from_inputs(&fixture(name), &folder, EXTENSIONS, &load());
    assert!(problems.is_empty(), "{}", problems.join("\n"));
    compare(name, EXTENSIONS, &load(), &[]);
}

#[test]
fn types() {
    both("hive_ce_types");
}

#[test]
fn adapters() {
    both("hive_ce_adapters");
}

#[test]
fn options() {
    both("hive_ce_options");
}

#[test]
fn converters() {
    both("hive_ce_converters");
}

#[test]
fn primary_constructors() {
    both("hive_ce_primary");
}

const IMPORT: &str = "import 'package:hive_ce/hive_ce.dart';\n";

/// The error of each output of the library `lib/a.dart` with this code.
fn errors(name: &str, code: &str, schema: Option<&str>, others: &[(&str, &str)]) -> Vec<String> {
    let package = copy(name);
    empty_copy("hive_ce_converters", &package);
    fs::write(package.join("lib/a.dart"), format!("{IMPORT}{code}")).unwrap();
    if let Some(schema) = schema {
        fs::write(package.join("lib/a.g.yaml"), schema).unwrap();
    }
    for (file, code) in others {
        fs::write(package.join(file), format!("{IMPORT}{code}")).unwrap();
    }
    let results = generate(&package, &package, &load());
    let errors = results.iter().filter(|r| r.1.is_err());
    let errors: Vec<String> = errors.map(|r| error_of(&results, &r.0)).collect();
    assert!(!errors.is_empty(), "{name}: no error");
    errors
}

#[test]
fn refused() {
    let adapters = |arguments: &str, code: &str| {
        format!("@GenerateAdapters({arguments})\npart 'a.g.dart';\n{code}\n")
    };
    let schema = |types: &str, next: i64| format!("nextTypeId: {next}\ntypes:\n{types}");
    let ty = |name: &str, id: i64, next: i64, fields: &str| {
        format!("  {name}:\n    typeId: {id}\n    nextIndex: {next}\n    fields: {fields}\n")
    };
    let a = "[AdapterSpec<A>()]";
    let class = "class A { int? x; }";
    let convert = "class C implements HiveConverter<A, int> { const C();\n\
        @override A fromHive(int v) => A(); @override int toHive(A v) => 0; }\n\
        class A {} class B { A? a; }";
    let cyclic = "class C implements HiveConverter<A, List<A>> { const C();\n\
        @override A fromHive(List<A> v) => A(); @override List<A> toHive(A v) => []; }\n\
        class A {} class B { A? a; }";
    let cases: Vec<(String, Option<String>, &str)> = vec![
        (
            adapters(a, class),
            Some(schema(&(ty("A", 1, 0, "{}") + &ty("B", 1, 0, "{}")), 2)),
            "Duplicate type ID 1",
        ),
        (
            adapters(a, class),
            Some(schema(&ty("A", 1, 1, "{x: {index: 1}}"), 2)),
            "Next index is invalid for type ID 1",
        ),
        (
            adapters(a, class),
            Some(schema(&ty("A", 1, 2, "{x: {index: 1}, y: {index: 1}}"), 2)),
            "Duplicate field index 1",
        ),
        (
            adapters(a, class),
            Some(schema(&ty("A", 3, 0, "{}"), 3)),
            "Next type ID is invalid",
        ),
        (adapters(a, class), Some("a: 1".to_owned()), "`types`"),
        (adapters(a, "mixin A {}"), None, "Only classes or enums"),
        (
            adapters(a, "class A { A.named(); }"),
            None,
            "Provide an unnamed constructor.",
        ),
        (
            adapters("[AdapterSpec<int Function()>()]", ""),
            None,
            "needs a class",
        ),
        (
            adapters(a, "@GenerateAdapters([])\nclass A {}"),
            None,
            "Multiple GenerateAdapters",
        ),
        (
            adapters("[AdapterSpec<B>()], converters: [C(), C()]", convert),
            None,
            "Multiple Hive converters match A?",
        ),
        (
            adapters("[AdapterSpec<B>()], converters: [C()]", cyclic),
            None,
            "Cyclic Hive converter",
        ),
        (
            "part 'a.g.dart';\n@HiveType(typeId: 1) class A { @HiveField(1) int? a;\n\
             @HiveField(1) int? b; }"
                .to_owned(),
            None,
            "Duplicate field number: 1",
        ),
        (
            "part 'a.g.dart';\n@HiveType(typeId: 1) class A { @HiveField(1) Missing? a; }"
                .to_owned(),
            None,
            "not resolved",
        ),
    ];
    for (i, (code, schema, message)) in cases.iter().enumerate() {
        let errors = errors(&format!("hive_ce_{i}"), code, schema.as_deref(), &[]);
        assert!(
            errors.iter().any(|e| e.contains(message)),
            "{code}: {errors:?}"
        );
        // The registrar must not lose an adapter silently.
        if message.contains("Only classes") {
            assert!(errors.len() > 1, "{errors:?}");
        }
    }
}

/// The registrar goes next to the only `@GenerateAdapters`.
#[test]
fn two_places_of_the_registrar() {
    let code = |file: &str| {
        format!("@GenerateAdapters([AdapterSpec<A>()])\npart '{file}.g.dart';\nclass A {{}}\n")
    };
    let errors = errors(
        "hive_ce_two",
        &code("a"),
        None,
        &[("lib/b.dart", &code("b"))],
    );
    let [error] = &errors[..] else {
        panic!("{errors:?}");
    };
    assert!(error.contains("more than one file"), "{error}");
}

/// These lose the setters of a class with some versions of the analyzer.
#[test]
fn other_versions_are_refused() {
    let package = copy("hive_ce_version");
    empty_copy("hive_ce_types", &package);
    lock_version(&package, "hive_ce_generator", "1.9.0");
    let package = drr_core::package::Package::load(&package).unwrap();
    for load in drr_hive_ce::LOAD {
        let error = load(&package).err().unwrap();
        assert!(
            error.to_string().contains("1.9.0 is not supported"),
            "{error}"
        );
    }
}
