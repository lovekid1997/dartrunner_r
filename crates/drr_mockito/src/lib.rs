//! Port of the builder of mockito: `lib/src/builder.dart` of 5.3.2 to 5.9.1.

mod code;
mod mock;
mod order;
mod revive;
mod targets;
mod uris;

use std::sync::{LazyLock, OnceLock};

use anyhow::{Context, Result, bail};
use dartr_link::dump;
use drr_core::emit::CodeBuilder;
use drr_core::generator::{Generator, Input, Kind};
use drr_core::output;
use drr_core::package::{BuilderConfig, Package, encode_path, from_os};
use regex::Regex;

/// The behaviors of `package:mockito`.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum Version {
    V5_3_2,
    V5_4_0,
    V5_4_1,
    V5_4_2,
    V5_4_3,
    V5_4_5,
    V5_4_6,
    V5_5_1,
    V5_6_1,
    V5_7_0,
    V5_8_0,
    V5_8_1,
    V5_9_0,
    V5_9_1,
}

use Version::*;

pub const VERSIONS: &[(&str, Version)] = &[
    ("5.3.2", V5_3_2),
    ("5.4.0", V5_4_0),
    ("5.4.1", V5_4_1),
    ("5.4.2", V5_4_2),
    ("5.4.3", V5_4_3),
    ("5.4.4", V5_4_3),
    ("5.4.5", V5_4_5),
    ("5.4.6", V5_4_6),
    ("5.5.0", V5_4_6),
    ("5.5.1", V5_5_1),
    ("5.6.1", V5_6_1),
    ("5.6.3", V5_6_1),
    ("5.6.4", V5_6_1),
    ("5.6.5", V5_6_1),
    ("5.7.0", V5_7_0),
    ("5.8.0", V5_8_0),
    ("5.8.1", V5_8_1),
    ("5.9.0", V5_9_0),
    ("5.9.1", V5_9_1),
];

/// The generator, when [package] uses mockito.
pub fn load(package: &Package) -> Result<Option<Box<dyn Generator>>> {
    let Some(name) = package.locked_version("mockito") else {
        return Ok(None);
    };
    let version = package.require_version("mockito", VERSIONS)?;
    // Nobody changed the version in the code after 5.4.6. Since 5.8.0 there is
    // none in the header.
    let name = if version >= V5_4_6 {
        "5.4.6".to_owned()
    } else {
        name.to_string()
    };
    let builder = package.builder_config("mockito", "mockBuilder")?;
    let mut extensions = vec![(".dart".to_owned(), ".mocks.dart".to_owned())];
    let option = builder.options.get("build_extensions");
    if version >= V5_4_3
        && let Some(option) = option.filter(|o| !o.is_null())
    {
        let map = option.as_mapping();
        let map = map.context("build.yaml: `build_extensions` of mockito must be a map")?;
        extensions.clear();
        for (input, output) in map {
            match (input.as_str(), output.as_str()) {
                (Some(input), Some(output))
                    if input.ends_with(".dart") && output.ends_with(".mocks.dart") =>
                {
                    extensions.push((input.to_owned(), output.to_owned()));
                }
                _ => bail!("build.yaml: a wrong entry in `build_extensions` of mockito"),
            }
        }
    }
    Ok(Some(Box::new(Mockito {
        builder,
        version,
        has_invalid_type: !package.is_older("analyzer", [5, 13, 0]),
        engine: Engine {
            is_10_2: !package.is_older("analyzer", [10, 2, 0]),
            reads_parts: !package.is_older("source_gen", [3, 0, 0]),
            merges_as_required: !package.is_older("analyzer", [7, 3, 0])
                && package.is_older("analyzer", [12, 1, 0]),
            getters_first: !package.is_older("analyzer", [7, 4, 0]),
            merged_keeps_defaults: !package.is_older("analyzer", [14, 8, 0]),
            is_8: !package.is_older("analyzer", [8, 0, 0]),
        },
        style: CodeBuilder::of(package),
        aliases: OnceLock::new(),
        name,
        extensions,
    })))
}

/// The output of `build_extensions` for the input at [file]: package:build
/// allows `^` for the whole path, and groups such as `{{}}` and `{{name}}`.
fn expected_output(file: &str, input: &str, output: &str) -> Option<String> {
    static GROUP: LazyLock<Regex> = LazyLock::new(|| Regex::new(r"\{\{(\w*)\}\}").unwrap());
    let (is_whole, pattern) = match input.strip_prefix('^') {
        Some(rest) => (true, rest),
        None => (false, input),
    };
    let mut names = Vec::new();
    let mut code = String::new();
    let mut at = 0;
    for group in GROUP.captures_iter(pattern) {
        let all = group.get(0)?;
        code.push_str(&regex::escape(&pattern[at..all.start()]));
        code.push_str("(.+)");
        names.push(group[1].to_owned());
        at = all.end();
    }
    code.push_str(&regex::escape(&pattern[at..]));
    let start = if is_whole { "^" } else { "" };
    let found = Regex::new(&format!("{start}{code}$"))
        .ok()?
        .captures(file)?;
    let whole = found.get(0)?;
    let output = GROUP.replace_all(output, |group: &regex::Captures<'_>| {
        let index = names.iter().position(|n| *n == group[1]);
        index.map_or(String::new(), |i| found[i + 1].to_owned())
    });
    Some(format!("{}{output}", &file[..whole.start()]))
}

/// What depends on the versions of analyzer and source_gen.
#[derive(Clone, Copy, Debug)]
pub struct Engine {
    /// Before 10.2, a constant has its named arguments in the order of the call,
    /// then in that of the declaration, and a type without arguments has
    /// `dynamic` instead of the bounds.
    pub is_10_2: bool,
    /// Constants in parts can be the name of a default value.
    pub reads_parts: bool,
    /// Since 8.0, the parameter of the setter of a variable is `value`, not
    /// `_name`, and the name of a unary minus is `unary-`.
    pub is_8: bool,
    /// From 7.3 to 12.0, two different signatures of a method give one where
    /// optional positional parameters are required.
    pub merges_as_required: bool,
    /// Since 14.8, a merged signature has the default values of the first of
    /// the methods that it can stand for.
    pub merged_keeps_defaults: bool,
    /// See [order::Order].
    pub getters_first: bool,
}

struct Mockito {
    builder: BuilderConfig,
    version: Version,
    has_invalid_type: bool,
    engine: Engine,
    style: CodeBuilder,
    /// Typedefs of the annotations in the package.
    aliases: OnceLock<Vec<String>>,
    extensions: Vec<(String, String)>,
    /// The version, for the header.
    name: String,
}

const IGNORED: &[&str] = &[
    "type=lint",
    "avoid_redundant_argument_values",
    "avoid_setters_without_getters",
    "comment_references",
    "deprecated_member_use",
    "deprecated_member_use_from_same_package",
    "experimental_member_use",
    "implementation_imports",
    "invalid_use_of_visible_for_testing_member",
    "must_be_immutable",
    "prefer_const_constructors",
    "unnecessary_parenthesis",
    "camel_case_types",
    "subtype_of_sealed_class",
    "invalid_use_of_internal_member",
];

impl Mockito {
    fn outputs(&self, file: &str) -> impl Iterator<Item = String> {
        let extensions = self.extensions.iter();
        extensions.filter_map(|(input, output)| expected_output(file, input, output))
    }
}

static ALIAS: LazyLock<Regex> =
    LazyLock::new(|| Regex::new(r"\btypedef\s+(\w+)\s*=\s*(?:\w+\s*\.\s*)?(\w+)\s*;").unwrap());

impl Generator for Mockito {
    fn builder(&self) -> &BuilderConfig {
        &self.builder
    }

    fn kind(&self) -> Kind {
        Kind::Library(".mocks.dart")
    }

    fn annotations(&self) -> &'static [&'static str] {
        &["GenerateMocks", "GenerateNiceMocks"]
    }

    /// Typedefs of the annotations also count.
    fn see_all(&self, texts: &[&str]) {
        let mut names: Vec<String> = Vec::new();
        loop {
            let is_known =
                |c: &str| self.annotations().contains(&c) || names.iter().any(|n| n == c);
            let aliases = texts.iter().flat_map(|t| ALIAS.captures_iter(t));
            let new = aliases.filter(|c| is_known(&c[2]) && !is_known(&c[1]));
            let new: Vec<String> = new.map(|c| c[1].to_owned()).collect();
            if new.is_empty() {
                break;
            }
            names.extend(new);
        }
        let _ = self.aliases.set(names);
    }

    fn may_have_output(&self, _file: &str, text: &str) -> bool {
        let aliases = self.aliases.get().into_iter().flatten().map(String::as_str);
        let mut names = self.annotations().iter().copied().chain(aliases);
        names.any(|n| text.contains(n))
    }

    fn has_output(&self, file: &str) -> bool {
        self.outputs(file).next().is_some()
    }

    fn output(&self, file: &str) -> String {
        self.outputs(file).next().unwrap_or_default()
    }

    fn generate(&self, input: &Input<'_, '_>) -> Result<Option<String>> {
        let ctx = input.ctx;
        let version = &ctx.get(input.library.element).language_version;
        if version
            .override_
            .is_some_and(|v| (v.major, v.minor) < (2, 12))
        {
            bail!("mocks for a library without null safety are not supported");
        }
        let targets = targets::gather(input, self.version, self.engine)?;
        if targets.is_empty() {
            return Ok(None);
        }
        let root = from_os(input.root);
        let file = input.library.path.strip_prefix(&format!("{root}/"));
        let file = file.unwrap_or(&input.library.path);
        let output = self.output(file);
        if self.outputs(file).count() > 1 {
            bail!("build.yaml: `build_extensions` of mockito has two outputs for {file}");
        }
        let (body, conflicts) = input.with_constants(|c| {
            targets::check_names(c, input, &targets)?;
            let uris = uris::Uris::new(
                c,
                &targets,
                root,
                &output,
                input.package,
                self.version,
                self.engine,
                self.style,
            );
            if let Some(value) = uris.problem {
                bail!("mockito cannot read a default value that is or has {value}");
            }
            let mut mocks = mock::Mocks::new(c, uris, self.version, self.has_invalid_type);
            for target in &targets {
                mocks.check(target)?;
            }
            let mut classes = String::new();
            for target in &targets {
                classes.push_str(&mocks.mock(target)?);
            }
            let mut body = "\n\n".to_owned();
            let since = |rule: &str| match rule {
                "deprecated_member_use" | "deprecated_member_use_from_same_package" => V5_4_3,
                "must_be_immutable" => V5_4_5,
                "invalid_use_of_internal_member" => V5_5_1,
                "experimental_member_use" => V5_8_1,
                _ => V5_3_2,
            };
            for rule in IGNORED.iter().filter(|r| self.version >= since(r)) {
                body.push_str(&format!("// ignore_for_file: {rule}\n"));
            }
            body.push('\n');
            mocks.fakes.iter().for_each(|f| body.push_str(f));
            body.push_str(&classes);
            anyhow::Ok((body, mocks.conflicts))
        })?;
        let (imports, body) = code::link(&body, &conflicts, &|_, i| format!("_i{}", i + 1));
        let uri = dump::library_uri(ctx, input.library.element);
        // Since 5.8.1 the path of the input, also for a library in `lib/`.
        let path = match uri.strip_prefix("package:") {
            _ if self.version >= V5_8_1 => format!("{}/{file}", input.package),
            Some(path) => path.to_owned(),
            None => encode_path(&format!("{}/{file}", input.package)),
        };
        let language = match self.version {
            V5_4_1 => "// @dart=2.19",
            _ => "",
        };
        let name = match self.version {
            v if v >= V5_8_0 => String::new(),
            _ => format!("{} ", self.name),
        };
        let code = format!(
            "// Mocks generated by Mockito {name}from annotations\n// in {path}.\n// Do not manually \
             edit this file.\n\n{language}\n\n// ignore_for_file: \
             no_leading_underscores_for_library_prefixes{}{imports}{body}\n",
            self.style.end_of_ignores(),
        );
        let release = if self.version < V5_4_5 {
            input.release
        } else if self.version < V5_4_6 {
            input.release.with_latest_language()
        } else {
            let language = version.effective();
            input
                .release
                .with_language((language.major, language.minor))
        };
        let formatted = output::format(&code, release)?;
        Ok(Some(match self.version {
            v if v >= V5_9_0 => format!("// dart format off\n{formatted}"),
            _ => formatted,
        }))
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn build_extensions() {
        let of = |input, output| expected_output("test/a/b_test.dart", input, output);
        let some = |text: &str| Some(text.to_owned());
        assert_eq!(of(".dart", ".mocks.dart"), some("test/a/b_test.mocks.dart"));
        assert_eq!(
            of("^test/a/b_test.dart", "b.mocks.dart"),
            some("b.mocks.dart")
        );
        assert_eq!(of("^b_test.dart", "b.mocks.dart"), None);
        let group = of("^test/{{}}.dart", "test/mocks/{{}}.mocks.dart");
        assert_eq!(group, some("test/mocks/a/b_test.mocks.dart"));
        let names = of("{{dir}}/{{file}}.dart", "{{dir}}/mocks/{{file}}.mocks.dart");
        assert_eq!(names, some("test/a/mocks/b_test.mocks.dart"));
        assert_eq!(of("^lib/{{}}.dart", "lib/{{}}.mocks.dart"), None);
    }
}
