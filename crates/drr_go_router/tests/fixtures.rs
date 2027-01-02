use std::fs;
use std::path::Path;

use drr_testing::{Load, compare, empty_copy, error_of, generate, lock_version};

/// Generators that write to the same files.
const LOAD: &[Load] = &[drr_go_router::load, drr_json::load, drr_riverpod::load];

#[test]
fn go_router_4() {
    compare("go_router_4", ".g.dart", LOAD, &[]);
}

#[test]
fn go_router_options() {
    compare("go_router_options", ".g.dart", LOAD, &[]);
}

/// Also files that json_serializable and riverpod_generator write to.
#[test]
fn go_router_primary() {
    compare("go_router_primary", ".g.dart", LOAD, &[]);
}

/// The versions are in two lists.
#[test]
fn versions() {
    let versions = drr_go_router::VERSIONS.iter().map(|(v, _)| *v);
    assert!(versions.eq(drr_core::package::GO_ROUTER_VERSIONS.iter().copied()));
}

/// What the original refuses.
#[test]
fn wrong_code() {
    let folder = Path::new(env!("CARGO_TARGET_TMPDIR")).join("wrong_code");
    empty_copy("go_router_4", &folder);
    let route = |path: &str, parameter: &str, fields: &str| {
        let parameters = if parameter.is_empty() {
            String::new()
        } else {
            format!("{{{parameter}}}")
        };
        format!(
            "@TypedGoRoute<R>(path: '{path}')\n\
             class R extends GoRouteData with $R {{ R({parameters}); {fields} }}"
        )
    };
    let cases = [
        (route("/:id", "", ""), "Could not find a field"),
        (
            route("/:id", "required this.id", "final int? id;"),
            "cannot be nullable",
        ),
        (
            route("/", "this.a = 1", "final int? a;"),
            "Default value used with a nullable type",
        ),
        (
            route("/", "required this.a", "final Stopwatch a;"),
            "`Stopwatch` is not supported",
        ),
        (
            route("/", "required this.a", "final J a;") + " class J { Map toJson() => {}; }",
            "fromJson",
        ),
        (
            "@TypedGoRoute<R>(path: '/') class R extends GoRouteData {}".to_owned(),
            "Missing mixin clause `with $R`",
        ),
        (
            "@TypedGoRoute<R>(path: '/') class R {}".to_owned(),
            "extend or implement `GoRouteData`",
        ),
        (
            "@TypedGoRoute<R>(path: '/') enum E { a }\n\
             class R extends GoRouteData with $R {}"
                .to_owned(),
            "only be applied to classes",
        ),
        (
            "@TypedGoRoute<R>(path: '/') class Q extends GoRouteData with $Q {}\n\
             class R extends GoRouteData with $R {}"
                .to_owned(),
            "matches the annotated element",
        ),
        (
            "@TypedRelativeGoRoute<R>(path: '/r') class R extends RelativeGoRouteData with $R {}"
                .to_owned(),
            "cannot start with",
        ),
        (
            "@TypedRelativeGoRoute<R>(path: 'r', routes: [TypedGoRoute<Q>(path: 'q')])\n\
             class R extends RelativeGoRouteData with $R {}\n\
             class Q extends GoRouteData with $Q {}"
                .to_owned(),
            "cannot have a TypedGoRoute descendant",
        ),
        (
            "@TypedShellRoute<S>() class S extends ShellRouteData { S.named(); }".to_owned(),
            "must have an unnamed constructor",
        ),
    ];
    for (i, (code, _)) in cases.iter().enumerate() {
        let source =
            format!("import 'package:go_router/go_router.dart';\npart 'c{i}.g.dart';\n{code}\n");
        fs::write(folder.join(format!("lib/c{i}.dart")), source).unwrap();
    }
    let results = generate(&folder, &folder, LOAD);
    for (i, (code, message)) in cases.iter().enumerate() {
        let error = error_of(&results, &format!("lib/c{i}.g.dart"));
        assert!(error.contains(message), "{code}\n{error}");
    }
}

/// The option `duplicate_route_paths`, since 4.5.0.
#[test]
fn duplicates() {
    let folder = Path::new(env!("CARGO_TARGET_TMPDIR")).join("duplicates");
    empty_copy("go_router_4", &folder);
    let source = "import 'package:go_router/go_router.dart';\npart 'a.g.dart';\n\
                  @TypedGoRoute<A>(path: '/Home/:a') class A extends GoRouteData with $A {\n\
                  A(this.a); final int a; }\n\
                  @TypedGoRoute<B>(path: '/Home/:b') class B extends GoRouteData with $B {\n\
                  B(this.b); final int b; }\n";
    fs::write(folder.join("lib/a.dart"), source).unwrap();
    let with_option = |value: &str| {
        let text = format!(
            "targets:\n  $default:\n    builders:\n      go_router_builder:\n        \
             options: {{duplicate_route_paths: {value}}}\n"
        );
        fs::write(folder.join("build.yaml"), text).unwrap();
    };
    with_option("warning");
    assert!(generate(&folder, &folder, LOAD)[0].1.is_ok());
    with_option("error");
    let results = generate(&folder, &folder, LOAD);
    let error = error_of(&results, "lib/a.g.dart");
    assert!(
        error.contains("\"/Home/:a\" from A and \"/Home/:b\" from B both match"),
        "{error}"
    );
    lock_version(&folder, "go_router_builder", "4.4.1");
    assert!(generate(&folder, &folder, LOAD)[0].1.is_ok());
}
