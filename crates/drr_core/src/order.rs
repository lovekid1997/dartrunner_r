//! The order in which `build_runner` runs the builders of all packages:
//! `findBuilderOrder` of `lib/src/build_script_generate/builder_ordering.dart`,
//! with the algorithms of `package:graphs` that it used over time.

use anyhow::{Result, bail};
use serde_yaml_ng::Value;

/// How the locked versions sort.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Algorithm {
    /// `stronglyConnectedComponents` before graphs 2.3.0.
    Recursive,
    /// The same with a stack, which starts with the last builder.
    Stack,
    /// `topologicalSort`, from build_runner 2.4.4.
    Topological,
}

/// A `BuilderDefinition`.
#[derive(Debug)]
pub struct Builder {
    pub key: String,
    outputs: Vec<String>,
    required: Vec<String>,
    runs_before: Vec<String>,
}

fn strings(value: &Value) -> impl Iterator<Item = &str> {
    let items: &[Value] = match value {
        Value::Sequence(items) => items,
        Value::String(_) => std::slice::from_ref(value),
        _ => &[],
    };
    items.iter().filter_map(Value::as_str)
}

/// `normalizeBuilderKeyUsage`: `package:builder` for a name in [package].
pub fn builder_key(name: &str, package: &str) -> String {
    match name.split_once([':', '|']) {
        Some(("", builder)) => format!("{package}:{builder}"),
        Some((of, builder)) => format!("{of}:{builder}"),
        None => format!("{name}:{name}"),
    }
}

/// The builders that the `build.yaml` of [package] defines.
pub fn builders(package: &str, is_root: bool, build: &Value, out: &mut Vec<Builder>) {
    for (name, builder) in build["builders"].as_mapping().into_iter().flatten() {
        let import = builder["import"].as_str().unwrap_or_default();
        // The original leaves out the others.
        if !import.starts_with("package:") && !is_root {
            continue;
        }
        let name = name.as_str().unwrap_or_default();
        let outputs = builder["build_extensions"].as_mapping();
        let outputs = outputs.into_iter().flatten();
        out.push(Builder {
            key: format!("{package}:{name}"),
            outputs: outputs
                .flat_map(|(_, o)| strings(o).map(str::to_owned))
                .collect(),
            required: strings(&builder["required_inputs"])
                .map(str::to_owned)
                .collect(),
            runs_before: strings(&builder["runs_before"])
                .map(|n| builder_key(n, package))
                .collect(),
        });
    }
}

/// Adds `runs_before` of `global_options` in the `build.yaml` of the package
/// [root].
pub fn add_global_options(builders: &mut [Builder], build: &Value, root: &str) -> Result<()> {
    let options = build["global_options"].as_mapping();
    for (name, options) in options.into_iter().flatten() {
        let after = &options["runs_before"];
        if after.is_null() {
            continue;
        }
        if !after.is_sequence() {
            bail!("build.yaml: `runs_before` needs names");
        }
        let key = builder_key(name.as_str().unwrap_or_default(), root);
        for builder in builders.iter_mut().filter(|b| b.key == key) {
            let names = strings(after).map(|n| builder_key(n, root));
            builder.runs_before.extend(names);
        }
    }
    Ok(())
}

/// The keys of [builders] in the order of the build.
pub fn sort(mut builders: Vec<Builder>, algorithm: Algorithm) -> Result<Vec<String>> {
    builders.sort_by(|a, b| a.key.cmp(&b.key));
    let count = builders.len();
    // For each builder, those that must run before it.
    let before: Vec<Vec<usize>> = (builders.iter().enumerate())
        .map(|(i, builder)| {
            let gives_input = |other: &Builder| {
                (builder.required.iter())
                    .any(|r| other.outputs.iter().any(|o| o.ends_with(r.as_str())))
            };
            let is_before =
                |other: &Builder| gives_input(other) || other.runs_before.contains(&builder.key);
            (0..count)
                .filter(|&j| j != i && is_before(&builders[j]))
                .collect()
        })
        .collect();
    let mut order = Vec::with_capacity(count);
    if algorithm == Algorithm::Topological {
        // Kahn's algorithm from the last builder to the first.
        let mut open = vec![0; count];
        before.iter().flatten().for_each(|&j| open[j] += 1);
        let mut ready: Vec<usize> = (0..count).filter(|&i| open[i] == 0).collect();
        // The builders are sorted, so the smallest index is the smallest key.
        while let Some(at) = (0..ready.len()).min_by_key(|&r| ready[r]) {
            let next = ready.swap_remove(at);
            order.push(next);
            for &j in &before[next] {
                open[j] -= 1;
                if open[j] == 0 {
                    ready.push(j);
                }
            }
        }
        order.reverse();
    } else {
        let mut starts: Vec<usize> = (0..count).collect();
        if algorithm == Algorithm::Stack {
            starts.reverse();
        }
        let mut is_visited = vec![false; count];
        for start in starts {
            visit(start, &before, &mut is_visited, &mut order);
        }
    }
    let mut position = vec![usize::MAX; count];
    for (at, &i) in order.iter().enumerate() {
        position[i] = at;
    }
    let is_wrong = |i: usize| before[i].iter().any(|&j| position[j] >= position[i]);
    if let Some(i) = (0..count).find(|&i| is_wrong(i)) {
        bail!(
            "`runs_before` in build.yaml has a cycle with {}",
            builders[i].key
        );
    }
    let mut keys: Vec<Option<String>> = builders.into_iter().map(|b| Some(b.key)).collect();
    Ok(order.into_iter().filter_map(|i| keys[i].take()).collect())
}

fn visit(node: usize, before: &[Vec<usize>], is_visited: &mut [bool], order: &mut Vec<usize>) {
    if std::mem::replace(&mut is_visited[node], true) {
        return;
    }
    for &next in &before[node] {
        visit(next, before, is_visited, order);
    }
    order.push(node);
}

#[cfg(test)]
mod tests {
    use super::*;

    /// The builders of these packages, in the order of the build.
    fn order(packages: &[&str], algorithm: Algorithm, global_options: &str) -> Vec<String> {
        let mut all = Vec::new();
        for package in packages {
            let (name, more) = match *package {
                "freezed" => (
                    "freezed",
                    "build_extensions: {.dart: [.freezed.dart]}, \
                     runs_before: ['json_serializable|json_serializable']",
                ),
                "source_gen" => (
                    "combining_builder",
                    "build_extensions: {.dart: [.g.dart]}, required_inputs: [.g.part]",
                ),
                "mockito" => ("mockBuilder", "build_extensions: {.dart: [.mocks.dart]}"),
                name => (name, "build_extensions: {.dart: [.x.g.part]}"),
            };
            let text = format!("builders: {{{name}: {{import: 'package:x/x.dart', {more}}}}}");
            let build = serde_yaml_ng::from_str(&text).unwrap();
            builders(package, false, &build, &mut all);
        }
        let options = serde_yaml_ng::from_str(global_options).unwrap();
        add_global_options(&mut all, &options, "app").unwrap();
        let keys = sort(all, algorithm).unwrap();
        let package = |key: String| key.split(':').next().unwrap().to_owned();
        keys.into_iter().map(package).collect()
    }

    const ALL: &[&str] = &[
        "freezed",
        "json_serializable",
        "mockito",
        "retrofit_generator",
        "source_gen",
    ];

    #[test]
    fn orders() {
        assert_eq!(
            order(ALL, Algorithm::Topological, "{}"),
            [
                "retrofit_generator",
                "freezed",
                "json_serializable",
                "source_gen",
                "mockito"
            ]
        );
        assert_eq!(
            order(ALL, Algorithm::Recursive, "{}"),
            [
                "freezed",
                "json_serializable",
                "mockito",
                "retrofit_generator",
                "source_gen"
            ]
        );
        assert_eq!(
            order(ALL, Algorithm::Stack, "{}"),
            [
                "freezed",
                "json_serializable",
                "retrofit_generator",
                "source_gen",
                "mockito"
            ]
        );
        // Nothing holds freezed in front without json_serializable.
        assert_eq!(
            order(
                &["freezed", "retrofit_generator", "source_gen"],
                Algorithm::Topological,
                "{}"
            ),
            ["retrofit_generator", "source_gen", "freezed"]
        );
    }

    #[test]
    fn global_options() {
        let first = |options: &str| order(ALL, Algorithm::Topological, options)[0].clone();
        for name in [
            "retrofit_generator",
            "retrofit_generator|retrofit_generator",
        ] {
            let options =
                format!("global_options: {{'freezed:freezed': {{runs_before: ['{name}']}}}}");
            assert_eq!(first(&options), "freezed");
        }
        // freezed always runs before json_serializable.
        assert_eq!(
            first("global_options: {json_serializable: {runs_before: [retrofit_generator]}}"),
            "freezed"
        );
    }

    #[test]
    fn cycles() {
        let mut all = Vec::new();
        let build = "builders: {a: {import: 'package:a/a.dart', runs_before: [':b']}, \
                     b: {import: 'package:a/a.dart', runs_before: ['a|a']}}";
        let build = serde_yaml_ng::from_str(build).unwrap();
        builders("a", false, &build, &mut all);
        assert!(sort(all, Algorithm::Topological).is_err());
    }
}
