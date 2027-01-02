use std::fs;
use std::path::Path;

use drr_testing::{Load, compare, empty_copy, error_of, generate};

const LOAD: &[Load] = &[drr_auto_route::load];

#[test]
fn auto_route_10() {
    compare("auto_route_10", ".gr.dart", LOAD, &[]);
}

#[test]
fn auto_route_options() {
    compare("auto_route_options", ".gr.dart", LOAD, &[]);
}

#[test]
fn auto_route_primary() {
    compare("auto_route_primary", ".gr.dart", LOAD, &[]);
}

/// What the original refuses, or writes as code that does not parse.
#[test]
fn wrong_code() {
    let folder = Path::new(env!("CARGO_TARGET_TMPDIR")).join("wrong_code");
    empty_copy("auto_route_10", &folder);
    let page = "extends StatelessWidget";
    let cases = [
        (
            format!("@RoutePage() class P {page} {{ P._(); }}"),
            "unnamed constructor",
        ),
        (
            format!("@RoutePage() class P {page} {{ P(@pathParam User a); }} class User {{}}"),
            "can be parsed from a path",
        ),
        (
            format!("@RoutePage() class P {page} {{ P({{@queryParam required String a}}); }}"),
            "must be nullable",
        ),
        (
            format!("@RoutePage() class P {page} {{ P({{@urlFragment int? a}}); }}"),
            "type String",
        ),
        (
            format!("@RoutePage() class P {page} {{ P({{@urlFragment required String a}}); }}"),
            "must be nullable",
        ),
        (
            format!(
                "@RoutePage() class P {page} {{ P({{@urlFragment String? a, @urlFragment String? b}}); }}"
            ),
            "only one parameter",
        ),
        (
            format!("@RoutePage() class P {page} {{ P({{@queryParam @pathParam String? a}}); }}"),
            "only be annotated with one of",
        ),
        ("@RoutePage() enum P { a }".to_owned(), "only for classes"),
        (
            format!("@nope @RoutePage() class P {page} {{}}"),
            "cannot resolve an annotation",
        ),
        // The name of its route is `P<T>Route`.
        (
            format!("@RoutePage() class P<T> {page} {{}}"),
            "does not parse",
        ),
        // The original removes `const` also in a text.
        (
            format!("@RoutePage() class P {page} {{ P({{String a = 'a constant'}}); }}"),
            "does not parse",
        ),
        // There is nothing to compare.
        (
            format!("@RoutePage() class P {page} {{ P(void Function() a); }}"),
            "does not parse",
        ),
    ];
    let import = "import 'package:auto_route/auto_route.dart';\n\
                  import 'package:flutter/widgets.dart';\n";
    for (i, (code, _)) in cases.iter().enumerate() {
        let code = format!(
            "{import}@AutoRouterConfig(generateForDir: ['lib/c{i}/'])\nclass R {{}}\n{code}\n"
        );
        fs::create_dir_all(folder.join(format!("lib/c{i}"))).unwrap();
        fs::write(folder.join(format!("lib/c{i}/a.dart")), code).unwrap();
    }
    // An error of another page is one of the router too.
    let router = "@AutoRouterConfig(generateForDir: ['lib/c0'])\nclass R {}\n";
    fs::write(folder.join("lib/router.dart"), format!("{import}{router}")).unwrap();
    let part = "part 'part.gr.dart';\n@AutoRouterConfig(deferredLoading: true)\nclass R {}\n";
    fs::write(folder.join("lib/part.dart"), format!("{import}{part}")).unwrap();
    let results = generate(&folder, &folder, LOAD);
    for (i, (code, message)) in cases.iter().enumerate() {
        let name = format!("lib/c{i}/a.route.json");
        let output = if results.iter().any(|r| r.0 == name) {
            name
        } else {
            format!("lib/c{i}/a.gr.dart")
        };
        let error = error_of(&results, &output);
        assert!(error.contains(message), "{code}: {error}");
    }
    assert!(error_of(&results, "lib/router.gr.dart").contains("which has an error"));
    assert!(!error_of(&results, "lib/part.gr.dart").is_empty());
}

/// The order of two classes with one name is that of the file system, or that of
/// the present file.
#[test]
fn two_classes_with_one_name() {
    let folder = Path::new(env!("CARGO_TARGET_TMPDIR")).join("one_name");
    empty_copy("auto_route_10", &folder);
    let import = "import 'package:auto_route/auto_route.dart';\n\
                  import 'package:flutter/widgets.dart';\n";
    for file in ["a", "b"] {
        let code = format!("{import}@RoutePage() class SamePage extends StatelessWidget {{}}\n");
        fs::write(folder.join(format!("lib/{file}.dart")), code).unwrap();
    }
    let router = format!("{import}@AutoRouterConfig()\nclass R {{}}\n");
    fs::write(folder.join("lib/r.dart"), router).unwrap();
    let build = || {
        let results = generate(&folder, &folder, LOAD);
        assert_eq!(results.len(), 1);
        let (output, result) = results.into_iter().next().unwrap();
        (folder.join(output), result.unwrap().unwrap())
    };
    let (output, first) = build();
    let other = match first.contains("/a.dart'") {
        true => first.replace("/a.dart'", "/b.dart'"),
        false => first.replace("/b.dart'", "/a.dart'"),
    };
    assert_ne!(first, other);
    fs::write(&output, &other).unwrap();
    assert_eq!(build().1, other);
    fs::write(&output, "// old").unwrap();
    assert_eq!(build().1, first);
}
