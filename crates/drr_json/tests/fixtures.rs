use std::fs;
use std::path::{Path, PathBuf};

use drr_testing::{compare, empty_copy, error_of, generate};

#[test]
fn json_6_5() {
    compare("json_6_5", ".g.dart", &[drr_json::load], &[]);
}

#[test]
fn json_6_9() {
    compare("json_6_9", ".g.dart", &[drr_json::load], &[]);
}

#[test]
fn json_options() {
    compare("json_options", ".g.dart", &[drr_json::load], &[]);
}

#[test]
fn json_6_14() {
    compare("json_6_14", ".g.dart", &[drr_json::load], &[]);
}

#[test]
fn json_options_new() {
    compare("json_options_new", ".g.dart", &[drr_json::load], &[]);
}

#[test]
fn json_6_15() {
    compare("json_6_15", ".g.dart", &[drr_json::load], &[]);
}

#[test]
fn refused_since_6_15() {
    let cases = [
        (
            "@JsonEnum(valueField: 'code', alwaysCreate: true) enum E { x; int get code => 1; }",
            "not a valid, instance field",
        ),
        (
            "@JsonSerializable() class C { C({this.a = const [const (1, 2)]}); final List<Object> a; }\n",
            "`const` record inside of a default value",
        ),
    ];
    refused_in(&empty_package("json_6_15", "since_6_15"), &cases);
}

/// A primary constructor in another library, which drr_core does not refuse.
#[test]
fn primary_constructor_elsewhere() {
    let package = empty_package("json_6_15", "primary");
    let header = "import 'package:json_annotation/json_annotation.dart';\n";
    fs::write(package.join("lib/base.dart"), "class Base(final int a);\n").unwrap();
    fs::write(
        package.join("lib/case.dart"),
        format!(
            "{header}import 'base.dart';\npart 'case.g.dart';\n\
             @JsonSerializable() class C extends Base {{ C(super.a); }}\n"
        ),
    )
    .unwrap();
    let target = package.join("target");
    let results = generate(&package, &target, &[drr_json::load]);
    let error = error_of(&results, "lib/case.g.dart");
    assert!(error.contains("primary constructor"), "{error}");
}

/// `explicitJsonNullWhenNonNullField` of 6.14.0.
#[test]
fn tri_state_that_is_refused() {
    let class = |options: &str, field: &str| {
        format!(
            "class P {{ P(); factory P.fromJson(String json) => P(); String toJson() => ''; }}\n\
             @JsonSerializable() class C {{ \
             @JsonKey(explicitJsonNullWhenNonNullField: true{options}) {field} }}"
        )
    };
    let both = "Cannot set both";
    let cases = [
        (class("", "int a = 1;"), "must be nullable"),
        (class(", disallowNullValue: true", "int? a;"), both),
        (class(", required: true", "int? a;"), both),
        (class(", defaultValue: 1", "int? a;"), both),
        (class("", "P? a;"), "accepts null"),
    ];
    let cases: Vec<(&str, &str)> = cases.iter().map(|(c, m)| (c.as_str(), *m)).collect();
    refused_in(&empty_package("json_6_14", "tri_state"), &cases);
}

/// Code that `drr` must refuse on [fixture], with a part of the message.
fn refused(fixture: &str, cases: &[(&str, &str)]) {
    refused_in(&empty_package(fixture, fixture), cases);
}

fn empty_package(fixture: &str, name: &str) -> PathBuf {
    let package = Path::new(env!("CARGO_TARGET_TMPDIR")).join(format!("refused_{name}"));
    empty_copy(fixture, &package);
    package
}

fn refused_in(package: &Path, cases: &[(&str, &str)]) {
    for (i, (code, _)) in cases.iter().enumerate() {
        let name = format!("case_{i}");
        let source = format!(
            "import 'package:json_annotation/json_annotation.dart';\n\
             part '{name}.g.dart';\n{code}\n"
        );
        fs::write(package.join(format!("lib/{name}.dart")), source).unwrap();
    }
    let results = generate(package, package, &[drr_json::load]);
    for (i, (code, message)) in cases.iter().enumerate() {
        let error = error_of(&results, &format!("lib/case_{i}.g.dart"));
        assert!(error.contains(message), "{code}: {error}");
    }
}

#[test]
fn unsupported_code_is_refused() {
    refused(
        "json_6_9",
        &[
            (
                "@JsonSerializable() enum E { a }",
                "can only be used on classes",
            ),
            (
                "@JsonEnum() class C {}",
                "can only be used on enum elements",
            ),
            (
                "@JsonSerializable() class C { C._(); }",
                "has no default constructor",
            ),
            (
                "@JsonSerializable(constructor: 'x') class C {}",
                "does not have a constructor with the name `x`",
            ),
            (
                "@JsonSerializable() class C { final int _a; C(this._a); }",
                "Cannot populate the required constructor argument: _a. It is assigned to a private",
            ),
            (
                "@JsonSerializable() class C { int? a; @JsonKey(name: 'a') int? b; }",
                "More than one field has the JSON key",
            ),
            (
                "@JsonSerializable() class C { Stream<int>? a; }",
                "is not supported",
            ),
            (
                "@JsonSerializable() class C { Missing? a; }",
                "is not supported",
            ),
            (
                "@JsonSerializable() class C<T> { T? a; }",
                "is not supported",
            ),
            (
                "@JsonSerializable() class C { Map<bool, int>? a; }",
                "Map keys must be one of",
            ),
            (
                "@JsonSerializable() class C { Map<int?, int>? a; }",
                "Map keys must be one of",
            ),
            (
                "@JsonSerializable() class C { @JsonKey(defaultValue: Object()) Object? a; }",
                "must be a literal",
            ),
            (
                "@JsonSerializable() class C { @JsonKey(disallowNullValue: true, includeIfNull: true) int? a; }",
                "Cannot set both",
            ),
            (
                "@JsonSerializable() class C { @JsonKey(ignore: true, includeToJson: true) int? a; }",
                "Cannot use both",
            ),
            (
                "enum E { x } @JsonSerializable() class C { @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) late E a; }",
                "unless the field is nullable",
            ),
            (
                "enum E { x } @JsonSerializable() class C { @JsonKey(defaultValue: JsonKey.nullForUndefinedEnumValue) E? a; }",
                "cannot be used with `JsonKey.defaultValue`",
            ),
            (
                "enum E { x } enum F { y } @JsonSerializable() class C { @JsonKey(unknownEnumValue: F.y) E? a; }",
                "but the provided value is of type",
            ),
            (
                "enum E { x } @JsonSerializable() class C { @JsonKey(unknownEnumValue: E.x) int? a; }",
                "can only be set on fields of type enum",
            ),
            (
                "@JsonEnum(valueField: 'no', alwaysCreate: true) enum E { x }",
                "not a valid, instance field",
            ),
            (
                "@JsonEnum(valueField: 'd', alwaysCreate: true) enum E { x(1.5); final double d; const E(this.d); }",
                "does not have a type of String, int, or null",
            ),
            (
                "enum E { @JsonValue(1.5) x } @JsonSerializable() class C { E? a; }",
                "does not have a value of type",
            ),
            (
                "int f() => 0; @JsonSerializable() class C { @JsonKey(fromJson: f) int? a; }",
                "must have one positional parameter",
            ),
            (
                "String f(int v) => ''; @JsonSerializable() class C { @JsonKey(fromJson: f) int? a; }",
                "is not compatible with field type",
            ),
            (
                "int f(String v) => 0; @JsonSerializable() class C { @JsonKey(toJson: f) int? a; }",
                "is not compatible with field type",
            ),
            (
                "class K implements JsonConverter<int, int> { const K(); int fromJson(int j) => j; int toJson(int o) => o; }\n\
                 class L extends K { const L(); }\n\
                 @JsonSerializable() class C { @K() @L() int? a; }",
                "more than one matching converter",
            ),
            (
                "class K implements JsonConverter<int, int> { const K(int x); int fromJson(int j) => j; int toJson(int o) => o; }\n\
                 @JsonSerializable() class C { @K(1) int? a; }",
                "constructor arguments are not supported",
            ),
            (
                "class K implements JsonConverter<int, int> { const K(); static const one = K(); int fromJson(int j) => j; int toJson(int o) => o; }\n\
                 @JsonSerializable() class C { @K() int? a; }",
                "constant of its own type",
            ),
            (
                "class K implements JsonConverter<int, int> { const K._(); int fromJson(int j) => j; int toJson(int o) => o; }\n\
                 const k = K._();\n\
                 @JsonSerializable(converters: [k]) class C { int? a; }",
                "private constructor",
            ),
            (
                "class F { F.fromJson(); } @JsonSerializable(createToJson: false) class C { F? a; }",
                "Found a constructor with 0 parameters",
            ),
            (
                "class F { F.fromJson(int a, int b); } @JsonSerializable(createToJson: false) class C { F? a; }",
                "The only extra parameters allowed",
            ),
            (
                "class F { int toJson(int a) => a; } @JsonSerializable(createFactory: false) class C { F? a; }",
                "Object Function(T) toJsonT",
            ),
            (
                "int f(int a, int b) => 0; @JsonSerializable() class C { @JsonKey(fromJson: f) int? a; }",
                "must have one positional parameter",
            ),
            (
                "class F<T> { F(); F.fromJson(Map m, T Function(Object?) other); }\n\
                 @JsonSerializable(createToJson: false) class C { F<int>? a; }",
                "The only extra parameters allowed",
            ),
            (
                "class F<T> { Map toJson(Object? Function(T) other) => {}; }\n\
                 @JsonSerializable(createFactory: false) class C { F<int>? a; }",
                "Object Function(T) toJsonT",
            ),
            (
                "@JsonLiteral('missing.json') Object get a => 0;",
                "cannot read",
            ),
            (
                "@JsonLiteral('/a.json') Object get a => 0;",
                "must be relative",
            ),
        ],
    );
}

#[test]
fn old_versions_refuse_newer_code() {
    refused(
        "json_6_5",
        &[
            (
                "@JsonSerializable() class C { @JsonKey(ignore: false) final int _a; C(this._a); }",
                "assigned to a private field",
            ),
            (
                "@JsonSerializable() class C { (int,)? a; }",
                "is not supported",
            ),
            (
                "@JsonEnum(valueField: 'index', alwaysCreate: true) enum E { x }",
                "not a valid, instance field",
            ),
        ],
    );
}

#[test]
fn records_are_new_in_6_7() {
    let package = empty_package("json_6_5", "records");
    let lock = package.join("pubspec.lock");
    let text = fs::read_to_string(&lock).unwrap();
    assert!(text.contains("\"6.5.4\""));
    fs::write(&lock, text.replace("\"6.5.4\"", "\"6.6.2\"")).unwrap();
    refused_in(
        &package,
        // One class for each direction.
        &[
            (
                "@JsonSerializable(createFactory: false) class C { (int,)? a; }",
                "is not supported",
            ),
            (
                "@JsonSerializable(createToJson: false) class C { (int,)? a; }",
                "is not supported",
            ),
        ],
    );
}

/// source_gen fails when a declaration has an annotation without a value.
#[test]
fn unresolved_annotations() {
    let folder = std::path::Path::new(env!("CARGO_TARGET_TMPDIR")).join("unresolved");
    drr_testing::empty_copy("json_6_9", &folder);
    let others = [
        ("@nope\nclass Other {}", true),
        ("@nope\nvoid f() {}", true),
        ("@Deprecated(nope)\nint x = 1;", false),
        ("@Deprecated(1)\nint x = 1;", true),
        ("@nope\nint get x => 1;", true),
        ("class Other { @nope void f() {} }", false),
        ("@Deprecated('')\nclass Other {}", false),
    ];
    for (i, (other, _)) in others.iter().enumerate() {
        let code = format!(
            "import 'package:json_annotation/json_annotation.dart';\npart 't{i}.g.dart';\n\
             @JsonSerializable()\nclass A {{ A(this.x); final int x; }}\n{other}\n"
        );
        std::fs::write(folder.join(format!("lib/t{i}.dart")), code).unwrap();
    }
    let results = drr_testing::generate(&folder, &folder, &[drr_json::load]);
    for ((name, result), (other, is_refused)) in results.iter().zip(others) {
        assert_eq!(result.is_err(), is_refused, "{name}: {other}");
    }
}
