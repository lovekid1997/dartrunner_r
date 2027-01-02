//! The program with all generators.

use std::fs;
use std::path::{Path, PathBuf};
use std::process::{Command, Output};

use drr_testing::{empty_copy, fixture, sdk};

fn drr(arguments: &[&str], package: &Path) -> Output {
    let mut drr = Command::new(env!("CARGO_BIN_EXE_drr"));
    // Not the results of an earlier run of the tests: they change the log.
    let folder = Path::new(env!("CARGO_TARGET_TMPDIR"));
    let is_copy = package.starts_with(folder);
    let cache = if is_copy { package } else { folder };
    drr.env("DRR_CACHE", cache.join("cache"));
    drr.args(arguments)
        .arg(package)
        .args(["--sdk".as_ref(), sdk().as_os_str()]);
    drr.output().unwrap()
}

fn copy(name: &str) -> PathBuf {
    Path::new(env!("CARGO_TARGET_TMPDIR")).join(name)
}

#[test]
fn check_accepts_the_files_of_the_originals() {
    for name in [
        "freezed_2_5",
        "retrofit_7_0",
        "retrofit_4_2",
        "envied_1_1",
        "hive_2_0",
    ] {
        let run = drr(&["check"], &fixture(name));
        assert!(run.status.success(), "{name}: {run:?}");
    }
}

const FREEZED: &str = "import 'package:freezed_annotation/freezed_annotation.dart';
part 'a.freezed.dart';
@freezed
class A with _$A { const factory A(int a) = _A; }
";

#[test]
fn build_writes_what_check_accepts() {
    let package = copy("build");
    empty_copy("freezed_2_5", &package);
    fs::write(package.join("lib/a.dart"), FREEZED).unwrap();
    let output = package.join("lib/a.freezed.dart");
    assert!(!drr(&["check"], &package).status.success());
    assert!(!output.exists());
    let filtered = drr(&["build", "--build-filter", "lib/b*"], &package);
    assert!(filtered.status.success() && !output.exists());
    let filter = ["build", "--build-filter", "lib/b*,lib/a.freezed.dart"];
    assert!(drr(&filter, &package).status.success() && output.exists());
    fs::remove_file(&output).unwrap();
    assert!(drr(&["build"], &package).status.success());
    assert!(output.exists());
    assert!(drr(&["check"], &package).status.success());
    fs::write(&output, "changed").unwrap();
    assert!(!drr(&["check"], &package).status.success());
}

/// Also on a disk for which `a.dart` and `A.dart` are the same file.
#[test]
fn a_file_with_other_letters() {
    let package = copy("letters");
    empty_copy("freezed_2_5", &package);
    fs::write(package.join("lib/a.dart"), FREEZED).unwrap();
    assert!(drr(&["build"], &package).status.success());
    fs::remove_file(package.join("lib/a.dart")).unwrap();
    let code = FREEZED.replace("'a.", "'A.");
    fs::write(package.join("lib/A.dart"), code).unwrap();
    assert!(drr(&["build"], &package).status.success());
    let files = fs::read_dir(package.join("lib")).unwrap();
    let mut names = files.map(|f| f.unwrap().file_name());
    assert!(names.any(|n| n == "A.freezed.dart"));
    assert!(drr(&["check"], &package).status.success());

    // A name that is almost too long.
    let name = "n".repeat(238);
    let code = FREEZED.replace("'a.", &format!("'{name}."));
    fs::write(package.join(format!("lib/{name}.dart")), code).unwrap();
    assert!(drr(&["build"], &package).status.success());
}

/// The parser goes on after an error, so there could be a wrong output.
#[test]
fn syntax_errors_are_reported() {
    let package = copy("syntax_errors");
    empty_copy("freezed_2_5", &package);
    let write = |name: &str, text: &str| fs::write(package.join("lib").join(name), text).unwrap();
    write("a.dart", &format!("{FREEZED}\nvoid f() {{ int x = ; }}\n"));
    let part = "import 'broken.dart';\npart 'b_part.dart';\npart 'b.freezed.dart';";
    let import = "import 'package:freezed_annotation/freezed_annotation.dart';\n";
    let class = "@freezed\nclass A with _$A { const factory A(int a) = _A; }\n";
    write("b.dart", &format!("{import}{part}\n{class}"));
    write("b_part.dart", "part of 'b.dart';\nclass B { int }\n");
    // An error in an import does not count.
    write("broken.dart", "class C { int }\n");
    write(
        "c.dart",
        &format!("{import}import 'broken.dart';\npart 'c.freezed.dart';\n{class}"),
    );
    for option in ["--no-cache", "--build-filter=lib/**"] {
        let run = drr(&["build", option], &package);
        let errors = String::from_utf8_lossy(&run.stderr);
        assert!(!run.status.success());
        assert!(errors.contains("a.dart, line 6: "), "{errors}");
        assert!(errors.contains("b_part.dart, line 2: "), "{errors}");
        assert!(!package.join("lib/a.freezed.dart").exists());
        assert!(!package.join("lib/b.freezed.dart").exists());
    }
    assert!(package.join("lib/c.freezed.dart").exists());
}

/// Analyzers before 13 do not know this syntax. An import with it is no problem.
#[test]
fn primary_constructors_need_analyzer_13() {
    let package = copy("primary_constructors");
    empty_copy("json_6_9", &package);
    drr_testing::lock_version(&package, "analyzer", "12.1.0");
    let config = package.join(".dart_tool/package_config.json");
    let mut json: serde_json::Value =
        serde_json::from_str(&fs::read_to_string(&config).unwrap()).unwrap();
    for entry in json["packages"].as_array_mut().unwrap() {
        if entry["rootUri"] == "../" {
            entry["languageVersion"] = "3.13".into();
        }
    }
    fs::write(&config, json.to_string()).unwrap();
    let write = |name: &str, text: &str| fs::write(package.join("lib").join(name), text).unwrap();
    let import = "import 'package:json_annotation/json_annotation.dart';\n";
    write(
        "a.dart",
        &format!("{import}part 'a.g.dart';\n@JsonSerializable()\nclass A(final int x);\n"),
    );
    write("a.g.dart", "// as before\n");
    write("b.dart", "class B(final int x);\n");
    write(
        "c.dart",
        &format!(
            "{import}import 'b.dart';\npart 'c.g.dart';\n@JsonSerializable()\nclass C {{ int? x; }}\nB? b;\n"
        ),
    );
    let run = drr(&["build"], &package);
    let errors = String::from_utf8_lossy(&run.stderr);
    assert!(!run.status.success());
    assert!(
        errors.contains("lib/a.dart, line 4: This requires the 'primary-constructors'"),
        "{errors}"
    );
    assert_eq!(
        fs::read_to_string(package.join("lib/a.g.dart")).unwrap(),
        "// as before\n"
    );
    assert!(package.join("lib/c.g.dart").exists(), "{errors}");
}

/// Each case was compared with the original.
#[test]
fn options_of_the_target() {
    let package = copy("target_options");
    let model = |import: &str, name: &str, field: &str| {
        format!(
            "import 'package:json_annotation/json_annotation.dart';\n{import}part '{name}.g.dart';\n\
             @JsonSerializable()\nclass Model {{ int? someName; {field} }}\n"
        )
    };
    let generate = |yaml: &str| {
        empty_copy("json_6_9", &package);
        let write = |file: &str, text: &str| {
            let path = package.join(file);
            fs::create_dir_all(path.parent().unwrap()).unwrap();
            fs::write(path, text).unwrap();
        };
        write("lib/a.dart", &model("", "a", ""));
        write("lib/skipped/b.dart", &model("", "b", ""));
        write("lib/skipped/kind.dart", "enum Kind { a }\n");
        let import = "import 'skipped/kind.dart';\n";
        write("lib/c.dart", &model(import, "c", "Kind? kind;"));
        write("example/d.dart", &model("", "d", ""));
        write("other/e.dart", &model("", "e", ""));
        write("build.yaml", yaml);
        let run = drr(&["build"], &package);
        let files = ["lib/a", "lib/skipped/b", "lib/c", "example/d", "other/e"];
        let exists = |f: &&str| package.join(format!("{f}.g.dart")).exists();
        let outputs: Vec<&str> = files.into_iter().filter(exists).collect();
        let a = fs::read_to_string(package.join("lib/a.g.dart")).unwrap();
        (outputs.join(" "), a, String::from_utf8(run.stderr).unwrap())
    };
    let (outputs, a, errors) = generate(
        "targets:\n  $default:\n    sources:\n      exclude: ['example/**', 'lib/skipped/**']\n    \
         builders:\n      json_serializable:\n        options: {field_rename: snake}\n        \
         dev_options: {field_rename: kebab}\n        release_options: {field_rename: pascal}\n",
    );
    assert_eq!(outputs, "lib/a");
    assert!(a.contains("'some-name'"), "{a}");
    // For build_runner, there is no `kind.dart`.
    assert!(errors.contains("✗ lib/c.g.dart\n"), "{errors}");
    let (outputs, a, errors) = generate(
        "targets:\n  $default:\n    sources: ['lib/**', 'other/**', $package$]\n    builders:\n      \
         json_serializable:\n        generate_for: []\n\
         global_options:\n  json_serializable:\n    options: {field_rename: snake}\n",
    );
    assert_eq!(outputs, "lib/a lib/skipped/b lib/c other/e");
    assert!(a.contains("'some_name'"), "{a}");
    assert_eq!(errors, "");
}

/// For the analyzer, this is an error of the parser from 6.3.0.
#[test]
fn wrong_directives_in_doc_comments() {
    for (fixture, is_error) in [("json_6_9", true), ("json_6_5", false)] {
        let package = copy(&format!("doc_{fixture}"));
        empty_copy(fixture, &package);
        let code = "import 'package:json_annotation/json_annotation.dart';\npart 'a.g.dart';\n\
                    /// {@end-tool}\n@JsonSerializable()\nclass Doc { int? a; }\n";
        fs::write(package.join("lib/a.dart"), code).unwrap();
        let run = drr(&["build"], &package);
        let errors = String::from_utf8_lossy(&run.stderr);
        assert_eq!(errors.contains("line 3: "), is_error, "{errors}");
        assert_eq!(package.join("lib/a.g.dart").exists(), !is_error);
    }
}

#[test]
fn a_missing_part_directive_is_reported() {
    let package = copy("without_part");
    empty_copy("freezed_2_5", &package);
    let code = FREEZED.replace("part 'a", "// part 'a");
    fs::write(package.join("lib/a.dart"), &code).unwrap();
    fs::write(package.join("lib/b.dart"), "class A {}\n").unwrap();
    let run = drr(&["build"], &package);
    let errors = String::from_utf8_lossy(&run.stderr);
    assert!(run.status.success(), "{errors}");
    assert_eq!(
        errors,
        "! lib/a.freezed.dart is not generated: its library needs `part 'a.freezed.dart';`\n\n"
    );
    assert!(!package.join("lib/a.freezed.dart").exists());
}

/// A `.g.dart` file that also has a part of another generator.
#[test]
fn parts_of_other_generators_are_not_lost() {
    let package = copy("foreign");
    empty_copy("retrofit_7_0", &package);
    let other = package.join("other");
    fs::create_dir_all(other.join("lib")).unwrap();
    fs::write(
        other.join("lib/other.dart"),
        "class Other { const Other(); }\n",
    )
    .unwrap();
    fs::write(
        other.join("build.yaml"),
        "builders:\n  other:\n    import: x\n    builder_factories: [x]\n    \
         build_extensions: {.dart: [.other.g.part]}\n    auto_apply: dependents\n",
    )
    .unwrap();
    let config = package.join(".dart_tool/package_config.json");
    let text = fs::read_to_string(&config).unwrap();
    let entry = "\"packages\": [{\"name\": \"other\", \"rootUri\": \"../other\", \
                 \"packageUri\": \"lib/\", \"languageVersion\": \"3.0\"},";
    let changed = text.replacen("\"packages\": [", entry, 1);
    assert_ne!(text, changed);
    fs::write(&config, changed).unwrap();
    let source = |name: &str, annotation: &str| {
        let text = format!(
            "import 'package:dio/dio.dart';\nimport 'package:other/other.dart';\n\
             import 'package:retrofit/retrofit.dart';\npart '{name}.g.dart';\n\
             @RestApi()\nabstract class Api {{}}\n{annotation}\nclass B {{}}\n"
        );
        fs::write(package.join(format!("lib/{name}.dart")), text).unwrap();
    };
    source("alone", "");
    source("mixed", "@Other()");
    // As mobx: no annotation.
    source("named", "class Store = Object with _$Store; class D {}");
    source("commented", "// See _$Store.");
    source("present", "");
    let part = "// GENERATED CODE\n// ****\n// StoreGenerator\n// ****\nmixin _$X {}\n";
    fs::write(package.join("lib/present.g.dart"), part).unwrap();
    let run = drr(&["build"], &package);
    let errors = String::from_utf8_lossy(&run.stderr);
    assert!(
        errors.contains("✗ lib/named.g.dart\n  nothing here generates `_$Store`"),
        "{errors}"
    );
    assert!(errors.contains("✗ lib/present.g.dart\n  the present file has a part of StoreGen"));
    assert_eq!(
        fs::read_to_string(package.join("lib/present.g.dart")).unwrap(),
        part
    );
    assert!(package.join("lib/commented.g.dart").exists());
    assert!(
        errors.contains("lib/mixed.g.dart") && errors.contains("other:other"),
        "{errors}"
    );
    assert!(!errors.contains("alone"), "{errors}");
    assert!(package.join("lib/alone.g.dart").exists());
    assert!(!package.join("lib/mixed.g.dart").exists());
}

/// As [parts_of_other_generators_are_not_lost], for a builder of the package
/// itself. One that is only for the dependents of the package does not run here.
#[test]
fn parts_of_own_builders_are_not_lost() {
    let package = copy("own_builder");
    empty_copy("retrofit_7_0", &package);
    let write = |file: &str, text: &str| fs::write(package.join(file), text).unwrap();
    write("lib/mark.dart", "class Mark { const Mark(); }\n");
    let source = |name: &str, annotation: &str| {
        write(
            &format!("lib/{name}.dart"),
            &format!(
                "import 'package:retrofit/retrofit.dart';\nimport 'package:dio/dio.dart';\n\
                 import 'mark.dart';\npart '{name}.g.dart';\n\
                 @RestApi()\nabstract class Api {{}}\n{annotation}\nclass B {{}}\n"
            ),
        );
    };
    source("own_alone", "");
    source("own_mixed", "@Mark()");
    let old = fs::read_to_string(package.join("build.yaml")).unwrap_or_default();
    let run = |auto_apply: &str, target: &str| {
        for name in ["own_alone", "own_mixed"] {
            let _ = fs::remove_file(package.join(format!("lib/{name}.g.dart")));
        }
        assert!(!old.contains("builders:"), "{old}");
        write(
            "build.yaml",
            &format!(
                "builders:\n  mark:\n    import: x\n    builder_factories: [x]\n    \
                 build_extensions: {{.dart: [.mark.g.part]}}\n    auto_apply: {auto_apply}\n\
                 {target}"
            ),
        );
        let run = drr(&["build"], &package);
        let errors = String::from_utf8_lossy(&run.stderr).into_owned();
        assert!(package.join("lib/own_alone.g.dart").exists(), "{errors}");
        let is_written = package.join("lib/own_mixed.g.dart").exists();
        assert_eq!(is_written, !errors.contains("lib/own_mixed.g.dart"));
        is_written
    };
    let named = "targets: {$default: {builders: {':mark': {enabled: true}}}}\n";
    assert!(!run("root_package", ""));
    assert!(!run("all_packages", ""));
    assert!(!run("none", named));
    assert!(!run("dependents", named));
    assert!(run("none", ""));
    assert!(run("dependents", ""));
}

/// `retrofit_generator` can only see `toJson` of the freezed class when freezed
/// runs first.
#[test]
fn without_build_runner_the_order_is_the_current_one() {
    let package = copy("order");
    empty_copy("retrofit_7_0", &package);
    let lock = package.join("pubspec.lock");
    let text = fs::read_to_string(&lock).unwrap();
    let without = {
        let (start, rest) = text.split_once("  build_runner:\n").unwrap();
        let next = rest.lines().take_while(|l| l.starts_with("    "));
        let length: usize = next.map(|l| l.len() + 1).sum();
        format!("{start}{}", &rest[length..])
    };
    let older = |package: &str, version: &str, text: &str| {
        let (start, rest) = text.split_once(&format!("\n  {package}:\n")).unwrap();
        let (entry, end) = rest.split_once("version: \"").unwrap();
        let end = end.split_once('"').unwrap().1;
        format!("{start}\n  {package}:\n{entry}version: \"{version}\"{end}")
    };
    let old = older("graphs", "2.2.0", &older("build_runner", "2.3.3", &text));
    fs::write(&lock, &without).unwrap();
    let api = |body: &str| {
        format!(
            "import 'package:dio/dio.dart';\nimport 'package:retrofit/retrofit.dart';\n\
             import 'package:freezed_annotation/freezed_annotation.dart';\n\
             part 'api.g.dart';\npart 'api.freezed.dart';\n\
             @freezed class A with _$A {{ const factory A(int a) = _A; \
             factory A.fromJson(Map<String, dynamic> json) => _$AFromJson(json); }}\n\
             @RestApi() abstract class Api {{ {body} }}\n"
        )
    };
    let source = package.join("lib/api.dart");
    let run = |options: &[&str]| {
        let mut all = vec!["build", "--build-filter", "lib/api.g.dart"];
        all.extend(options);
        let result = drr(&all, &package);
        let output = fs::read_to_string(package.join("lib/api.g.dart")).unwrap_or_default();
        (String::from_utf8(result.stderr).unwrap(), output)
    };

    fs::write(&source, api("@GET('/') Future<int> m();")).unwrap();
    let (error, output) = run(&[]);
    assert!(
        error.is_empty() && output.contains("Future<int> m()"),
        "{error}"
    );

    fs::write(&source, api("@POST('/') Future<void> m(@Body() A a);")).unwrap();
    let [removed, current, old] = [&without, &text, &old].map(|text| {
        fs::write(&lock, text).unwrap();
        let (error, output) = run(&[]);
        assert!(error.is_empty(), "{error}");
        assert_eq!(output, { run(&["--no-cache"]).1 });
        output
    });
    assert_eq!(removed, current);
    assert_ne!(removed, old);
}

/// Without a terminal: no colors, and no line that is drawn again.
#[test]
fn the_log() {
    let package = copy("log");
    empty_copy("json_6_9", &package);
    let model = |name: &str| {
        format!(
            "import 'package:json_annotation/json_annotation.dart';\npart '{name}.g.dart';\n\
             @JsonSerializable()\nclass Model {{ int? {name}; }}\n"
        )
    };
    for name in ["a", "b"] {
        fs::write(package.join(format!("lib/{name}.dart")), model(name)).unwrap();
    }
    let run = |arguments: &[&str]| {
        let run = drr(arguments, &package);
        let text = String::from_utf8(run.stdout).unwrap();
        assert!(!text.contains(['\x1b', '\r']), "{text}");
        // The times differ.
        let time = |line: &str| match line.rsplit_once(" in ") {
            Some((start, _)) => start.to_owned(),
            None if line.starts_with("  ✓") => line
                .split_whitespace()
                .take(4)
                .collect::<Vec<_>>()
                .join(" "),
            None => line.to_owned(),
        };
        let lines: Vec<String> = text.lines().map(time).collect();
        (lines, String::from_utf8(run.stderr).unwrap())
    };
    let (lines, errors) = run(&["build"]);
    assert_eq!(errors, "");
    assert!(lines[0].starts_with("drr "), "{lines:?}");
    assert!(lines[1].contains("json_serializable 6."), "{lines:?}");
    assert!(lines[3].starts_with("✓ Read "), "{lines:?}");
    assert_eq!(lines[4], "✓ Analyzed 2 libraries");
    assert_eq!(lines[5], "✓ Generated 2 libraries");
    assert_eq!(
        lines[6..],
        [
            "",
            "  + lib/a.g.dart",
            "  + lib/b.g.dart",
            "",
            "✓ 2 files written"
        ]
    );

    assert_eq!(run(&["build"]).0, ["✓ Up to date · 2 files"]);
    assert_eq!(run(&["build", "--quiet"]), (Vec::new(), String::new()));
    fs::write(package.join("lib/b.g.dart"), "").unwrap();
    fs::remove_file(package.join("lib/a.g.dart")).unwrap();
    let list = ["", "  + lib/a.g.dart", "  ~ lib/b.g.dart", ""];
    let (lines, _) = run(&["check"]);
    assert_eq!(lines[..4], list);
    assert_eq!(lines[4..], ["✗ 1 differ, 1 missing"]);
    let (lines, _) = run(&["build"]);
    assert_eq!(lines[..4], list);
    assert_eq!(lines[4..], ["✓ 1 changed, 1 new"]);
}

/// What `build_runner` sees of a package.
#[cfg(unix)]
#[test]
fn structure_of_the_package() {
    let root = copy("structure");
    let package = root.join("member");
    empty_copy("json_6_9", &package);
    let write = |file: &str, text: &str| {
        let path = package.join(file);
        fs::create_dir_all(path.parent().unwrap()).unwrap();
        fs::write(path, text).unwrap();
    };
    let model = |import: &str, name: &str, field: &str| {
        format!(
            "import 'package:json_annotation/json_annotation.dart';\n{import}\
             part '{name}.g.dart';\n@JsonSerializable()\nclass A {{ {field} }}\n"
        )
    };
    // Not in the default folders: to build_runner, it does not exist.
    write("scripts/kind.dart", "enum Kind { a }\n");
    write("scripts/hidden.dart", &model("", "hidden", "int? a;"));
    let import = "import '../scripts/kind.dart';\n";
    write("test/unknown.dart", &model(import, "unknown", "Kind? k;"));
    write("lib/a.dart", &model("", "a", "int? someName;"));
    // A lock file of Emacs, and data of macOS.
    std::os::unix::fs::symlink("user@host.1", package.join("lib/.#a.dart")).unwrap();
    fs::write(package.join("lib/._a.dart"), [0xff, 0xfe, 0]).unwrap();
    // A member of a workspace: the parent has the resolved packages.
    let pubspec = fs::read_to_string(package.join("pubspec.yaml")).unwrap();
    write("pubspec.yaml", &format!("{pubspec}resolution: workspace\n"));
    fs::rename(package.join("pubspec.lock"), root.join("pubspec.lock")).unwrap();
    let _ = fs::remove_dir_all(root.join(".dart_tool"));
    fs::rename(package.join(".dart_tool"), root.join(".dart_tool")).unwrap();

    let exists = |file: &str| package.join(file).exists();
    let run = drr(&["build"], &package);
    let errors = String::from_utf8(run.stderr).unwrap();
    assert!(errors.contains("✗ test/unknown.g.dart"), "{errors}");
    assert!(exists("lib/a.g.dart"), "{errors}");
    assert!(!exists("scripts/hidden.g.dart"));

    let name = pubspec
        .lines()
        .find_map(|l| l.strip_prefix("name: "))
        .unwrap();
    write(
        &format!("{name}.build.yaml"),
        "additional_public_assets: ['scripts/**']\ntargets:\n  $default:\n    builders:\n      \
         json_serializable:\n        options: {field_rename: snake}\n",
    );
    let run = drr(&["build"], &package);
    assert_eq!(String::from_utf8(run.stderr).unwrap(), "");
    assert!(exists("scripts/hidden.g.dart") && exists("test/unknown.g.dart"));
    let code = fs::read_to_string(package.join("lib/a.g.dart")).unwrap();
    assert!(code.contains("'some_name'"), "{code}");

    for wrong in [
        "target: {}",
        "targets: {other: {}}",
        "targets: {$default: {source: []}}",
    ] {
        write(&format!("{name}.build.yaml"), wrong);
        assert_eq!(drr(&["build"], &package).status.code(), Some(1), "{wrong}");
    }
    write(&format!("{name}.build.yaml"), "");

    // Also the files of dependencies count, and those that replace them.
    for wrong in ["targets: [ sources", "nokey: 1", "targets: {other: {}}"] {
        write("json_annotation.build.yaml", wrong);
        assert_eq!(drr(&["build"], &package).status.code(), Some(1), "{wrong}");
    }
    write("json_annotation.build.yaml", "{}");
    assert_eq!(drr(&["build"], &package).status.code(), Some(1)); // `test/unknown.dart`
    fs::remove_file(package.join("test/unknown.dart")).unwrap();
    assert_eq!(drr(&["build"], &package).status.code(), Some(0));
    // Without its builder.
    write("json_serializable.build.yaml", "{}");
    write("lib/b.dart", &model("", "b", "int? a;"));
    drr(&["build"], &package);
    assert!(!exists("lib/b.g.dart"));
}

/// A package with flutter_gen and one image, and no other generator.
fn assets_package(name: &str) -> PathBuf {
    let package = copy(name);
    empty_copy("flutter_gen_camel", &package);
    let write = |file: &str, text: &str| {
        let path = package.join(file);
        fs::create_dir_all(path.parent().unwrap()).unwrap();
        fs::write(path, text).unwrap();
    };
    write("images/one.png", "");
    write(
        "pubspec.yaml",
        "name: my_app\nenvironment:\n  sdk: '>=3.0.0 <4.0.0'\n\
         flutter:\n  assets:\n    - images/\n  fonts:\n    - family: Lato\n",
    );
    package
}

#[test]
fn flutter_gen_without_other_generators() {
    let package = assets_package("flutter_gen_alone");
    let assets = package.join("lib/gen/assets.gen.dart");
    let run = |arguments: &[&str]| drr(arguments, &package).status.success();
    assert!(run(&["build", "--build-filter", "lib/gen/f*"]));
    assert!(package.join("lib/gen/fonts.gen.dart").exists());
    assert!(!assets.exists());
    assert!(!run(&["check"]));
    assert!(run(&["build"]));
    assert!(run(&["check"]));
    fs::write(package.join("images/two.png"), "").unwrap();
    assert!(!run(&["check"]));
    assert!(run(&["build"]));
    let text = fs::read_to_string(&assets).unwrap();
    assert!(text.contains("static const $ImagesGen images"), "{text}");
    assert!(text.contains("AssetGenImage get two"), "{text}");

    // What the original cannot write either.
    fs::write(package.join("images/new.png"), "").unwrap();
    let result = drr(&["build"], &package);
    let errors = String::from_utf8_lossy(&result.stderr);
    assert!(!result.status.success());
    assert!(errors.contains("does not parse"), "{errors}");
    assert_eq!(fs::read_to_string(&assets).unwrap(), text);
}

/// `drr` before 1.3.0 did nothing for flutter_gen, so this is no error.
#[test]
fn an_old_flutter_gen_is_a_warning() {
    let package = assets_package("flutter_gen_old");
    drr_testing::lock_version(&package, "flutter_gen_runner", "5.8.0");
    let result = drr(&["build"], &package);
    let errors = String::from_utf8_lossy(&result.stderr);
    assert!(result.status.success(), "{errors}");
    assert!(
        errors.contains("flutter_gen_runner 5.8.0 is not"),
        "{errors}"
    );
    assert!(!package.join("lib/gen").exists());
}

/// The other generators of a package with an older auto_route still run.
#[test]
fn an_old_auto_route_is_a_warning() {
    let package = copy("auto_route_old");
    empty_copy("json_6_14", &package);
    let lock = package.join("pubspec.lock");
    let text = fs::read_to_string(&lock).unwrap();
    let entry = "packages:\n  auto_route_generator:\n    dependency: \"direct dev\"\n    \
                 source: hosted\n    version: \"8.0.0\"\n";
    fs::write(&lock, text.replacen("packages:\n", entry, 1)).unwrap();
    fs::create_dir(package.join("old")).unwrap();
    let config = package.join(".dart_tool/package_config.json");
    let text = fs::read_to_string(&config).unwrap();
    let entry = "\"packages\": [\n    {\"name\": \"auto_route_generator\", \"rootUri\": \"../old\", \
                 \"packageUri\": \"lib/\", \"languageVersion\": \"3.0\"},";
    fs::write(&config, text.replacen("\"packages\": [", entry, 1)).unwrap();
    let code = "import 'package:json_annotation/json_annotation.dart';\npart 'a.g.dart';\n\
                @JsonSerializable() class A { int a = 1; }\n";
    fs::write(package.join("lib/a.dart"), code).unwrap();
    let result = drr(&["build"], &package);
    let errors = String::from_utf8_lossy(&result.stderr);
    assert!(result.status.success(), "{errors}");
    assert!(
        errors.contains("auto_route_generator 8.0.0 is not supported"),
        "{errors}"
    );
    assert!(package.join("lib/a.g.dart").exists());
}

/// With another version of go_router_builder, only the files that have its
/// annotations are refused, as those of other builders are.
#[test]
fn another_go_router_is_a_foreign_builder() {
    let package = copy("go_router_old");
    empty_copy("go_router_primary", &package);
    drr_testing::lock_version(&package, "go_router_builder", "3.3.1");
    let write = |name: &str, code: &str| {
        let text = format!(
            "import 'package:go_router/go_router.dart';\n\
             import 'package:json_annotation/json_annotation.dart';\npart '{name}.g.dart';\n\
             @JsonSerializable() class J {{ int a = 1; }}\n{code}\n"
        );
        fs::write(package.join(format!("lib/{name}.dart")), text).unwrap();
    };
    write("json", "");
    let route = "@TypedGoRoute<R>(path: '/') class R extends GoRouteData with $R {}";
    write("route", route);
    write("present", "");
    let section = "// GENERATED\n// ****\n// GoRouterGenerator\n// ****\nmixin $R {}\n";
    fs::write(package.join("lib/present.g.dart"), section).unwrap();
    let result = drr(&["build"], &package);
    let errors = String::from_utf8_lossy(&result.stderr);
    assert!(package.join("lib/json.g.dart").exists(), "{errors}");
    assert!(!package.join("lib/route.g.dart").exists());
    assert!(
        errors.contains("from package:go_router, and these builders are not ported"),
        "{errors}"
    );
    assert!(errors.contains("has a part of GoRouterGen"), "{errors}");

    drr_testing::lock_version(&package, "go_router_builder", "4.5.5");
    fs::remove_file(package.join("lib/present.g.dart")).unwrap();
    let result = drr(&["build"], &package);
    let errors = String::from_utf8_lossy(&result.stderr);
    assert!(result.status.success(), "{errors}");
    let file = fs::read_to_string(package.join("lib/route.g.dart")).unwrap();
    let place = |name: &str| file.find(name).unwrap();
    assert!(place("// GoRouterGenerator") < place("// JsonSerializableGenerator"));
}

/// hive_generator and hive_ce_generator write sections with the same name. A
/// package without both can have files of a fork.
#[test]
fn hive_sections_of_others_stay() {
    let line = format!("// {}\n", "*".repeat(74));
    let code = format!(
        "// GENERATED CODE - DO NOT MODIFY BY HAND\n\npart of 'a.dart';\n\n\
         {line}// TypeAdapterGenerator\n{line}\nclass AAdapter {{}}\n"
    );
    for (name, fixture, stays) in [("other", "json_6_9", true), ("hive", "hive_2_0", false)] {
        let package = copy(&format!("section_{name}"));
        empty_copy(fixture, &package);
        fs::write(package.join("lib/a.dart"), "part 'a.g.dart';\nclass A {}\n").unwrap();
        let output = package.join("lib/a.g.dart");
        fs::write(&output, &code).unwrap();
        let run = drr(&["build"], &package);
        assert_eq!(output.exists(), stays, "{name}: {run:?}");
    }
}
