//! Changes in one file that change the output for another file. The saved
//! output must not be used then.

use std::fs;
use std::path::{Path, PathBuf};
use std::process::Command;

const MODEL: &str = "
import 'package:json_annotation/json_annotation.dart';
import 'all.dart';
// Reads all files, so that a test changes only how they are connected.
import 'unused.dart' as unused;
part 'model.g.dart';

@JsonSerializable()
class Model extends Base {
  Model(this.kind, this.named, super.id);
  final Kind kind;
  @JsonKey(name: fieldName)
  final int named;
  factory Model.fromJson(Map<String, dynamic> json) => _$ModelFromJson(json);
}
";
const BASE: &str = "import 'ids_a.dart';\nclass Base { Base(this.id); final Id id; }\n";
const ALL: &str = "export 'base.dart';\nexport 'kind_a.dart';\nexport 'names.dart';\n";

struct Test {
    package: PathBuf,
    last: String,
}

impl Test {
    fn empty(name: &str, fixture: &str) -> Test {
        let package = Path::new(env!("CARGO_TARGET_TMPDIR")).join(name);
        drr_testing::empty_copy(fixture, &package);
        Test {
            package,
            last: String::new(),
        }
    }

    fn new(name: &str) -> Test {
        let test = Test::empty(name, "json_options");
        test.write("model.dart", MODEL);
        test.write("all.dart", ALL);
        test.write("base.dart", BASE);
        test.write("ids_a.dart", "typedef Id = int;\n");
        test.write("ids_b.dart", "typedef Id = String;\n");
        test.write("kind_a.dart", "enum Kind { a, b }\n");
        test.write("kind_b.dart", "enum Kind { other }\n");
        let unused = "import 'ids_a.dart';\nimport 'ids_b.dart';\nimport 'kind_a.dart';\nimport 'kind_b.dart';\n";
        test.write("unused.dart", unused);
        test.write("names.dart", "const fieldName = 'x';\n");
        test
    }

    fn write(&self, file: &str, text: &str) {
        fs::write(self.package.join("lib").join(file), text).unwrap();
    }

    fn generate(&self, options: &[&str]) -> String {
        let output = self.package.join("output");
        let _ = fs::remove_dir_all(&output);
        let result = Command::new(env!("CARGO_BIN_EXE_drr"))
            .arg("build")
            .arg(&self.package)
            .arg("--sdk")
            .arg(drr_testing::sdk())
            .arg("--output")
            .arg(&output)
            .args(options)
            .env("DRR_CACHE", self.package.join("cache"))
            .output()
            .unwrap();
        let file = fs::read_to_string(output.join("lib/model.g.dart"));
        file.unwrap_or_else(|_| String::from_utf8_lossy(&result.stderr).into_owned())
    }

    /// The output now, which must also be that of a run without a cache.
    fn output(&mut self) -> String {
        let output = self.generate(&[]);
        assert_eq!(output, self.generate(&["--no-cache"]));
        self.last = output.clone();
        output
    }

    /// Writes [text] to [file]; the output must then be another one.
    fn changes(&mut self, file: &str, text: &str) -> String {
        let before = std::mem::take(&mut self.last);
        self.write(file, text);
        let output = self.output();
        assert_ne!(before, output, "{file}: {text}");
        output
    }
}

#[test]
fn declarations_of_other_files() {
    let mut test = Test::new("cache_declarations");
    assert!(test.output().contains("Kind.b: 'b'"));
    assert!(
        test.changes("kind_a.dart", "enum Kind { a, b, c }\n")
            .contains("Kind.c: 'c'")
    );
    assert!(
        test.changes("names.dart", "const fieldName = 'y';\n")
            .contains("json['y']")
    );
    let base = "class Base { Base(this.id); final double id; }\n";
    assert!(test.changes("base.dart", base).contains("toDouble()"));
}

#[test]
fn directives_of_other_files() {
    let mut test = Test::new("cache_directives");
    assert!(test.output().contains("Kind.a: 'a'"));
    let all = ALL.replace("kind_a", "kind_b");
    assert!(
        test.changes("all.dart", &all)
            .contains("Kind.other: 'other'")
    );
    let base = BASE.replace("ids_a", "ids_b");
    assert!(test.changes("base.dart", &base).contains("as String"));
}

/// The size and the second of the last change stay the same.
#[test]
fn quick_changes_of_the_same_size() {
    let mut test = Test::new("cache_quick");
    test.output();
    for name in ["c", "d", "e", "f", "g", "h"] {
        let output = test.changes("kind_a.dart", &format!("enum Kind {{ a, {name} }}\n"));
        assert!(output.contains(&format!("Kind.{name}: '{name}'")));
    }
}

#[test]
fn files_that_come_and_go() {
    let mut test = Test::new("cache_files");
    let first = test.output();
    fs::remove_file(test.package.join("lib/kind_a.dart")).unwrap();
    assert_ne!(first, test.output());
    test.write("kind_a.dart", "enum Kind { a, b }\n");
    assert_eq!(first, test.output());
}

/// The generator looks at all constants of the library of a converter, which
/// nothing here uses by name.
#[test]
fn constants_that_nothing_names() {
    let mut test = Test::new("cache_constants");
    let converter = "import 'package:json_annotation/json_annotation.dart';
class IdConverter implements JsonConverter<Uri, String> {
  const IdConverter();
  Uri fromJson(String json) => Uri.parse(json);
  String toJson(Uri value) => '$value';
}
";
    test.write(
        "names.dart",
        &format!("{converter}const fieldName = 'x';\n"),
    );
    let model = MODEL.replace("final int named", "@IdConverter()\n  final Uri named");
    test.write("model.dart", &model);
    assert!(test.output().contains("const IdConverter()"));
    let owner = "class Owner { static const converter = IdConverter(); }\n";
    let output = test.changes(
        "names.dart",
        &format!("{converter}const fieldName = 'x';\n{owner}"),
    );
    assert!(
        output.contains("a converter with a constant of its own type"),
        "{output}"
    );
}

#[test]
fn the_library_itself() {
    let mut test = Test::new("cache_itself");
    test.output();
    let model = MODEL.replace("final int named", "final double named");
    assert!(test.changes("model.dart", &model).contains("toDouble()"));
}

#[test]
fn options_in_build_yaml() {
    let mut test = Test::new("cache_options");
    assert!(test.output().contains("json['kind']"));
    let options = "targets:
  $default:
    builders:
      json_serializable:
        options:
          field_rename: screamingSnake
";
    assert!(
        test.changes("../build.yaml", options)
            .contains("json['KIND']")
    );
}

#[test]
fn files_that_are_not_dart() {
    let mut test = Test::empty("cache_json_file", "json_options");
    let model = "import 'package:json_annotation/json_annotation.dart';
part 'model.g.dart';
@JsonLiteral('data.json')
Object get data => _$dataJsonLiteral;
";
    test.write("model.dart", model);
    test.write("data.json", "{\"a\": 1}");
    assert!(test.output().contains("{'a': 1}"));
    assert!(test.changes("data.json", "{\"a\": 2}").contains("{'a': 2}"));

    let mut test = Test::empty("cache_env_file", "envied_1_1");
    let model = "import 'package:envied/envied.dart';
part 'model.g.dart';
@Envied(path: '.env.test')
class Env {
  @EnviedField(varName: 'NAME')
  static const String name = _Env.name;
}
";
    test.write("model.dart", model);
    test.write("../.env.test", "NAME=one\n");
    assert!(test.output().contains("'one'"));
    assert!(test.changes("../.env.test", "NAME=two\n").contains("'two'"));
}

#[test]
fn a_byte_order_mark_in_another_file() {
    let mut test = Test::new("cache_mark");
    test.write("kind_a.dart", "\u{feff}enum Kind { a, b }\n// The end\n");
    test.write("base.dart", &format!("\u{feff}{BASE}"));
    let output = test.output();
    assert!(
        output.contains("Kind.b: 'b'") && output.contains("json['id'] as num"),
        "{output}"
    );
}

/// The prefix hides the type with the same name, also when nothing uses the
/// import.
#[test]
fn an_import_prefix_hides_a_type() {
    let mut test = Test::new("cache_prefix");
    assert!(test.output().contains("json['id']"));
    test.write("nothing.dart", "class Nothing {}\n");
    let base = format!("import 'nothing.dart' as Id;\n{BASE}");
    let output = test.changes("base.dart", &base);
    assert!(output.starts_with("✗ "), "{output}");
}

#[test]
fn a_file_with_syntax_errors() {
    let mut test = Test::new("cache_broken");
    test.write(
        "base.dart",
        &format!("{BASE}\nclass Other {{ int }}\nclass Last {{}}\n"),
    );
    test.output();
    test.write("base.dart", &format!("class Other {{ void a( }}\n{BASE}"));
    test.output();
}

/// The same import leads to another package.
#[test]
fn a_nested_package_configuration() {
    let mut test = Test::new("cache_nested");
    let write = |path: &str, text: &str| {
        let path = test.package.join(path);
        fs::create_dir_all(path.parent().unwrap()).unwrap();
        fs::write(path, text).unwrap();
    };
    write("tool/one/lib/t.dart", "typedef T = int;\n");
    write("tool/two/lib/t.dart", "typedef T = String;\n");
    write(
        "example/pubspec.yaml",
        "name: example\nenvironment:\n  sdk: '>=3.0.0 <4.0.0'\n",
    );
    let root = fs::read_to_string(test.package.join(".dart_tool/package_config.json")).unwrap();
    let configure = |a: &str, b: &str| {
        let mut config: serde_json::Value = serde_json::from_str(&root).unwrap();
        let packages = config["packages"].as_array_mut().unwrap();
        for (name, folder) in [("first", a), ("second", b)] {
            packages.push(serde_json::json!({
                "name": name,
                "rootUri": format!("../../tool/{folder}"),
                "packageUri": "lib/",
                "languageVersion": "3.0",
            }));
        }
        let config = config.to_string();
        write("example/.dart_tool/package_config.json", &config);
    };
    configure("one", "two");
    for (file, package) in [("a", "first"), ("b", "second")] {
        let text = format!(
            "import 'package:json_annotation/json_annotation.dart';\n\
             import 'package:{package}/t.dart';\npart '{file}.g.dart';\n\
             @JsonSerializable() class M {{ M(this.t); final T t; }}\n"
        );
        write(&format!("example/lib/{file}.dart"), &text);
    }
    let output = |options: &[&str]| {
        test.generate(options);
        let read = |f| fs::read_to_string(test.package.join("output/example/lib").join(f));
        [read("a.g.dart").unwrap(), read("b.g.dart").unwrap()]
    };
    let before = output(&[]);
    assert!(
        before[0].contains("num") && before[1].contains("String,"),
        "{before:?}"
    );
    configure("two", "one");
    let after = output(&[]);
    assert_ne!(before, after);
    assert_eq!(after, output(&["--no-cache"]));
    test.last = String::new();
}

/// The first run writes files that did not exist. The next one must still find
/// that nothing changed.
#[test]
fn the_second_run_reuses_the_outputs_of_the_first() {
    let test = Test::new("cache_reuse");
    let saved = || {
        let result = Command::new(env!("CARGO_BIN_EXE_drr"))
            .arg("build")
            .arg(&test.package)
            .arg("--sdk")
            .arg(drr_testing::sdk())
            .env("DRR_CACHE", test.package.join("cache"))
            .status();
        assert!(result.unwrap().success());
        let folder = fs::read_dir(test.package.join("cache")).unwrap().next();
        let file = folder.unwrap().unwrap().path().join("outputs");
        fs::metadata(file).unwrap().modified().unwrap()
    };
    // The file is only written again when an output is new.
    assert_eq!(saved(), saved());
}

/// Adds the package [name], in the folder [name] of the test.
fn add_package(test: &Test, name: &str) {
    let path = test.package.join(".dart_tool/package_config.json");
    let config = fs::read_to_string(&path).unwrap();
    let entry = format!(
        "\"packages\": [{{\"name\": \"{name}\", \"rootUri\": \"file://{}\", \
         \"packageUri\": \"lib/\", \"languageVersion\": \"3.0\"}},",
        drr_core::package::from_os(&test.package.join(name))
    );
    let start = config.find("\"packages\"").unwrap();
    let end = start + config[start..].find('[').unwrap() + 1;
    fs::write(
        &path,
        format!("{}{entry}{}", &config[..start], &config[end..]),
    )
    .unwrap();
    fs::create_dir_all(test.package.join(name).join("lib")).unwrap();
}

/// The analyzer does not read such a file, so the output would lack a type.
#[test]
fn a_dependency_that_is_not_utf_8() {
    let mut test = Test::new("cache_not_utf_8");
    add_package(&test, "dep");
    let file = test.package.join("dep/lib/dep.dart");
    fs::write(&file, "enum Kind { a, b }\n").unwrap();
    test.write("kind_a.dart", "export 'package:dep/dep.dart';\n");
    assert!(test.output().contains("Kind.b: 'b'"));
    fs::write(&file, b"// caf\xe9\nenum Kind { a, b }\n").unwrap();
    assert!(test.output().contains("dep.dart is not UTF-8"));
    fs::write(&file, "enum Kind { a, c }\n").unwrap();
    assert!(test.output().contains("Kind.c: 'c'"));
}

#[test]
fn the_libraries_of_flutter() {
    let mut test = Test::new("cache_flutter");
    add_package(&test, "sky_engine");
    let lib = test.package.join("sky_engine/lib");
    let sdk = drr_testing::sdk().join("lib");
    let mut yaml = "embedded_libs:\n  \"dart:ui\": \"ui.dart\"\n".to_owned();
    for name in [
        "core",
        "async",
        "collection",
        "convert",
        "math",
        "typed_data",
        "_internal",
    ] {
        let file = match name {
            "_internal" => "internal/internal.dart".to_owned(),
            _ => format!("{name}/{name}.dart"),
        };
        yaml.push_str(&format!(
            "  \"dart:{name}\": \"{}\"\n",
            drr_core::package::from_os(&sdk.join(file))
        ));
    }
    fs::write(lib.join("_embedder.yaml"), yaml).unwrap();
    fs::write(
        lib.join("ui.dart"),
        "library dart.ui;\nenum Kind { a, b }\n",
    )
    .unwrap();
    test.write("kind_a.dart", "export 'dart:ui';\n");
    assert!(test.output().contains("Kind.b: 'b'"));
    fs::write(
        lib.join("ui.dart"),
        "library dart.ui;\nenum Kind { a, c }\n",
    )
    .unwrap();
    assert!(test.output().contains("Kind.c: 'c'"));
}

#[test]
fn a_file_that_cannot_be_written() {
    let test = Test::empty("cache_not_written", "json_options");
    let output = test.package.join("output");
    fs::create_dir_all(output.join("lib/b.g.dart/folder")).unwrap();
    for name in ["a", "b", "c"] {
        let code = format!(
            "import 'package:json_annotation/json_annotation.dart';\npart '{name}.g.dart';\n\
             @JsonSerializable()\nclass C {{ int? a; }}\n"
        );
        test.write(&format!("{name}.dart"), &code);
    }
    let result = Command::new(env!("CARGO_BIN_EXE_drr"))
        .args(["build", "--no-cache", "--sdk"])
        .arg(drr_testing::sdk())
        .arg("--output")
        .arg(&output)
        .arg(&test.package)
        .output()
        .unwrap();
    assert!(!result.status.success());
    let error = String::from_utf8_lossy(&result.stderr);
    assert!(error.contains("✗ lib/b.g.dart"), "{error}");
    assert!(output.join("lib/a.g.dart").is_file() && output.join("lib/c.g.dart").is_file());
}

/// The original deletes these files, too.
#[test]
fn an_output_that_is_not_needed() {
    let test = Test::empty("not_needed", "json_options");
    let source = |annotation: &str| {
        format!(
            "import 'package:json_annotation/json_annotation.dart';\npart 'a.g.dart';\n\
             {annotation}\nclass A {{ A(this.x); final int x; }}\n"
        )
    };
    let run = |command: &str| {
        let status = Command::new(env!("CARGO_BIN_EXE_drr"))
            .arg(command)
            .arg(&test.package)
            .arg("--sdk")
            .arg(drr_testing::sdk())
            .env("DRR_CACHE", test.package.join("cache"))
            .output()
            .unwrap()
            .status;
        status.success()
    };
    let output = test.package.join("lib/a.g.dart");
    test.write("a.dart", &source("@JsonSerializable()"));
    assert!(run("build") && output.exists());
    test.write("a.dart", &source(""));
    assert!(!run("check") && output.exists());
    assert!(run("build") && !output.exists());
    assert!(run("check"));
    // Without the directive.
    test.write("a.dart", &source("@JsonSerializable()"));
    assert!(run("build") && output.exists());
    let source = source("@JsonSerializable()").replace("part 'a.g.dart';", "");
    test.write("a.dart", &source);
    assert!(!run("check") && run("build") && !output.exists());
    // Code of a generator that is not ported, or of a person.
    for text in [
        "// GENERATED CODE - DO NOT MODIFY BY HAND\n\n// *****\n// Other\n// *****\n\n\
         // *****\n// JsonSerializableGenerator\n// *****\n",
        "part of 'a.dart';\n",
    ] {
        fs::write(&output, text).unwrap();
        assert!(run("build") && output.exists());
    }
}

/// Without the annotations, all files would seem to be old.
#[test]
fn a_missing_package() {
    let test = Test::empty("missing_package", "json_options");
    test.write(
        "a.dart",
        "import 'package:json_annotation/json_annotation.dart';\npart 'a.g.dart';\n\
         @JsonSerializable()\nclass A { A(this.x); final int x; }\n",
    );
    let run = || {
        Command::new(env!("CARGO_BIN_EXE_drr"))
            .arg("build")
            .arg(&test.package)
            .arg("--sdk")
            .arg(drr_testing::sdk())
            .env("DRR_CACHE", test.package.join("cache"))
            .output()
            .unwrap()
    };
    let output = test.package.join("lib/a.g.dart");
    assert!(run().status.success() && output.exists());
    let config = test.package.join(".dart_tool/package_config.json");
    let text = fs::read_to_string(&config).unwrap();
    for wrong in [
        text.replace("/json_annotation-", "/nothing-"),
        text.replace("\"json_annotation\"", "\"other\""),
    ] {
        fs::write(&config, wrong).unwrap();
        let result = run();
        let error = String::from_utf8_lossy(&result.stderr).into_owned();
        assert!(!result.status.success() && output.exists());
        assert!(error.contains("dart pub get"), "{error}");
    }
    // The files of a run that was killed would be here.
    let mut files = fs::read_dir(test.package.join("lib")).unwrap();
    assert!(files.all(|f| !f.unwrap().file_name().to_string_lossy().starts_with('.')));
}
