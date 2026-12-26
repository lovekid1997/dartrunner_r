use std::fs;
use std::path::Path;

use drr_testing::{Load, compare, empty_copy, error_of, generate};

const LOAD: &[Load] = &[drr_freezed::load, drr_json::load, drr_mockito::load];

#[test]
fn mockito_5_4() {
    compare("mockito_5_4", ".mocks.dart", LOAD, &[]);
}

#[test]
fn mockito_5_6() {
    compare("mockito_5_6", ".mocks.dart", LOAD, &[]);
}

#[test]
fn mockito_5_9() {
    compare("mockito_5_9", ".mocks.dart", LOAD, &[]);
}

/// The original refuses or breaks both of these.
#[test]
fn wrong_code_for_mockito_5_6() {
    let folder = Path::new(env!("CARGO_TARGET_TMPDIR")).join("wrong_code_5_6");
    empty_copy("mockito_5_6", &folder);
    fs::create_dir_all(folder.join("test")).unwrap();
    let cases = [
        (
            "class A { A operator -() => this; }\n@GenerateNiceMocks([MockSpec<A>()])",
            "unary minus",
        ),
        (
            "class A<T> { T a() => throw 0; }\ntypedef B<T extends Comparable<Object>> = A<T>;\n\
             @GenerateMocks([], customMocks: [MockSpec<B<String>>(as: #C)])",
            "is not in scope",
        ),
    ];
    for (i, (code, _)) in cases.iter().enumerate() {
        let source =
            format!("import 'package:mockito/annotations.dart';\n{code}\nvoid main() {{}}\n");
        fs::write(folder.join(format!("test/case{i}_test.dart")), source).unwrap();
    }
    let results = generate(&folder, &folder, LOAD);
    for (i, (code, message)) in cases.iter().enumerate() {
        let error = error_of(&results, &format!("test/case{i}_test.mocks.dart"));
        assert!(error.contains(message), "{code}\n{error}");
    }
}

/// The names of outputs, and which files are inputs.
#[test]
fn mockito_options() {
    compare("mockito_options", ".mocks.dart", LOAD, &[]);
}

/// What the original refuses, and where a wrong mock would be the result.
#[test]
fn wrong_code() {
    let folder = Path::new(env!("CARGO_TARGET_TMPDIR")).join("wrong_code");
    empty_copy("mockito_5_4", &folder);
    fs::create_dir_all(folder.join("test")).unwrap();
    let cases = [
        ("@GenerateMocks([E])", "enum"),
        ("@GenerateMocks([int])", "non-subtypable"),
        ("@GenerateMocks([S])", "sealed"),
        ("@GenerateMocks([F])", "final"),
        ("@GenerateMocks([_P])", "private type"),
        ("@GenerateMocks([dynamic])", "dynamic"),
        ("@GenerateMocks([Nope])", "unknown type"),
        ("@GenerateMocks([Call])", "non-class"),
        ("@GenerateMocks([A, A])", "same name"),
        ("@GenerateNiceMocks([MockSpec<Taken>()])", "conflicts"),
        (
            "@GenerateNiceMocks([MockSpec<Hidden>()])",
            "private return type",
        ),
        ("@GenerateNiceMocks([spec])", "inline them"),
        (
            "@GenerateNiceMocks([MockSpec<G>()]) class U {} mixin M implements G {}",
            "a mixin",
        ),
        ("@GenerateNiceMocks([MockSpec()])", "type argument"),
        (
            "@GenerateNiceMocks([MockSpec<G<Nope>>()])",
            "undefined type",
        ),
        ("@GenerateNiceMocks([MockSpec<Quoted>()])", "single quote"),
        ("@GenerateNiceMocks([MockSpec<Private>()])", "private type"),
        (
            "typedef B<X extends List<int>> = A;\n@GenerateNiceMocks([MockSpec<B>()])",
            "where `List` is from",
        ),
        (
            "typedef B = A;\n@GenerateNiceMocks([MockSpec<A>(), MockSpec<B>(as: #B2)])",
            "where `B` is from",
        ),
        (
            "class N { List<Null?> f() => []; }\n@GenerateNiceMocks([MockSpec<N>()])",
            "Null?",
        ),
        (
            "class D { D([String b = Unknown.k]); }\n@GenerateMocks([D])",
            "default value",
        ),
        (
            "class T { int f() => 1; int f() => 2; }\nclass U extends T {}\n@GenerateMocks([U])",
            "two methods `f`",
        ),
    ];
    for (i, (annotation, _)) in cases.iter().enumerate() {
        let code = format!(
            "import 'package:mockito/annotations.dart';\n\
             enum E {{ a }}\nsealed class S {{}}\nfinal class F {{}}\nclass _P {{ const _P(); }}\n\
             class A {{}}\nclass G<T> {{}}\ntypedef Call = void Function();\n\
             class Taken {{}}\nclass MockTaken {{}}\nclass Hidden {{ _P get() => throw ''; }}\n\
             class Quoted {{ int f([String s = \"it's\"]) => 0; }}\n\
             class Private {{ int f([Object o = const _P()]) => 0; }}\n\
             const spec = MockSpec<A>();\n{annotation}\nvoid main() {{}}\n"
        );
        fs::write(folder.join(format!("test/t{i}.dart")), code).unwrap();
    }
    let results = generate(&folder, &folder, LOAD);
    for (i, (annotation, message)) in cases.iter().enumerate() {
        let error = error_of(&results, &format!("test/t{i}.mocks.dart"));
        assert!(error.contains(message), "{annotation}: {error}");
    }
}
