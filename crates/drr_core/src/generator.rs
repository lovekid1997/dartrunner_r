//! What a ported generator offers to [run](crate::run).

use std::cell::Cell;
use std::path::Path;

use anyhow::Result;
use dartr_element::Ctx;

use crate::constants::Constants;
use crate::package::{BuilderConfig, Toolchain};
use crate::session::{Library, Session};

/// What a builder writes.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Kind {
    /// A whole file with this extension (`PartBuilder`).
    File(&'static str),
    /// A section of the `.g.dart` file with this part id
    /// (`SharedPartBuilder`). Sections are ordered by id.
    Shared(&'static str),
}

/// The extension of the file that all shared parts are combined into.
pub const SHARED_EXTENSION: &str = ".g.dart";

impl Kind {
    pub fn extension(self) -> &'static str {
        match self {
            Kind::File(extension) => extension,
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
    /// The present content of the output.
    pub existing: Option<&'i str>,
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

pub trait Generator: Sync {
    fn builder(&self) -> &BuilderConfig;

    fn kind(&self) -> Kind;

    /// The usual annotations on classes, only to find files without a `part`
    /// directive.
    fn annotations(&self) -> &'static [&'static str];

    /// Whether the generator runs after freezed, and so sees its output.
    fn sees_freezed(&self, toolchain: Toolchain) -> bool;

    /// The content of the file or of the shared part, `None` when [input]
    /// has nothing to generate for.
    fn generate(&self, input: &Input<'_, '_>) -> Result<Option<String>>;
}
