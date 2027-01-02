use std::fs;
use std::path::Path;

use drr_testing::{compare, empty_copy, error_of, generate, lock_version};

#[test]
fn freezed_2_5() {
    compare("freezed_2_5", ".freezed.dart", &[drr_freezed::load], &[]);
}

#[test]
fn freezed_3() {
    compare("freezed_3", ".freezed.dart", &[drr_freezed::load], &[]);
}

#[test]
fn freezed_4() {
    compare("freezed_4", ".freezed.dart", &[drr_freezed::load], &[]);
}

#[test]
fn code_that_freezed_4_refuses() {
    let package = Path::new(env!("CARGO_TARGET_TMPDIR")).join("freezed_4_refused");
    empty_copy("freezed_4", &package);
    let base = "abstract class Base {}\nclass X extends Base {}\nclass Y extends Base {}\n";
    fs::write(package.join("lib/base.dart"), base).unwrap();
    let cases = [
        (
            "",
            "class C with _$C { factory C(final int a) = _C; }",
            "Can't have modifier 'final' here",
        ),
        (
            "",
            "class C with _$C { factory C(T Function<T>(T value) f) = _C; }",
            "generic function types",
        ),
        (
            "",
            "class C with _$C { factory C(List<Json> a) = _C; }",
            "a typedef of `dynamic` or `void`",
        ),
        (
            "",
            "class C with _$C { C([int unused = 1 + 1, this.a = 0]); final int a; }",
            "of the parameter `unused`",
        ),
        (
            "import 'base.dart' show X, Y;\n",
            "class C with _$C { factory C.one(X v) = One; factory C.two(Y v) = Two; }",
            "cannot find the import of `Base`",
        ),
    ];
    for (i, (top, code, _)) in cases.iter().enumerate() {
        let source = format!(
            "import 'package:freezed_annotation/freezed_annotation.dart';\n{top}\
             part 'c{i}.freezed.dart';\ntypedef Json = dynamic;\n@freezed\n{code}\n"
        );
        fs::write(package.join(format!("lib/c{i}.dart")), source).unwrap();
    }
    let results = generate(&package, &package, &[drr_freezed::load]);
    for (i, (_, code, message)) in cases.iter().enumerate() {
        let error = error_of(&results, &format!("lib/c{i}.freezed.dart"));
        assert!(error.contains(message), "{code}\n{error}");
    }
}

#[test]
fn code_that_freezed_3_refuses() {
    let package = Path::new(env!("CARGO_TARGET_TMPDIR")).join("freezed_3_refused");
    empty_copy("freezed_3", &package);
    let cases = [
        ("class C { C(this.a); final int a; }", "must use `with _$C`"),
        (
            "class C extends B with _$C { factory C(int a) = _C; }",
            "must define a MyClass._() constructor",
        ),
        (
            "class C with _$C { C(this.a); factory C.b(int a) = _C; final int a; }",
            "a single non-factory constructor",
        ),
        (
            "class C with _$C { C._(this.a); factory C(int b) = _C; final int a; }",
            "a positional parameter named a",
        ),
        (
            "class C with _$C { C._(); factory C(int b) = _C; int a = 1; }",
            "mutable properties",
        ),
        // The original takes the code between `@Default(` and `)`, and fails.
        (
            "class C with _$C { factory C({@d int b}) = _C; static const d = Default(1); }",
            "unsupported form of @Default",
        ),
        (
            "class C with _$C { factory C({int b}) = _C; }",
            "neither required nor marked with @Default",
        ),
        (
            "class C with _$C { C({required int b}) : a = b; final int a; }",
            "the parameter `b` is not cloneable",
        ),
        (
            "class C with _$C { factory C(int f()) = _C; }",
            "are not supported",
        ),
    ];
    for (i, (code, _)) in cases.iter().enumerate() {
        let source = format!(
            "import 'package:freezed_annotation/freezed_annotation.dart';\n\
             part 'c{i}.freezed.dart';\nclass B {{}}\n@freezed\n{code}\n"
        );
        fs::write(package.join(format!("lib/c{i}.dart")), source).unwrap();
    }
    let results = generate(&package, &package, &[drr_freezed::load]);
    for (i, (code, message)) in cases.iter().enumerate() {
        let error = error_of(&results, &format!("lib/c{i}.freezed.dart"));
        assert!(error.contains(message), "{code}\n{error}");
    }
}

#[test]
fn primary_constructors_that_freezed_4_refuses() {
    let package = Path::new(env!("CARGO_TARGET_TMPDIR")).join("freezed_4_primary");
    empty_copy("freezed_4", &package);
    let cases = [
        (
            "class C(final int a) with _$C { factory C.b(int a) = _C; }",
            "a single non-factory constructor",
        ),
        (
            "class C(final int a, int b) with _$C;",
            "the parameter `b` is not cloneable",
        ),
        (
            "class C._(final int a) with _$C { factory C(int b) = _C; }",
            "a positional parameter named a",
        ),
        (
            "class C._({var int a = 1}) with _$C { factory C({int? a}) = _C; }",
            "mutable properties",
        ),
        (
            "class C(final int a, [Object b = const B()]) with _$C;",
            "the default value `const B()` of the parameter `b` is not supported",
        ),
    ];
    for (i, (code, _)) in cases.iter().enumerate() {
        let source = format!(
            "import 'package:freezed_annotation/freezed_annotation.dart';\n\
             part 'c{i}.freezed.dart';\nclass B {{ const B(); }}\n@freezed\n{code}\n"
        );
        fs::write(package.join(format!("lib/c{i}.dart")), source).unwrap();
    }
    let results = generate(&package, &package, &[drr_freezed::load]);
    for (i, (code, message)) in cases.iter().enumerate() {
        let error = error_of(&results, &format!("lib/c{i}.freezed.dart"));
        assert!(error.contains(message), "{code}\n{error}");
    }
}

#[test]
fn freezed_2_2() {
    compare("freezed_2_2", ".freezed.dart", &[drr_freezed::load], &[]);
}

#[test]
fn code_that_the_original_refuses() {
    let package = Path::new(env!("CARGO_TARGET_TMPDIR")).join("freezed_refused");
    empty_copy("freezed_2_5", &package);
    let class = |members: &str| {
        format!("@freezed class C with _$C {{ const factory C(int a) = _C; {members} }}")
    };
    let cases = [
        (class("late final int x;"), "mutable properties"),
        (class("int x = 0;"), "mutable properties"),
        (class("set x(int value) {}"), "mutable properties"),
        (class("external int get x;"), "Getters require"),
        (class("int get x => 1;"), "Getters require"),
        (class("final int x = 0;"), "Final variables require"),
        (
            "class C {} @freezed enum E { a }".to_owned(),
            "only for classes",
        ),
        (
            "class C {} @freezed mixin M {}".to_owned(),
            "only for classes",
        ),
        (
            "class C {} @freezed int get x => 1;".to_owned(),
            "only for classes",
        ),
        (
            "@freezed class C with _$C { const factory C({@Default(1 + '') int a}) = _C; }"
                .to_owned(),
            "cannot evaluate an annotation",
        ),
        (
            "class Mine extends Freezed { const Mine(); } \
             @Mine() class C with _$C { const factory C(int a) = _C; }"
                .to_owned(),
            "is not a field of the annotation",
        ),
    ];
    for (i, (code, _)) in cases.iter().enumerate() {
        let source = format!(
            "import 'package:freezed_annotation/freezed_annotation.dart';\n\
             part 'c{i}.freezed.dart';\n{code}\n"
        );
        fs::write(package.join(format!("lib/c{i}.dart")), source).unwrap();
    }
    let results = generate(&package, &package, &[drr_freezed::load]);
    for (i, (code, message)) in cases.iter().enumerate() {
        let error = error_of(&results, &format!("lib/c{i}.freezed.dart"));
        assert!(error.contains(message), "{code}\n{error}");
    }
}

/// Before 2.4.8, the original takes the text after the last `=` of a constructor.
#[test]
fn text_of_a_redirect() {
    let package = Path::new(env!("CARGO_TARGET_TMPDIR")).join("freezed_redirect");
    empty_copy("freezed_2_5", &package);
    let cases = [
        (
            "factory C.b(List<int> v) => C(v..[0] = 1);",
            Err("the last `=`"),
        ),
        ("factory C.b({int a = 3}) => C(a);", Ok("implements _C")),
        ("factory C.b() = _B /* c */;", Ok("implements _B /* c */")),
        ("factory C.b() = /* c */ _B;", Err("does not parse")),
    ];
    for (i, (member, _)) in cases.iter().enumerate() {
        let source = format!(
            "import 'package:freezed_annotation/freezed_annotation.dart';\n\
             part 'r{i}.freezed.dart';\n@Freezed(copyWith: false)\n\
             class C with _$C {{ factory C(int a) = _C; {member} }}\n"
        );
        fs::write(package.join(format!("lib/r{i}.dart")), source).unwrap();
    }
    let run = || generate(&package, &package, &[drr_freezed::load]);
    assert!(run().iter().all(|r| r.1.is_ok()));
    lock_version(&package, "freezed", "2.3.2");
    let results = run();
    for (i, (member, expected)) in cases.iter().enumerate() {
        let output = format!("lib/r{i}.freezed.dart");
        match expected {
            Err(message) => assert!(error_of(&results, &output).contains(message), "{member}"),
            Ok(code) => {
                let result = results.iter().find(|r| r.0 == output).unwrap();
                let content = result.1.as_ref().unwrap().as_ref().unwrap();
                assert!(content.contains(code), "{member}\n{content}");
            }
        }
    }

    // `new` is the constructor without a name. Newer versions write wrong code.
    let source = "import 'package:freezed_annotation/freezed_annotation.dart';\n\
                  part 'n.freezed.dart';\n\
                  @freezed\nclass N with _$N { const factory N.new(int a) = _N; }\n";
    fs::write(package.join("lib/n.dart"), source).unwrap();
    let results = run();
    let new = results.iter().find(|r| r.0 == "lib/n.freezed.dart");
    let content = new.unwrap().1.as_ref().unwrap().as_ref().unwrap();
    assert!(content.contains("implements _N"), "{content}");
    lock_version(&package, "freezed", "2.5.2");
    assert!(error_of(&run(), "lib/n.freezed.dart").contains("does not parse"));
}
