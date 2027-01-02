use std::fs;
use std::path::Path;

use drr_testing::{compare, empty_copy, error_of, generate, lock_version};

#[test]
fn retrofit_options() {
    compare("retrofit_options", ".g.dart", &[drr_retrofit::load], &[]);
}

#[test]
fn retrofit_10_3() {
    compare("retrofit_10_3", ".g.dart", &[drr_retrofit::load], &[]);
}

#[test]
fn retrofit_primary() {
    compare("retrofit_primary", ".g.dart", &[drr_retrofit::load], &[]);
}

#[test]
fn retrofit_options_new() {
    compare(
        "retrofit_options_new",
        ".g.dart",
        &[drr_retrofit::load],
        &[],
    );
}

/// The original refuses all of these.
#[test]
fn retrofit_10_3_refuses() {
    let adapter = "@UseCallAdapter(A) @GET('/') Future<Set<int>> m(); }";
    let to_list = "extends CallAdapter<Future<T>, Future<List<T>>> {";
    let mismatch = format!("{adapter} class A<T> {to_list}");
    let two = format!("{adapter} class A<T, E> extends CallAdapter<Future<T>, Future<Set<T>>> {{");
    let none = format!("{adapter} class A extends CallAdapter<Future<int>, Future<Set<int>>> {{");
    let stream = "@GET('/') @DioResponseType(ResponseType.stream)";
    let stream_int = format!("{stream} Stream<int> m();");
    let stream_future = format!("{stream} Future<ResponseBody> m();");
    refuse(
        "retrofit_10_3",
        "refused_10_3",
        &[
            ("Future<void> m();", "needs an annotation such as @GET"),
            (&mismatch, "does not match the CallAdapter"),
            (&two, "more than one type parameter"),
            (&none, "must accept a generic type parameter"),
            (&stream_int, "the return type must be Stream<Uint8List>"),
            (&stream_future, "the return type must be Stream<Uint8List>"),
            (
                "@POST('/') Future<void> m(@Body() (int, int) a);",
                "Record types are not supported",
            ),
            (
                "@GET('/') Future<void> m(@Query('a') M a); } mixin M {",
                "retrofit_generator fails for the type",
            ),
            (
                "@GET('/') Future<E> m(); } extension type E(int i) {",
                "retrofit_generator fails for the type",
            ),
            ("@GET('/') int m();", "no type argument"),
        ],
    );
}

#[test]
fn retrofit_9_1() {
    compare("retrofit_9_1", ".g.dart", &[drr_retrofit::load], &[]);
}

#[test]
fn retrofit_8_2() {
    compare("retrofit_8_2", ".g.dart", &[drr_retrofit::load], &[]);
}

#[test]
fn retrofit_7_0() {
    compare("retrofit_7_0", ".g.dart", &[drr_retrofit::load], &[]);
}

#[test]
fn retrofit_4_2() {
    compare("retrofit_4_2", ".g.dart", &[drr_retrofit::load], &[]);
}

/// Code that `drr` must refuse, with a part of the message.
const REFUSED: &[(&str, &str)] = &[
    ("@GET('/') Future<Missing> m();", "not resolved"),
    ("@GET('/') Future<List<dynamic>> m();", "List<dynamic>"),
    (
        "@POST('/') Future<void> m(@Field() File a);",
        "File is not support by @Field()",
    ),
    (
        "@POST('/') @MultiPart() Future<void> m(@Part() FormData a);",
        "toJson() method have to add",
    ),
    (
        "@POST('/') @MultiPart() Future<void> m(@Part() DateTime a);",
        "toJson() method have to add",
    ),
    (
        "@POST('/') @MultiPart() Future<void> m(@Part() List<dynamic> a);",
        "a part of type List<dynamic>",
    ),
    (
        "@GET('/') @MultiPart() @FormUrlEncoded() Future<void> m();",
        "@MultiPart and @FormUrlEncoded",
    ),
    (
        "@GET('/') @Extra({'a': [1]}) Future<void> m();",
        "must be empty",
    ),
    (
        "@GET('/') @Extra({'a': null}) Future<void> m();",
        "is not supported",
    ),
    (
        "@GET('/') @Extra({'a': String}) Future<void> m();",
        "is not supported",
    ),
    (
        "@GET('/') @Extra({'a': Duration(seconds: 1)}) Future<void> m();",
        "has public constants",
    ),
    (
        "@GET('/') @Extra({'a': 1e30}) Future<void> m();",
        "number 1e30 is not supported",
    ),
    (
        "@GET('/') @Extra({'a': _two}) Future<void> m(); static const _two = Two(b: 1, a: 2); } \
         class Two { const Two({this.a, this.b}); final int? a, b;",
        "more than one named argument",
    ),
];

#[test]
fn unsupported_code_is_refused() {
    refuse("retrofit_7_0", "refused", REFUSED);
}

/// From 8.0.0, the original asks for the superclasses of a type.
#[test]
fn types_without_superclass_are_refused() {
    let dynamic = "retrofit_generator fails for the type";
    refuse(
        "retrofit_8_2",
        "refused_8_2",
        &[
            ("@GET('/') Future<void> m(@Query('a') Object a);", dynamic),
            ("@GET('/') Future<void> m(@Queries() Object a);", dynamic),
            ("@POST('/') Future<void> m(@Body() (int, int) a);", dynamic),
            ("@GET('/') Future<M> m(); } mixin M {", dynamic),
        ],
    );
}

fn refuse(fixture: &str, name: &str, cases: &[(&str, &str)]) {
    let package = Path::new(env!("CARGO_TARGET_TMPDIR")).join(name);
    empty_copy(fixture, &package);
    refuse_in(&package, cases);
}

fn refuse_in(package: &Path, cases: &[(&str, &str)]) {
    let write = |name: &str, annotation: &str, code: &str| {
        let source = format!(
            "import 'dart:io';\nimport 'package:dio/dio.dart' hide Headers;\n\
             import 'package:retrofit/retrofit.dart';\npart '{name}.g.dart';\n\
             {annotation}\nabstract class Api {{ {code} }}\n"
        );
        fs::write(package.join(format!("lib/{name}.dart")), source).unwrap();
    };
    for (i, (code, _)) in cases.iter().enumerate() {
        write(&format!("case_{i}"), "@RestApi()", code);
    }
    let results = generate(package, package, &[drr_retrofit::load]);
    for (i, (code, message)) in cases.iter().enumerate() {
        let error = error_of(&results, &format!("lib/case_{i}.g.dart"));
        assert!(error.contains(message), "{code}: {error}");
    }
}

#[test]
fn never() {
    let part = "@POST('/') @MultiPart() Future<void> m(@Part() Never n);";
    let field = "@POST('/') Future<void> m(@Field() Never? n);";
    let message = "is not supported here";
    refuse(
        "retrofit_9_1",
        "never",
        &[(part, message), (field, message)],
    );
}

/// Code that the original refuses only up to one release.
#[test]
fn refusals_end_at_the_right_release() {
    let superclass = "retrofit_generator fails for the type";
    for (version, code, message) in [
        (
            "8.0.0",
            "@GET('/') Future<void> m(@Query('a') Object a);",
            superclass,
        ),
        ("8.0.1", "@GET('/') Future<Object> m();", superclass),
        (
            "8.1.0",
            "@POST('/') @MultiPart() Future<void> m(@Part() DateTime a);",
            "toJson() method have to add",
        ),
    ] {
        let name = format!("refused_{version}");
        let package = Path::new(env!("CARGO_TARGET_TMPDIR")).join(&name);
        empty_copy("retrofit_8_2", &package);
        lock_release(&package, version);
        refuse_in(&package, &[(code, message)]);
    }
}

fn lock_release(package: &Path, version: &str) {
    lock_version(package, "retrofit_generator", version);
}

/// From 9.1.2, the original fails for a null inside a list of `@TypedExtras`.
#[test]
fn nulls_in_typed_extras_are_refused() {
    let package = Path::new(env!("CARGO_TARGET_TMPDIR")).join("refused_nulls");
    empty_copy("retrofit_8_2", &package);
    let code = "@GET('/') @Nulls([null]) Future<void> m(); } \
                class Nulls extends TypedExtras { const Nulls(this.list); final List<int?> list;";
    lock_release(&package, "9.1.2");
    refuse_in(&package, &[(code, "a null inside a list or map")]);
    lock_release(&package, "9.1.1");
    let results = generate(&package, &package, &[drr_retrofit::load]);
    let output = results[0].1.as_ref().unwrap().as_ref().unwrap();
    assert!(output.contains("'list': [null]"), "{output}");
}

/// 10.2.11 takes a record body only for `DartMappable`, as 10.3.
#[test]
fn record_bodies_since_10_2_11() {
    let package = Path::new(env!("CARGO_TARGET_TMPDIR")).join("refused_records");
    empty_copy("retrofit_10_3", &package);
    lock_release(&package, "10.2.11");
    let code = "@POST('/') Future<void> m(@Body() (int, int) a);";
    refuse_in(&package, &[(code, "Record types are not supported")]);
}
