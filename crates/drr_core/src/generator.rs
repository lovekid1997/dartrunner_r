//! What a ported generator offers to [run](crate::run).

use std::cell::Cell;
use std::path::Path;

use anyhow::Result;
use dartr_element::Ctx;

use crate::constants::Constants;
use crate::graph::Exporters;
use crate::output::Release;
use crate::package::BuilderConfig;
use crate::run::Output;
use crate::session::{Library, Session};

/// What a builder writes.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Kind {
    /// A whole file with this extension, which is a part (`PartBuilder`).
    File(&'static str),
    /// A file with this extension that is a library.
    Library(&'static str),
    /// A section of the `.g.dart` file with this part id
    /// (`SharedPartBuilder`). Sections are ordered by id.
    Shared(&'static str),
}

/// The extension of the file that all shared parts are combined into.
pub const SHARED_EXTENSION: &str = ".g.dart";

impl Kind {
    pub fn extension(self) -> &'static str {
        match self {
            Kind::File(extension) | Kind::Library(extension) => extension,
            Kind::Shared(_) => SHARED_EXTENSION,
        }
    }
}

/// One library to generate for.
pub struct Input<'i, 'c> {
    pub ctx: &'i Ctx<'c>,
    pub library: &'i Library,
    pub session: &'i Session,
    /// The operand of `part of`. Only for [Kind::File].
    pub part_of: &'i str,
    /// The package folder.
    pub root: &'i Path,
    /// The name of the package.
    pub package: &'i str,
    /// The present content of the output.
    pub existing: Option<&'i str>,
    /// The line breaks of the locked dart_style, for the language version of
    /// the library.
    pub release: Release,
    /// Whether the original cannot see the file at an absolute path.
    pub is_hidden: &'i dyn Fn(&str) -> bool,
    pub(crate) reads_more: &'i Cell<bool>,
}

impl Input<'_, '_> {
    /// Must be called when the output depends on more than Dart code and the
    /// package configuration: another file, the environment, or the present
    /// output. The output is then made again in every run.
    pub fn reads_more(&self) {
        self.reads_more.set(true);
    }

    /// Runs [f] with access to the values of annotations.
    pub fn with_constants<T>(&self, f: impl FnOnce(&Constants<'_>) -> T) -> T {
        self.session.with_constants(self.library, |constants| {
            let result = f(constants);
            if constants.reads_more.get() {
                self.reads_more();
            }
            result
        })
    }

    /// The `// @dart=` comment of the library.
    pub fn language_override(&self) -> Option<(u32, u32)> {
        let version = self.ctx.get(self.library.element).language_version;
        version.override_.map(|v| (v.major, v.minor))
    }
}

/// What [Generator::generate] gave for each library, by path relative to the
/// package.
pub struct Collection<'c> {
    pub texts: Vec<(String, Result<Option<String>>)>,
    /// Which libraries export an element, for one of these libraries.
    /// The present content of an output.
    pub existing: &'c dyn Fn(&str) -> Option<String>,
    pub exporters: &'c dyn Fn(&str) -> Exporters<'c>,
}

#[derive(Default)]
pub struct Collected {
    pub outputs: Vec<Output>,
    pub warnings: Vec<String>,
}

pub trait Generator: Sync {
    fn builder(&self) -> &BuilderConfig;

    /// Whether `build.yaml` lets the builder run for [file].
    fn matches(&self, file: &str) -> bool {
        self.builder().matches(file)
    }

    fn kind(&self) -> Kind;

    /// The usual annotations on classes, to find files without a `part`
    /// directive. For [Kind::Library], a file must have one of these texts.
    fn annotations(&self) -> &'static [&'static str];

    /// Whether the library at [file] can have an output.
    fn has_output(&self, _file: &str) -> bool {
        true
    }

    /// The path of the output for the library at [file], both relative to the
    /// package.
    fn output(&self, file: &str) -> String {
        let base = file.strip_suffix(".dart").unwrap_or(file);
        format!("{base}{}", self.kind().extension())
    }

    /// Gets the text of all Dart files of the package, before
    /// [may_have_output](Generator::may_have_output).
    fn see_all(&self, _texts: &[&str]) {}

    /// For [Kind::Library]: whether a file with this [text] can be an input.
    fn may_have_output(&self, _file: &str, text: &str) -> bool {
        self.annotations().iter().any(|a| text.contains(a))
    }

    /// All outputs that a build of the library at [file] could write.
    fn outputs(&self, file: &str) -> Vec<String> {
        vec![self.output(file)]
    }

    /// Whether [generate](Generator::generate) only gives a text for
    /// [collect](Generator::collect), which needs those of all libraries.
    fn collects(&self) -> bool {
        false
    }

    fn collect(&self, _collection: &Collection<'_>) -> Collected {
        Collected::default()
    }

    /// The content of the file or of the shared part, `None` when [input]
    /// has nothing to generate for.
    fn generate(&self, input: &Input<'_, '_>) -> Result<Option<String>>;
}
