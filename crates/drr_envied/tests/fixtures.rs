use std::fs;
use std::path::Path;

use drr_testing::{compare, empty_copy, error_of, fixture, generate};

/// Also `secure.g.dart`, which the original wrote with random keys: the
/// generator must accept it.
#[test]
fn envied_1_1() {
    compare("envied_1_1", ".g.dart", &[drr_envied::load], &[]);
}

#[test]
fn envied_0_5() {
    compare("envied_0_5", ".g.dart", &[drr_envied::load], &[]);
}

#[test]
fn envied_0_3() {
    compare("envied_0_3", ".g.dart", &[drr_envied::load], &[]);
}

#[test]
fn envied_options() {
    compare("envied_options", ".g.dart", &[drr_envied::load], &[]);
}

/// Several files, and those that `build_runner` cannot read.
#[test]
fn envied_1_3() {
    compare("envied_1_3", ".g.dart", &[drr_envied::load], &[]);
}

#[test]
fn envied_primary() {
    compare("envied_primary", ".g.dart", &[drr_envied::load], &[]);
}

#[test]
fn envied_options_new() {
    compare("envied_options_new", ".g.dart", &[drr_envied::load], &[]);
}

/// Since 1.3.6, a file must be in the `sources` of the package.
#[test]
fn files_that_are_not_sources() {
    let package = Path::new(env!("CARGO_TARGET_TMPDIR")).join("envied_sources");
    empty_copy("envied_1_3", &package);
    for (i, options) in ["", ", requireEnvFile: true"].iter().enumerate() {
        let source = format!(
            "import 'package:envied/envied.dart';\npart 'c{i}.g.dart';\n\
             @Envied(path: 'root.env'{options})\nabstract class A {{\n\
             @EnviedField()\nstatic final String text;\n}}\n"
        );
        fs::write(package.join(format!("lib/c{i}.dart")), source).unwrap();
    }
    fs::write(package.join("root.env"), "text=1\n").unwrap();
    let results = generate(&package, &package, &[drr_envied::load]);
    for i in 0..2 {
        let error = error_of(&results, &format!("lib/c{i}.g.dart"));
        assert!(error.contains("not in the `sources`"), "{error}");
    }
}

/// Without a file to take the keys from, the seed must give the same keys.
#[test]
fn seeded_keys() {
    let package = fixture("envied_1_1");
    let nowhere = Path::new(env!("CARGO_TARGET_TMPDIR")).join("none");
    let results = generate(&package, &nowhere, &[drr_envied::load]);
    let output = "lib/plain/seeded.g.dart";
    let result = results.into_iter().find(|r| r.0 == output).unwrap();
    let expected = fs::read_to_string(package.join(output)).unwrap();
    assert_eq!(result.1.unwrap().unwrap(), expected);
}

/// Types that only newer releases know.
#[test]
fn old_versions_refuse_new_types() {
    let package = Path::new(env!("CARGO_TARGET_TMPDIR")).join("envied_old");
    empty_copy("envied_0_5", &package);
    let lock = package.join("pubspec.lock");
    let text = fs::read_to_string(&lock).unwrap();
    let old = text.replace("version: \"0.5.2\"", "version: \"0.5.0\"");
    assert_ne!(text, old);
    fs::write(&lock, old).unwrap();
    fs::write(package.join("a.env"), "v=1\n").unwrap();
    for (i, field) in ["Uri v;", "DateTime v;", "@O() num v;"].iter().enumerate() {
        let obfuscate = field.contains("@O()");
        let source = format!(
            "import 'package:envied/envied.dart';\npart 'c{i}.g.dart';\n\
             @Envied(path: 'a.env', obfuscate: {obfuscate})\nabstract class A {{\n\
             @EnviedField()\nstatic final {}\n}}\n",
            field.replace("@O() ", "")
        );
        fs::write(package.join(format!("lib/c{i}.dart")), source).unwrap();
    }
    let results = generate(&package, &package, &[drr_envied::load]);
    for i in 0..3 {
        let error = error_of(&results, &format!("lib/c{i}.g.dart"));
        assert!(error.contains("cannot handle the type"), "{error}");
    }
}

#[test]
fn only_classes_can_have_the_annotation() {
    let package = Path::new(env!("CARGO_TARGET_TMPDIR")).join("envied_classes");
    empty_copy("envied_1_1", &package);
    fs::write(package.join("a.env"), "v=1\n").unwrap();
    let others = ["enum E { a }", "mixin M {}", "const c = 1;", "void f() {}"];
    for (i, code) in others.iter().enumerate() {
        let source = format!(
            "import 'package:envied/envied.dart';\npart 'c{i}.g.dart';\n\
             @Envied(path: 'a.env')\n{code}\n"
        );
        fs::write(package.join(format!("lib/c{i}.dart")), source).unwrap();
    }
    let results = generate(&package, &package, &[drr_envied::load]);
    for i in 0..others.len() {
        let error = error_of(&results, &format!("lib/c{i}.g.dart"));
        assert!(error.contains("only for classes"), "{error}");
    }
}

/// Without a file, or when the file is wrong, the keys are new.
#[test]
fn random_keys() {
    let package = fixture("envied_1_1");
    let target = Path::new(env!("CARGO_TARGET_TMPDIR")).join("keys");
    let _ = fs::remove_dir_all(&target);
    let output = "lib/secure/secure.g.dart";
    let secure = || {
        let results = generate(&package, &target, &[drr_envied::load]);
        let result = results.into_iter().find(|r| r.0 == output).unwrap();
        result.1.unwrap().unwrap()
    };
    let first = secure();
    assert_ne!(first, secure());

    let file = target.join(output);
    fs::create_dir_all(file.parent().unwrap()).unwrap();
    fs::write(&file, &first).unwrap();
    assert_eq!(first, secure());

    // A changed byte of the data is another value.
    let changed = first.replacen("_enviedkeynumber ^ ", "_enviedkeynumber ^ 1", 1);
    assert_ne!(first, changed);
    fs::write(&file, &changed).unwrap();
    let rebuilt = secure();
    assert!(rebuilt != changed && rebuilt != first);
}

/// Errors name the field and never show the value.
#[test]
fn envied_errors_hide_values() {
    let package = Path::new(env!("CARGO_TARGET_TMPDIR")).join("envied_refused");
    empty_copy("envied_1_1", &package);
    fs::write(
        package.join("a.env"),
        "v=s3cret value\nq=s3cret'x\nd=s3cret$\n",
    )
    .unwrap();
    let cases = [
        ("int v;", "", "field v: Type `int` does not align"),
        ("bool v;", "obfuscate: true", "field v: Type `bool`"),
        ("DateTime v;", "", "field v: Type `DateTime`"),
        ("E v;", "", "Possible values are: `one`, `two`"),
        ("List<int> v;", "", "Type `List<int>` is not one of them"),
        (
            "String missing;",
            "",
            "field missing: Environment variable not found",
        ),
        ("Missing v;", "", "types to be explicitly declared"),
        ("String q;", "rawString: true", "single quote"),
        ("String d;", "", "does not parse"),
        (
            "String v;",
            "environment: true",
            "System environment variable",
        ),
    ];
    for (i, (field, options, _)) in cases.iter().enumerate() {
        let source = format!(
            "import 'package:envied/envied.dart';\npart 'case_{i}.g.dart';\n\
             enum E {{ one, two }}\n@Envied(path: 'a.env')\nabstract class A {{\n\
             @EnviedField({options})\nabstract final {field}\n}}\n"
        );
        fs::write(package.join(format!("lib/case_{i}.dart")), source).unwrap();
    }
    let source = "import 'package:envied/envied.dart';\npart 'no_file.g.dart';\n\
                  @Envied(path: 'none.env', requireEnvFile: true)\nabstract class A {}\n";
    fs::write(package.join("lib/no_file.dart"), source).unwrap();
    let results = generate(&package, &package, &[drr_envied::load]);
    for (output, result) in &results {
        let error = result.as_ref().map(|_| ()).unwrap_err();
        assert!(!format!("{error:#}").contains("s3cret"), "{output}");
    }
    for (i, (field, _, message)) in cases.iter().enumerate() {
        let error = error_of(&results, &format!("lib/case_{i}.g.dart"));
        assert!(error.contains(message), "{field}: {error}");
    }
    assert!(error_of(&results, "lib/no_file.g.dart").contains("doesn't exist at `none.env`"));
}
