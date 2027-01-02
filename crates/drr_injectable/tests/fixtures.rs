use std::fs;
use std::path::Path;

use drr_testing::{Load, compare, empty_copy, error_of, generate};

const LOAD: &[Load] = &[drr_injectable::load];

#[test]
fn injectable_2_6() {
    compare("injectable_2_6", ".config.dart,.module.dart", LOAD, &[]);
}

#[test]
fn injectable_3_0() {
    compare("injectable_3_0", ".config.dart,.module.dart", LOAD, &[]);
}

#[test]
fn injectable_3_1() {
    compare("injectable_3_1", ".config.dart,.module.dart", LOAD, &[]);
}

#[test]
fn injectable_primary() {
    compare("injectable_primary", ".config.dart,.module.dart", LOAD, &[]);
}

/// What 3.0 refuses, and the original of that version too.
#[test]
fn wrong_code_for_3_0() {
    let folder = Path::new(env!("CARGO_TARGET_TMPDIR")).join("wrong_code_3_0");
    empty_copy("injectable_3_0", &folder);
    let cases = [
        (
            "@module abstract class M { @Injectable(as: A) B b() => B(); } class B {}",
            "not a subtype",
        ),
        (
            "@dev @injectable class B { B(C c); } @prod @injectable class C {}",
            "each other",
        ),
        ("@injectable class B { B._(); }", "unnamed constructor"),
        (
            "@injectable class B {} @module abstract class M { B get b; }",
            "more than once",
        ),
    ];
    for (i, (code, _)) in cases.iter().enumerate() {
        let code = format!(
            "import 'package:injectable/injectable.dart';\nclass A {{}}\n\
             @InjectableInit(generateForDir: ['lib/c{i}'])\nvoid main() {{}}\n{code}\n"
        );
        fs::create_dir_all(folder.join(format!("lib/c{i}"))).unwrap();
        fs::write(folder.join(format!("lib/c{i}/a.dart")), code).unwrap();
    }
    let results = generate(&folder, &folder, LOAD);
    for (i, (code, message)) in cases.iter().enumerate() {
        let name = format!("lib/c{i}/a.injectable.json");
        let output = if results.iter().any(|r| r.0 == name) {
            name
        } else {
            format!("lib/c{i}/a.config.dart")
        };
        let error = error_of(&results, &output);
        assert!(error.contains(message), "{code}: {error}");
    }
}

/// With riverpod, whose code only some of the libraries see.
#[test]
fn injectable_options() {
    let load = &[drr_injectable::load, drr_riverpod::load];
    compare("injectable_options", ".config.dart,.g.dart", load, &[]);
}

/// The module that a build writes is not there for the same build.
#[test]
fn own_module() {
    let folder = Path::new(env!("CARGO_TARGET_TMPDIR")).join("own_module");
    empty_copy("injectable_2_6", &folder);
    let import = "import 'package:injectable/injectable.dart';\n";
    let files = [
        (
            "a.dart",
            "@InjectableInit.microPackage(generateForDir: ['lib/a'])\nvoid a() {}",
        ),
        (
            "b.dart",
            "@InjectableInit(generateForDir: ['lib/b'])\nvoid b() {}",
        ),
    ];
    for (name, code) in files {
        fs::write(folder.join("lib").join(name), format!("{import}{code}\n")).unwrap();
    }
    let build = || -> Vec<(String, String)> {
        let results = generate(&folder, &folder, LOAD).into_iter();
        results.map(|(o, r)| (o, r.unwrap().unwrap())).collect()
    };
    let first = build();
    assert_eq!(first.len(), 2);
    for (output, content) in &first {
        fs::write(folder.join(output), content).unwrap();
    }
    assert_eq!(build(), first);

    // A module with an error is not used, and neither is an old one.
    let config = |results: &[(String, anyhow::Result<Option<String>>)]| {
        let found = results.iter().find(|r| r.0 == "lib/b.config.dart");
        let result = found.unwrap().1.as_ref();
        result.unwrap().as_ref().unwrap().clone()
    };
    let module = "a.module.dart";
    assert!(config(&generate(&folder, &folder, LOAD)).contains(module));
    let init = fs::read_to_string(folder.join("lib/a.dart")).unwrap();
    fs::create_dir_all(folder.join("lib/a")).unwrap();
    let scoped =
        format!("{import}@Scope('s')\n@injectable\nclass S {{}}\n@injectable\nclass T {{}}\n");
    fs::write(folder.join("lib/a/s.dart"), scoped).unwrap();
    let results = generate(&folder, &folder, LOAD);
    assert!(error_of(&results, "lib/a.module.dart").contains("scopes"));
    assert!(!config(&results).contains(module));
    fs::remove_file(folder.join("lib/a/s.dart")).unwrap();
    let without = init.replace("@Inj", "// @Inj");
    fs::write(folder.join("lib/a.dart"), without).unwrap();
    assert!(!config(&generate(&folder, &folder, LOAD)).contains(module));
}

/// What the original refuses.
#[test]
fn wrong_code() {
    let folder = Path::new(env!("CARGO_TARGET_TMPDIR")).join("wrong_code");
    empty_copy("injectable_2_6", &folder);
    let cases = [
        ("@module class M {}", "abstract class"),
        (
            "@module abstract class M { E get e; } enum E { a }",
            "not a class element",
        ),
        (
            "@module abstract class M { A get a; set b(int x) {} }",
            "not a class element",
        ),
        ("@injectable abstract class B {}", "abstract and can not"),
        ("@Injectable(as: A) class B {}", "not a subtype"),
        (
            "@injectable class B { @disposeMethod void d() {} }",
            "dispose method",
        ),
        (
            "@singleton class B { @disposeMethod void d(int a) {} }",
            "required arguments",
        ),
        (
            "@singleton class B { B(@factoryParam int a); }",
            "only factories",
        ),
        (
            "@injectable class B { B(@factoryParam int a, @factoryParam int b, @factoryParam int c); }",
            "max number",
        ),
        (
            "@injectable @preResolve class B { B(@factoryParam int a); }",
            "pre-resolved",
        ),
        (
            "@injectable class B { B(void Function() a); }",
            "function type",
        ),
        (
            "@injectable class B { B(@ignoreParam int a); }",
            "must be optional",
        ),
        (
            "@singleton class B { @postConstruct static void p() {} }",
            "PostConstruct",
        ),
        (
            "@Singleton(dispose: d) class B {} void d(A a) {}",
            "same signature",
        ),
        ("@injectable class B { B.named(); }", "unnamed constructor"),
        ("@nope class B {}", "cannot resolve an annotation"),
        (
            "@injectable class B { B(C c); } @injectable class C { C(B b); }",
            "each other",
        ),
        (
            "@injectable class B {} @module abstract class M { B get b; }",
            "more than once",
        ),
        (
            "@Injectable(env: ['a']) class B {} @module abstract class M { \
             @Injectable(env: ['b']) Future<B> get b async => B(); }",
            "all be async",
        ),
        ("@Named('http://x') @injectable class B {}", "comment"),
        ("@InjectableInit() void other() {}", "only have one"),
        (
            "@injectable class B { B(A a); } const init = 1;",
            "missing dependencies",
        ),
    ];
    for (i, (code, _)) in cases.iter().enumerate() {
        let code = format!(
            "import 'package:injectable/injectable.dart';\nclass A {{}}\n\
             @InjectableInit(generateForDir: ['lib/c{i}'], throwOnMissingDependencies: true)\n\
             void main() {{}}\n{code}\n"
        );
        fs::create_dir_all(folder.join(format!("lib/c{i}"))).unwrap();
        fs::write(folder.join(format!("lib/c{i}/a.dart")), code).unwrap();
    }
    let results = generate(&folder, &folder, LOAD);
    for (i, (code, message)) in cases.iter().enumerate() {
        let name = format!("lib/c{i}/a.injectable.json");
        let output = if results.iter().any(|r| r.0 == name) {
            name
        } else {
            format!("lib/c{i}/a.config.dart")
        };
        let error = error_of(&results, &output);
        assert!(error.contains(message), "{code}: {error}");
    }
}
