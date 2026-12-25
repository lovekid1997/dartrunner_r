use std::fs;
use std::path::Path;

use drr_testing::{compare, empty_copy, error_of, generate};

#[test]
fn freezed_2_5() {
    compare("freezed_2_5", ".freezed.dart", &[drr_freezed::load], &[]);
}

#[test]
fn freezed_2_2() {
    // dart_style 2.2.4 indents split annotations of parameters in another way.
    let line_breaks = &["lib/upstream/json.freezed.dart"];
    compare(
        "freezed_2_2",
        ".freezed.dart",
        &[drr_freezed::load],
        line_breaks,
    );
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
