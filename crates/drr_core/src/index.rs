//! What each Dart file declares and which names its declarations use.
//!
//! Reading this from a parsed file is the slow part, so the index is kept
//! between runs and only files that changed are parsed again.

use std::collections::HashMap;
use std::fs::Metadata;
use std::path::Path;
use std::sync::Arc;
use std::time::SystemTime;

use dartr_ast::*;
use dartr_ast_builder::{ParsedUnit, parse_file};
use dartr_driver::cache_store::{
    ByteReader, ByteWriter, Hash128, content_hash, content_hash_bytes,
};
use dartr_driver::file_state::FileConfig;
use dartr_project::fs as project_fs;
use dartr_project::paths::to_os;
use dartr_syntax::TokenId;

/// A string of [Index::strings].
pub type Name = u32;

/// Provided by extensions with operators or a `call` method, which code can
/// use without a name.
const OPERATORS: &str = "operator";

/// Names that generators look for in the imports of a library.
const LOOKED_UP: &[&str] = &[
    OPERATORS,
    "AsyncValue",
    "DiagnosticableTreeMixin",
    "JsonSerializable",
];

/// Names that riverpod_generator looks for since 4.0.10, in a library that uses
/// this class.
const RIVERPOD: &str = "Riverpod";
const RIVERPOD_NAMES: &[&str] = &[
    "ProviderFor",
    "$internal",
    "$mustCallSuper",
    "MissingScopeException",
    "$jsonCodex",
    "ProviderOrFamily",
    "Override",
    "Ref",
    "$Ref",
    "$ClassProviderElement",
    "AnyNotifier",
    "WhenComplete",
    "$Family",
    "$FamilyOverride",
    "$FunctionalProvider",
    "$FutureModifier",
    "$FutureProvider",
    "$StreamProvider",
    "$Provider",
    "$ProviderElement",
    "$FutureProviderElement",
    "$StreamProviderElement",
    "$ProviderPointer",
    "$ProviderOverride",
    "$SyncValueProvider",
    "$AsyncNotifier",
    "$StreamNotifier",
    "$Notifier",
    "$AsyncNotifierProvider",
    "$StreamNotifierProvider",
    "$NotifierProvider",
    "$FunctionalFamilyOverride",
    "$ClassFamilyOverride",
    "PersistResult",
    "FutureOr",
    "Storage",
    "StorageOptions",
    "NotifierPersistX",
];

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum DirectiveKind {
    Import,
    Export,
    Part,
    /// `library` and `part of`.
    Other,
}

#[derive(Clone, Debug, PartialEq)]
pub struct Directive {
    pub kind: DirectiveKind,
    /// The range of the text, in bytes.
    pub range: (u32, u32),
    /// An import with `as`. The prefix hides other declarations with its name.
    pub has_prefix: bool,
    /// The URI, then those of the configurations (`if (dart.library.io)`).
    pub uris: Vec<Name>,
    /// The identifiers in its annotations.
    pub uses: Vec<Name>,
    /// Of `show` (true) and `hide`, each with its names.
    pub combinators: Vec<(bool, Vec<Name>)>,
}

#[derive(Clone, Debug, PartialEq)]
pub struct Declaration {
    pub range: (u32, u32),
    /// The names that lead to this declaration. For an extension also those
    /// of its members, which are used without the name of the extension.
    pub names: Vec<Name>,
    /// All identifiers outside of function bodies.
    pub uses: Vec<Name>,
    /// A class with a constant constructor. To write an instance as code,
    /// generators look at the constants of its library.
    pub has_const_constructor: bool,
    /// A constant, or a class with one.
    pub has_constants: bool,
    /// A `sealed` class: mockito looks at its subtypes.
    pub is_sealed: bool,
    /// Of the text without function bodies.
    pub hash: Hash128,
}

#[derive(Clone, Debug, Default, PartialEq)]
pub struct File {
    pub hash: Hash128,
    /// Of the directives and of the `// @dart=` comment.
    pub directives_hash: Hash128,
    /// The end of the text before the code, when it has a `// @dart=` comment.
    pub prelude: u32,
    /// The first error of the parser. Then the file is only used complete,
    /// because the parser could read a part of it in another way.
    pub syntax_error: Option<String>,
    /// The first wrong directive such as `{@end-tool}` in a doc comment. For the
    /// analyzer, this is an error of the parser from 6.3.0.
    pub doc_error: Option<String>,
    /// Syntax that no generator is ported for, when the library itself has it.
    pub unsupported: Option<String>,
    /// Not UTF-8, for example. The analyzer treats such a file as empty.
    pub is_unreadable: bool,
    pub directives: Vec<Directive>,
    pub declarations: Vec<Declaration>,
}

struct Entry {
    stamp: Hash128,
    file: Arc<File>,
    used: bool,
}

#[derive(Default)]
pub struct Index {
    pub strings: Vec<String>,
    ids: HashMap<String, Name>,
    entries: HashMap<String, Entry>,
    changed: bool,
}

/// A file as parsed, before its names are in the table of the index.
struct Scanned {
    file: File,
    names: Vec<String>,
}

/// Of a file that changed so recently that a second change could have the same
/// time. It equals no other state, so the file is read again in the next run.
const TOO_NEW: Hash128 = [0xff; 16];

/// The state of the file at [path]: its overlay, or what the file system
/// says about it. `None` when there is no file.
fn stamp(path: &str, config: &FileConfig, now: SystemTime) -> Option<Hash128> {
    let mut out = ByteWriter::new();
    out.write_str(&format!("{config:?}"));
    if project_fs::has_overlay(path) {
        out.write_str(&project_fs::read_string_strict(path)?);
    } else {
        let data = std::fs::metadata(to_os(path))
            .ok()
            .filter(Metadata::is_file)?;
        match file_state(&data, now) {
            Some(numbers) => numbers.into_iter().for_each(|n| out.write_u64(n)),
            None if cfg!(unix) => return Some(TOO_NEW),
            None => out.write_bytes(&std::fs::read(to_os(path)).ok()?),
        }
    }
    Some(content_hash_bytes(out.as_slice()))
}

/// Changes with every write to the file, also when the time of the last
/// change is set back. `None` when that is not certain.
#[cfg(unix)]
fn file_state(data: &Metadata, now: SystemTime) -> Option<[u64; 7]> {
    use std::os::unix::fs::MetadataExt;
    let now = now.duration_since(std::time::UNIX_EPOCH);
    // The clock of some file systems has steps of up to two seconds.
    if data.ctime().max(data.mtime()) + 3 > now.ok()?.as_secs() as i64 {
        return None;
    }
    Some([
        data.len(),
        data.dev(),
        data.ino(),
        data.mtime() as u64,
        data.mtime_nsec() as u64,
        data.ctime() as u64,
        data.ctime_nsec() as u64,
    ])
}

/// There is no time that a program cannot set.
#[cfg(not(unix))]
fn file_state(_: &Metadata, _: SystemTime) -> Option<[u64; 7]> {
    None
}

/// `hasExpectedPartDirective`: whether the code has a directive for [part].
/// The name can also be in a comment.
pub(crate) fn has_part_directive(text: &str, part: &str) -> bool {
    let quoted = [format!("'{part}'"), format!("\"{part}\"")];
    let Some(at) = quoted.iter().find_map(|q| text.find(q)) else {
        return false;
    };
    // The usual case needs no parser: a line of its own, and nothing before it
    // that can have more than one line.
    let line = text[..at].rfind('\n').map_or(0, |n| n + 1);
    let is_simple = !["/*", "\"\"\"", "\'\'\'"]
        .iter()
        .any(|s| text[..line].contains(s));
    if is_simple && text[line..at].trim() == "part" {
        return true;
    }
    let text = text.strip_prefix('\u{feff}').unwrap_or(text);
    let unit = parse_file(text, "/library.dart", (3, 5), &[]);
    let ast = &unit.ast;
    ast.list(ast.get(unit.unit).directives).iter().any(|&d| {
        ast.cast::<PartDirective>(d.raw()).is_some_and(|d| {
            let uri = dartr_link::ast_util::string_value(ast, ast.get(d).uri);
            uri.is_some_and(|u| u == part)
        })
    })
}

pub(crate) fn is_part_file(text: &str) -> bool {
    let text = text.strip_prefix('\u{feff}').unwrap_or(text);
    let unit = parse_file(text, "/library.dart", (3, 5), &[]);
    let ast = &unit.ast;
    let mut directives = ast.list(ast.get(unit.unit).directives).iter();
    directives.any(|d| ast.is::<PartOfDirective>(*d))
}

/// The state of all files in [folder] and its folders.
pub(crate) fn folder_state(folder: &Path, now: SystemTime) -> std::io::Result<Vec<u8>> {
    let mut entries: Vec<_> = std::fs::read_dir(folder)?.collect::<Result<_, _>>()?;
    entries.sort_by_key(|e| e.file_name());
    let mut out = ByteWriter::new();
    for entry in entries {
        let path = entry.path();
        out.write_str(&entry.file_name().to_string_lossy());
        let data = std::fs::metadata(&path)?;
        if data.is_dir() {
            out.write_bytes(&folder_state(&path, now)?);
            continue;
        }
        match file_state(&data, now) {
            Some(numbers) => numbers.into_iter().for_each(|n| out.write_u64(n)),
            None => out.write_bytes(&std::fs::read(&path)?),
        }
    }
    Ok(content_hash_bytes(out.as_slice()).to_vec())
}

/// The result of [Index::look_up] for a file that must be parsed.
pub struct Missing(Hash128, Scanned);

impl Index {
    pub fn name(&mut self, text: &str) -> Name {
        if let Some(&id) = self.ids.get(text) {
            return id;
        }
        let id = self.strings.len() as Name;
        self.strings.push(text.to_owned());
        self.ids.insert(text.to_owned(), id);
        id
    }

    pub(crate) fn known(&self, text: &str) -> Option<Name> {
        self.ids.get(text).copied()
    }

    /// The names that every library may use.
    pub fn looked_up(&mut self) -> Vec<Name> {
        LOOKED_UP.iter().map(|n| self.name(n)).collect()
    }

    /// The annotations for which mockito looks at the subtypes of sealed classes.
    pub fn mocks(&mut self) -> Vec<Name> {
        let names = ["GenerateMocks", "GenerateNiceMocks"];
        names.iter().map(|n| self.name(n)).collect()
    }

    /// A name, and the names that generators look for when a library uses it.
    pub fn implied(&mut self) -> (Name, Vec<Name>) {
        let names = RIVERPOD_NAMES.iter().map(|n| self.name(n)).collect();
        (self.name(RIVERPOD), names)
    }

    /// Reads the file at [path] unless the index has its present state.
    pub fn look_up(&self, path: &str, config: &FileConfig) -> Option<Missing> {
        self.look_up_at(path, config, SystemTime::now())
    }

    fn look_up_at(&self, path: &str, config: &FileConfig, now: SystemTime) -> Option<Missing> {
        let stamp = stamp(path, config, now).unwrap_or_default();
        if stamp != TOO_NEW && self.entries.get(path).is_some_and(|e| e.stamp == stamp) {
            return None;
        }
        let text = project_fs::read_string_strict(path);
        let mut scanned = scan(text.as_deref().unwrap_or_default(), path, config);
        scanned.file.is_unreadable = text.is_none() && to_os(path).is_file();
        Some(Missing(stamp, scanned))
    }

    pub fn add(&mut self, path: &str, missing: Missing) {
        let Missing(stamp, Scanned { mut file, names }) = missing;
        let ids: Vec<Name> = names.iter().map(|n| self.name(n)).collect();
        rename(&mut file, &|n| ids[n as usize]);
        let entry = Entry {
            stamp,
            file: Arc::new(file),
            used: true,
        };
        self.entries.insert(path.to_owned(), entry);
        self.changed = true;
    }

    /// The file at [path], after [Index::look_up] and [Index::add].
    pub fn file(&mut self, path: &str) -> Arc<File> {
        let entry = self.entries.get_mut(path).expect("an indexed file");
        entry.used = true;
        entry.file.clone()
    }
}

fn rename(file: &mut File, id: &dyn Fn(Name) -> Name) {
    let lists = (file.directives.iter_mut().flat_map(|d| {
        let combinators = d.combinators.iter_mut().map(|c| &mut c.1);
        [&mut d.uris, &mut d.uses].into_iter().chain(combinators)
    }))
    .chain(
        file.declarations
            .iter_mut()
            .flat_map(|d| [&mut d.names, &mut d.uses]),
    );
    for name in lists.flatten() {
        *name = id(*name);
    }
}

// ---- parsing ----

struct Names {
    all: Vec<String>,
    ids: HashMap<String, Name>,
}

impl Names {
    fn id(&mut self, text: &str) -> Name {
        if let Some(&id) = self.ids.get(text) {
            return id;
        }
        let id = self.all.len() as Name;
        self.all.push(text.to_owned());
        self.ids.insert(text.to_owned(), id);
        id
    }
}

fn scan(text: &str, path: &str, config: &FileConfig) -> Scanned {
    let version = config.package_language_version;
    scan_with(text, |t| parse_file(t, path, version, &config.experiments))
}

fn scan_with(text: &str, parse: impl Fn(&str) -> ParsedUnit) -> Scanned {
    // As [Graph::slices] does, so that the ranges fit.
    let text = text.strip_prefix('\u{feff}').unwrap_or(text);
    let parsed = parse(text);
    let offsets = Offsets::new(text);
    let ast = &parsed.ast;
    let mut names = Names {
        all: Vec::new(),
        ids: HashMap::new(),
    };
    let unit = ast.get(parsed.unit);
    let directives: Vec<Directive> = ast
        .list(unit.directives)
        .iter()
        .map(|&d| directive(ast, d.raw(), &offsets, &mut names))
        .collect();
    let declarations: Vec<Declaration> = ast
        .list(unit.declarations)
        .iter()
        .map(|&d| declaration(&parsed, d.raw(), text, &offsets, &mut names))
        .collect();
    let first = (directives.first().map(|d| d.range.0))
        .or(declarations.first().map(|d| d.range.0))
        .unwrap_or(0);
    let has_override = text[..first as usize].contains("@dart");
    let prelude = if has_override { first } else { 0 };
    let mut code = text[..prelude as usize].to_owned();
    for d in &directives {
        code.push_str(&text[d.range.0 as usize..d.range.1 as usize]);
        code.push('\n');
    }
    let error = |in_doc: bool| {
        let mut errors = parsed.diagnostics.iter();
        let first = errors.find(|d| d.code.unique_name.contains("doc_directive") == in_doc)?;
        let line = (parsed.line_info)
            .get_location(first.offset as u32)
            .line_number;
        Some(format!("line {line}: {}", first.message))
    };
    Scanned {
        file: File {
            hash: content_hash(text),
            directives_hash: content_hash_bytes(code.as_bytes()),
            prelude,
            syntax_error: error(false).or_else(|| {
                let unit = parsed.unit.into();
                let version = &parsed.language_version;
                if let Some(v) = version.override_
                    && v > version.package.max(NEWEST)
                {
                    return Some(format!(
                        "line 1: The language version {}.{} is not supported.",
                        v.0, v.1
                    ));
                }
                let found = missed_error(ast, unit).or_else(|| {
                    let has_this = text.contains("this.");
                    has_this.then(|| wrong_local(ast, unit, false)).flatten()
                });
                let (offset, message) = found.or_else(|| {
                    let has_yield = text.contains("yield") && text.contains("async");
                    has_yield.then(|| wrong_yield(ast, unit, false)).flatten()
                })?;
                let line = parsed.line_info.get_location(offset as u32).line_number;
                Some(format!("line {line}: {message}"))
            }),
            doc_error: error(true),
            unsupported: (parsed.ast.list(unit.declarations).iter())
                .find(|&&d| has_primary_constructor(ast, d.raw()))
                .map(|&d| {
                    let offset = offsets.range(ast, d.raw()).0;
                    let line = parsed.line_info.get_location(offset).line_number;
                    format!("line {line}: primary constructors are not supported yet")
                }),
            is_unreadable: false,
            directives,
            declarations,
        },
        names: names.all,
    }
}

/// Of a class or an enum: an extension type always has one.
fn has_primary_constructor(ast: &Ast, node: NodeId) -> bool {
    let part = if let Some(class) = ast.cast::<ClassDeclaration>(node) {
        ast.get(class).name_part
    } else if let Some(class) = ast.cast::<EnumDeclaration>(node) {
        ast.get(class).name_part
    } else {
        return false;
    };
    ast.cast::<PrimaryConstructorDeclaration>(part).is_some()
}

/// The offset and the message of the first error below [node] that is one of
/// the parser only for older analyzers. For newer ones, it is an error of a
/// later step.
fn missed_error(ast: &Ast, node: NodeId) -> Option<(usize, &'static str)> {
    let has_body = |body: Id<FunctionBody>| !ast.is::<EmptyFunctionBody>(body);
    let mut found = None;
    if let Some(list) = ast.cast::<VariableDeclarationList>(node) {
        let list = &ast[list];
        let keyword = list.keyword.map(|k| ast.tokens.lexeme(k));
        let variables = ast.list(list.variables).iter();
        let is_open = variables.clone().any(|&v| ast[v].initializer.is_none());
        let parent = ast.parent(node);
        let is_top_level = parent.is_some_and(|p| {
            let parent = ast.cast::<TopLevelVariableDeclaration>(p);
            parent.is_some_and(|p| ast[p].external_keyword.is_none())
        });
        if is_open && keyword == Some("const") {
            found = Some("A constant must be initialized.");
        } else if is_open && keyword == Some("final") && is_top_level && list.late_keyword.is_none()
        {
            found = Some("A final variable must be initialized.");
        }
    } else if let Some(function) = ast.cast::<FunctionDeclaration>(node) {
        let function = &ast[function];
        if function.external_keyword.is_some() && has_body(ast[function.function_expression].body) {
            found = Some("An external function cannot have a body.");
        }
    } else if let Some(method) = ast.cast::<MethodDeclaration>(node) {
        if ast[method].external_keyword.is_some() && has_body(ast[method].body) {
            found = Some("An external method cannot have a body.");
        }
    } else if ast.is::<FieldFormalParameter>(node) {
        // The list of the parameter itself, not one around a function type.
        let mut parents = std::iter::successors(ast.parent(node), |&p| ast.parent(p));
        let list = parents.find(|&p| ast.is::<FormalParameterList>(p));
        let owner = list.and_then(|l| ast.parent(l));
        if !owner.is_some_and(|o| ast.is::<ConstructorDeclaration>(o)) {
            found = Some("Field formal parameters can only be used in a constructor.");
        }
    } else if let Some(ty) = ast.cast::<ExtensionTypeDeclaration>(node) {
        let part = ast[ty].name_part;
        if let Some(primary) = ast.cast::<PrimaryConstructorDeclaration>(part) {
            let list = &ast[ast[primary].formal_parameters];
            let end = ast.tokens.previous(list.right_parenthesis);
            let is_right = match ast.list(list.parameters) {
                &[only] => (ast.cast::<RegularFormalParameter>(only)).is_some_and(|p| {
                    let p = &ast[p];
                    p.type_.is_some() && p.const_final_or_var_keyword.is_none()
                }),
                _ => false,
            };
            if !is_right || ast.tokens.lexeme(end) == "," {
                found = Some("An extension type needs one representation field with a type.");
            }
        }
    } else if let Some(constructor) = ast.cast::<ConstructorDeclaration>(node) {
        let constructor = &ast[constructor];
        let mut initializers = ast.list(constructor.initializers).iter();
        if !has_body(constructor.body) {
        } else if constructor.external_keyword.is_some() {
            found = Some("An external constructor cannot have a body.");
        } else if constructor.const_keyword.is_some() && constructor.factory_keyword.is_some() {
            found = Some("Only redirecting factory constructors can be `const`.");
        } else if constructor.const_keyword.is_some() {
            found = Some("A const constructor cannot have a body.");
        } else if initializers.any(|&i| ast.is::<RedirectingConstructorInvocation>(i)) {
            found = Some("Redirecting constructors cannot have a body.");
        }
    } else if let Some(extension) = ast.cast::<ExtensionDeclaration>(node)
        && let Some(body) = ast.cast::<BlockClassBody>(ast[extension].body)
    {
        let mut members = ast.list(ast[body].members).iter();
        let is_wrong =
            |f: &FieldDeclaration| f.static_keyword.is_none() && f.external_keyword.is_none();
        let is_abstract = |&m: &Id<ClassMember>| {
            (ast.cast::<MethodDeclaration>(m))
                .is_some_and(|m| ast[m].external_keyword.is_none() && !has_body(ast[m].body))
        };
        if members.clone().any(is_abstract) {
            found = Some("Extensions cannot declare abstract members.");
        }
        if members.any(|&m| {
            ast.cast::<FieldDeclaration>(m)
                .is_some_and(|f| is_wrong(&ast[f]))
        }) {
            found = Some("Extensions cannot have fields.");
        }
    }
    if let Some(message) = found {
        return Some((ast.offset(node) as usize, message));
    }
    // Errors in function bodies are reported by the parser.
    if ast.is::<FunctionBody>(node) || ast.is::<Expression>(node) {
        return None;
    }
    (ast.children(node).into_iter()).find_map(|child| missed_error(ast, child))
}

/// The first `this.x` as a parameter of a function in a function. [is_local]:
/// whether [node] is in one.
fn wrong_local(ast: &Ast, node: NodeId, is_local: bool) -> Option<(usize, &'static str)> {
    if is_local && ast.is::<FieldFormalParameter>(node) {
        let message = "Field formal parameters can only be used in a constructor.";
        return Some((ast.offset(node) as usize, message));
    }
    let is_local = is_local || ast.is::<FunctionBody>(node);
    (ast.children(node).into_iter()).find_map(|child| wrong_local(ast, child, is_local))
}

/// The newest version of the language that this program is compared with.
const NEWEST: (u32, u32) = (3, 5);

/// The first `yield` in a function with `async`. [is_async]: whether [node] is in
/// one.
fn wrong_yield(ast: &Ast, node: NodeId, is_async: bool) -> Option<(usize, &'static str)> {
    let mut is_async = is_async;
    if ast.is::<FunctionBody>(node) {
        is_async = ast.cast::<BlockFunctionBody>(node).is_some_and(|b| {
            let keyword = ast[b].keyword.map(|k| ast.tokens.lexeme(k));
            keyword == Some("async") && ast[b].star.is_none()
        });
    } else if is_async && ast.is::<YieldStatement>(node) {
        let message = "`yield` is only for functions with `async*` or `sync*`.";
        return Some((ast.offset(node) as usize, message));
    }
    (ast.children(node).into_iter()).find_map(|child| wrong_yield(ast, child, is_async))
}

/// The names that the generated code [text] declares, and whether it has
/// constants.
pub fn declared_names(text: &str) -> (Vec<String>, bool) {
    let scanned = scan_with(text, |t| parse_file(t, "/generated.dart", (3, 6), &[]));
    let declarations = &scanned.file.declarations;
    let names = declarations.iter().flat_map(|d| &d.names);
    let names = names.map(|&n| scanned.names[n as usize].clone()).collect();
    (names, declarations.iter().any(|d| d.has_constants))
}

/// Byte offsets for the UTF-16 offsets of the parser.
struct Offsets(Option<Vec<u32>>);

impl Offsets {
    fn new(text: &str) -> Offsets {
        if text.is_ascii() {
            return Offsets(None);
        }
        let mut out = Vec::with_capacity(text.len());
        for (at, c) in text.char_indices() {
            out.extend(std::iter::repeat_n(at as u32, c.len_utf16()));
        }
        out.push(text.len() as u32);
        Offsets(Some(out))
    }

    fn range(&self, ast: &Ast, node: NodeId) -> (u32, u32) {
        let at = |offset: u32| match &self.0 {
            None => offset,
            Some(all) => all[offset as usize],
        };
        (at(ast.offset(node)), at(ast.end(node)))
    }
}

fn directive(ast: &Ast, node: NodeId, offsets: &Offsets, names: &mut Names) -> Directive {
    let mut uris = Vec::new();
    let mut add = |uri: Id<StringLiteral>| {
        if let Some(text) = dartr_link::ast_util::string_value(ast, uri) {
            uris.push(names.id(&text));
        }
    };
    let mut with_configurations = |uri, configurations: NodeList<Configuration>| {
        add(uri);
        for &c in ast.list(configurations) {
            add(ast.get(c).uri);
        }
    };
    let kind = if let Some(d) = ast.cast::<ImportDirective>(node) {
        with_configurations(ast.get(d).uri, ast.get(d).configurations);
        DirectiveKind::Import
    } else if let Some(d) = ast.cast::<ExportDirective>(node) {
        with_configurations(ast.get(d).uri, ast.get(d).configurations);
        DirectiveKind::Export
    } else if let Some(d) = ast.cast::<PartDirective>(node) {
        with_configurations(ast.get(d).uri, NodeList::default());
        DirectiveKind::Part
    } else {
        DirectiveKind::Other
    };
    let import = ast.cast::<ImportDirective>(node);
    let mut combinators = Vec::new();
    for child in ast.children(node) {
        let (is_show, shown) = if let Some(c) = ast.cast::<ShowCombinator>(child) {
            (true, ast.get(c).shown_names)
        } else if let Some(c) = ast.cast::<HideCombinator>(child) {
            (false, ast.get(c).hidden_names)
        } else {
            continue;
        };
        let shown = ast.list(shown).iter();
        let shown = shown.map(|&n| names.id(ast.tokens.lexeme(ast.get(n).token)));
        combinators.push((is_show, shown.collect()));
    }
    let mut scan = Uses::new(ast, offsets, names);
    for child in ast.children(node) {
        if ast.is::<Annotation>(child) {
            scan.visit(child, true);
        }
    }
    let uses = scan.uses;
    Directive {
        uses,
        combinators,
        has_prefix: import.is_some_and(|d| ast.get(d).prefix.is_some()),
        kind,
        range: offsets.range(ast, node),
        uris,
    }
}

fn declaration(
    parsed: &ParsedUnit,
    node: NodeId,
    text: &str,
    offsets: &Offsets,
    names: &mut Names,
) -> Declaration {
    let ast = &parsed.ast;
    let lexeme = |token| ast.tokens.lexeme(token);
    let class_name = |part| dartr_link::ast_util::class_name_part_name(ast, part);
    let mut own: Vec<&str> = Vec::new();
    if let Some(d) = ast.cast::<ClassDeclaration>(node) {
        own.push(lexeme(class_name(ast.get(d).name_part)));
    } else if let Some(d) = ast.cast::<EnumDeclaration>(node) {
        own.push(lexeme(class_name(ast.get(d).name_part)));
    } else if let Some(d) = ast.cast::<ExtensionTypeDeclaration>(node) {
        own.push(lexeme(class_name(ast.get(d).name_part)));
    } else if let Some(d) = ast.cast::<MixinDeclaration>(node) {
        own.push(lexeme(ast.get(d).name));
    } else if let Some(d) = ast.cast::<ClassTypeAlias>(node) {
        own.push(lexeme(ast.get(d).name));
    } else if let Some(d) = ast.cast::<GenericTypeAlias>(node) {
        own.push(lexeme(ast.get(d).name));
    } else if let Some(d) = ast.cast::<FunctionTypeAlias>(node) {
        own.push(lexeme(ast.get(d).name));
    } else if let Some(d) = ast.cast::<FunctionDeclaration>(node) {
        let name = lexeme(ast.get(d).name);
        own.push(name);
        // retrofit_generator looks for `serializeX` next to the class `X`.
        own.extend(name.strip_prefix("serialize").filter(|n| !n.is_empty()));
    } else if let Some(d) = ast.cast::<TopLevelVariableDeclaration>(node) {
        for &v in ast.list(ast.get(ast.get(d).variables).variables) {
            own.push(lexeme(ast.get(v).name));
        }
    } else if let Some(d) = ast.cast::<ExtensionDeclaration>(node) {
        own.extend(ast.get(d).name.map(lexeme));
        for member in ast.children(ast.get(d).body) {
            if let Some(m) = ast.cast::<MethodDeclaration>(member) {
                let name = lexeme(ast.get(m).name);
                let is_implicit = ast.get(m).operator_keyword.is_some() || name == "call";
                own.push(if is_implicit { OPERATORS } else { name });
            }
        }
    } else {
        // Unknown code: always kept.
        own.push(OPERATORS);
    }
    let names_ = own.into_iter().map(|n| names.id(n)).collect();
    let mut scan = Uses::new(ast, offsets, names);
    scan.visit(node, false);
    let Uses {
        mut uses,
        bodies,
        has_const_constructor,
        has_constants,
        ..
    } = scan;
    uses.sort_unstable();
    uses.dedup();
    let range = offsets.range(ast, node);
    let mut signature = String::new();
    let mut from = range.0;
    for body in bodies {
        signature.push_str(&text[from as usize..body.0 as usize]);
        // Keeps `;`, `{`, `=>` and `async` apart.
        signature.push_str(
            text[body.0 as usize..body.1 as usize]
                .get(..2)
                .unwrap_or(";"),
        );
        from = body.1;
    }
    signature.push_str(&text[from as usize..range.1 as usize]);
    Declaration {
        range,
        names: names_,
        uses,
        has_const_constructor,
        has_constants,
        is_sealed: (ast.cast::<ClassDeclaration>(node))
            .is_some_and(|c| ast.get(c).sealed_keyword.is_some()),
        hash: content_hash_bytes(signature.as_bytes()),
    }
}

struct Uses<'a> {
    ast: &'a Ast,
    offsets: &'a Offsets,
    names: &'a mut Names,
    uses: Vec<Name>,
    has_const_constructor: bool,
    has_constants: bool,
    bodies: Vec<(u32, u32)>,
}

impl<'a> Uses<'a> {
    fn new(ast: &'a Ast, offsets: &'a Offsets, names: &'a mut Names) -> Uses<'a> {
        Uses {
            ast,
            offsets,
            names,
            uses: Vec::new(),
            has_const_constructor: false,
            has_constants: false,
            bodies: Vec::new(),
        }
    }

    /// [in_value]: inside of the value of a variable or a constant. The type
    /// can come from a function body there.
    fn visit(&mut self, node: NodeId, in_value: bool) {
        let ast = self.ast;
        if ast.is::<Comment>(node) {
            return;
        }
        if !in_value && ast.is::<FunctionBody>(node) {
            self.bodies.push(self.offsets.range(ast, node));
            return;
        }
        // Only constants depend on what a factory redirects to. It is often a
        // generated class.
        let mut target = None;
        if let Some(c) = ast.cast::<ConstructorDeclaration>(node) {
            let c = ast.get(c);
            self.has_const_constructor |= c.const_keyword.is_some();
            if c.const_keyword.is_none() {
                target = c.redirected_constructor.map(NodeId::from);
            }
        } else if let Some(c) = ast.cast::<PrimaryConstructorDeclaration>(node) {
            self.has_const_constructor |= ast.get(c).const_keyword.is_some();
        } else if let Some(v) = ast.cast::<VariableDeclarationList>(node) {
            self.has_constants |= dartr_link::ast_util::variable_list_is_const(ast, v);
        } else if ast.is::<ClassTypeAlias>(node) {
            // It gets the constant constructors of its superclass.
            self.has_const_constructor = true;
        }
        let in_value = in_value
            || ast.is::<VariableDeclaration>(node)
            || ast.is::<ConstructorInitializer>(node)
            || ast.is::<Annotation>(node)
            || ast.is::<FormalParameter>(node);
        let declared = declared_name(ast, node);
        for child in ast.child_entities(node) {
            match child {
                Entity::Node(child) if Some(child) == target => {}
                Entity::Node(child) => self.visit(child, in_value),
                Entity::Token(token) => {
                    let name = ast.tokens.lexeme(token);
                    if Some(token) != declared && ast.tokens.get(token).is_identifier() {
                        self.uses.push(self.names.id(name));
                    }
                }
            }
        }
    }
}

/// The token that only gives a name to [node], and so is not a use. Every
/// other identifier counts as a use, also in syntax that is not known here:
/// that can keep too much, but never lose something.
fn declared_name(ast: &Ast, node: NodeId) -> Option<TokenId> {
    macro_rules! names {
        ($($kind:ident . $field:ident),* $(,)?) => {
            $(if let Some(n) = ast.cast::<$kind>(node) {
                return ast.get(n).$field.into();
            })*
        };
    }
    names!(
        ClassTypeAlias.name,
        ConstructorDeclaration.name,
        EnumConstantDeclaration.name,
        ExtensionDeclaration.name,
        FieldFormalParameter.name,
        FunctionDeclaration.name,
        FunctionTypeAlias.name,
        GenericTypeAlias.name,
        Label.name,
        MethodDeclaration.name,
        MixinDeclaration.name,
        NameWithTypeParameters.type_name,
        NamedArgument.name,
        RecordLiteralNamedField.name,
        RecordTypeAnnotationNamedField.name,
        RecordTypeAnnotationPositionalField.name,
        RegularFormalParameter.name,
        SuperFormalParameter.name,
        TypeParameter.name,
        VariableDeclaration.name,
    );
    None
}

// ---- storage ----

impl Index {
    /// Reads a saved index; an empty one when the file is missing or not
    /// complete.
    pub fn load(path: &Path, salt: &Hash128) -> Index {
        let bytes = std::fs::read(path).unwrap_or_default();
        let payload = dartr_driver::cache_store::unwrap_payload(&bytes, salt);
        payload.and_then(decode).unwrap_or_default()
    }

    /// Saves the files that this run used, when any of them is new.
    pub fn save(&mut self, path: &Path, salt: &Hash128) -> std::io::Result<()> {
        if !self.changed {
            return Ok(());
        }
        let mut ids: HashMap<Name, Name> = HashMap::new();
        let mut strings: Vec<&str> = Vec::new();
        let mut files = ByteWriter::new();
        let mut count = 0;
        for (path, entry) in self.entries.iter().filter(|(_, e)| e.used) {
            count += 1;
            files.write_str(path);
            files.write_hash128(&entry.stamp);
            files.write_hash128(&entry.file.hash);
            files.write_hash128(&entry.file.directives_hash);
            files.write_u32(entry.file.prelude);
            files.write_opt_str(entry.file.syntax_error.as_deref());
            files.write_opt_str(entry.file.doc_error.as_deref());
            files.write_opt_str(entry.file.unsupported.as_deref());
            files.write_bool(entry.file.is_unreadable);
            let mut list = |out: &mut ByteWriter, names: &[Name]| {
                out.write_u32(names.len() as u32);
                for &name in names {
                    out.write_u32(*ids.entry(name).or_insert_with(|| {
                        strings.push(&self.strings[name as usize]);
                        strings.len() as Name - 1
                    }));
                }
            };
            files.write_u32(entry.file.directives.len() as u32);
            for d in &entry.file.directives {
                files.write_u8(d.kind as u8);
                files.write_bool(d.has_prefix);
                files.write_u32(d.range.0);
                files.write_u32(d.range.1);
                list(&mut files, &d.uris);
                list(&mut files, &d.uses);
                files.write_u32(d.combinators.len() as u32);
                for (is_show, names) in &d.combinators {
                    files.write_bool(*is_show);
                    list(&mut files, names);
                }
            }
            files.write_u32(entry.file.declarations.len() as u32);
            for d in &entry.file.declarations {
                files.write_u32(d.range.0);
                files.write_u32(d.range.1);
                files.write_hash128(&d.hash);
                files.write_bool(d.has_const_constructor);
                files.write_bool(d.has_constants);
                files.write_bool(d.is_sealed);
                list(&mut files, &d.names);
                list(&mut files, &d.uses);
            }
        }
        let mut out = ByteWriter::new();
        out.write_u32(strings.len() as u32);
        for s in strings {
            out.write_str(s);
        }
        out.write_u32(count);
        out.write_raw_bytes(files.as_slice());
        crate::cache::write(path, salt, out.as_slice())
    }
}

fn decode(bytes: &[u8]) -> Option<Index> {
    let mut input = ByteReader::new(bytes);
    let mut index = Index::default();
    for id in 0..input.read_u32()? {
        let text = input.read_string()?;
        index.ids.insert(text.clone(), id);
        index.strings.push(text);
    }
    for _ in 0..input.read_u32()? {
        let path = input.read_string()?;
        let stamp = input.read_hash128()?;
        let mut file = File {
            hash: input.read_hash128()?,
            directives_hash: input.read_hash128()?,
            prelude: input.read_u32()?,
            syntax_error: input.read_opt_string()?,
            doc_error: input.read_opt_string()?,
            unsupported: input.read_opt_string()?,
            is_unreadable: input.read_bool()?,
            ..File::default()
        };
        for _ in 0..input.read_u32()? {
            file.directives.push(Directive {
                kind: match input.read_u8()? {
                    0 => DirectiveKind::Import,
                    1 => DirectiveKind::Export,
                    2 => DirectiveKind::Part,
                    _ => DirectiveKind::Other,
                },
                has_prefix: input.read_bool()?,
                range: (input.read_u32()?, input.read_u32()?),
                uris: input.read_u32_vec()?,
                uses: input.read_u32_vec()?,
                combinators: (0..input.read_u32()?)
                    .map(|_| Some((input.read_bool()?, input.read_u32_vec()?)))
                    .collect::<Option<_>>()?,
            });
        }
        for _ in 0..input.read_u32()? {
            file.declarations.push(Declaration {
                range: (input.read_u32()?, input.read_u32()?),
                hash: input.read_hash128()?,
                has_const_constructor: input.read_bool()?,
                has_constants: input.read_bool()?,
                is_sealed: input.read_bool()?,
                names: input.read_u32_vec()?,
                uses: input.read_u32_vec()?,
            });
        }
        let entry = Entry {
            stamp,
            file: Arc::new(file),
            used: false,
        };
        index.entries.insert(path, entry);
    }
    Some(index)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn part_directives() {
        let has = |text: &str| has_part_directive(text, "a.g.dart");
        assert!(has("import 'b.dart';\npart 'a.g.dart';\n"));
        assert!(has("part\t\"a.g.dart\";"));
        assert!(has("/* a */ part 'a.g.dart';"));
        assert!(has(
            "/* a */\n// part 'a.g.dart';\npart 'b.dart'; part 'a.g.dart';"
        ));
        assert!(!has("part 'b.g.dart';"));
        assert!(!has("// part 'a.g.dart';\nclass A {}"));
        assert!(!has("/*\npart 'a.g.dart';\n*/\nclass A {}"));
        assert!(!has("/// See 'a.g.dart'.\nclass A {}"));
        assert!(!has("import 'a.g.dart';\nclass A {}"));
        assert!(!has("const a = \'\'\'\npart 'a.g.dart';\n\'\'\';"));
    }

    fn config() -> FileConfig {
        FileConfig {
            package_language_version: (3, 5),
            experiments: Vec::new(),
        }
    }

    /// The names and the uses of every declaration.
    fn declarations(text: &str) -> Vec<(String, String)> {
        let scanned = scan(text, "/a.dart", &config());
        let list = |ids: &[Name]| {
            let mut out: Vec<&str> = ids.iter().map(|&i| &*scanned.names[i as usize]).collect();
            out.sort_unstable();
            out.join(" ")
        };
        let all = scanned.file.declarations.iter();
        all.map(|d| (list(&d.names), list(&d.uses))).collect()
    }

    /// Without the keywords that can also be names: they count as uses.
    fn one(text: &str) -> (String, String) {
        let (names, uses) = declarations(text).remove(0);
        let keywords = ["extension", "factory", "get", "on", "operator", "typedef"];
        let uses: Vec<&str> = uses.split(' ').filter(|u| !keywords.contains(u)).collect();
        (names, uses.join(" "))
    }

    fn pair(names: &str, uses: &str) -> (String, String) {
        (names.to_owned(), uses.to_owned())
    }

    #[test]
    fn names_of_declarations() {
        let text = "class A {} mixin B {} enum C { a } typedef D = E; typedef F(); \
                    int g() => 0; int h = 0, i = 1; class J = K with L; extension type M(N n) {}";
        let names: Vec<String> = declarations(text).into_iter().map(|d| d.0).collect();
        assert_eq!(names, ["A", "B", "C", "D", "F", "g", "h i", "J", "M"]);
    }

    #[test]
    fn extensions_are_found_by_their_members() {
        assert_eq!(
            one("extension on A { int get b => c; }"),
            pair("b", "A int")
        );
        assert_eq!(
            one("extension X on A { D call() => c; }"),
            pair("X operator", "A D")
        );
        assert_eq!(
            one("extension on A { D operator +(E e) => c; }"),
            pair("operator", "A D E")
        );
    }

    #[test]
    fn function_bodies_do_not_count() {
        assert_eq!(one("A f(B b) { return C(); }"), pair("f", "A B"));
        let class = "class X { X() : a = B() { C(); } D d() => E(); }";
        assert_eq!(one(class), pair("X", "B D X a"));
    }

    #[test]
    fn targets_of_factories_do_not_count() {
        assert_eq!(one("class A { factory A(B b) = C.d; }").1, "A B");
    }

    #[test]
    fn every_identifier_counts() {
        assert_eq!(one("class A { const factory A() = B.c; }").1, "A B c");
        assert_eq!(one("class A { p.B? b; }").1, "B p");
        assert_eq!(
            one("class A<T extends B> { A(this.c, {super.d, E? e}); }").1,
            "A B E"
        );
        assert_eq!(
            one("@A(b: C.d) typedef F = (G, {H i}) Function<J>(K k);").1,
            "A C Function G H K d"
        );
        assert_eq!(
            one("final a = switch (b) { C(:var d) => e, _ => F(g).h };").1,
            "C F _ b d e g h"
        );
    }

    #[test]
    fn serializers_are_found_by_their_class() {
        assert_eq!(one("A serializeB(B b) => c;"), pair("B serializeB", "A B"));
    }

    #[test]
    fn primary_constructors() {
        let config = FileConfig {
            package_language_version: (3, 13),
            experiments: Vec::new(),
        };
        let file = |text: &str| scan(text, "/a.dart", &config).file;
        let reason = |text: &str| file(text).unsupported;
        let expected = "line 2: primary constructors are not supported yet";
        for text in [
            "class A {}\nclass B(final int x);",
            "class A {}\nclass const B(final int x) { int y = 1; }",
            "class A {}\nenum E(final int x) { a(1) }",
        ] {
            assert_eq!(file(text).syntax_error, None, "{text}");
            assert_eq!(reason(text).as_deref(), Some(expected), "{text}");
        }
        assert_eq!(reason("extension type A(int x) {}\nclass B { B(); }"), None);
        assert!(file("class const B(final int x);").declarations[0].has_const_constructor);
    }

    #[test]
    fn constants() {
        let flags = |text: &str| {
            let file = scan(text, "/a.dart", &config()).file;
            let d = &file.declarations[0];
            (d.has_const_constructor, d.has_constants)
        };
        assert_eq!(flags("class A { const A(); }"), (true, false));
        assert_eq!(
            flags("class A { static const a = 1; final b = 2; }"),
            (false, true)
        );
        assert_eq!(flags("const a = 1;"), (false, true));
        assert_eq!(flags("class A = B with C;"), (true, false));
        assert_eq!(
            flags("class A { A(); final b = const C(); }"),
            (false, false)
        );
    }

    #[test]
    fn function_bodies_in_values_count() {
        assert_eq!(one("final a = () { return B(); };"), pair("a", "B"));
        assert_eq!(one("class A { final b = [() => C()]; }"), pair("A", "C"));
    }

    #[test]
    fn the_hash_ignores_only_bodies() {
        let hash = |text: &str| scan(text, "/a.dart", &config()).file.declarations[0].hash;
        assert_eq!(
            hash("class A { int b() { return 1; } }"),
            hash("class A { int b() { } }")
        );
        assert_ne!(hash("class A { int b() {} }"), hash("class A { int b(); }"));
        assert_ne!(
            hash("class A { int b() {} }"),
            hash("class A { int c() {} }")
        );
        assert_ne!(
            hash("class A { /** b */ int b() {} }"),
            hash("class A { int b() {} }")
        );
        assert_ne!(hash("const a = 1;"), hash("const a = 2;"));
    }

    #[test]
    fn byte_order_mark() {
        let text = "import 'a.dart';\nclass A {}";
        let with_mark = scan(&format!("\u{feff}{text}"), "/a.dart", &config()).file;
        assert_eq!(with_mark, scan(text, "/a.dart", &config()).file);
    }

    #[test]
    fn broken_files() {
        let is_broken = |text: &str| scan(text, "/a.dart", &config()).file.syntax_error.is_some();
        assert!(is_broken("class A { int }"));
        assert!(!is_broken("class A { int? a; }"));
        for code in [
            "const x;",
            "class A { static const int x; }",
            "final int x;",
            "external void f() {}",
            "extension E on int { int x = 1; }",
            "class A { const factory A() { return A._(); } }",
            "class A { A() : this.b() {} }",
            "void f() async { yield 1; }",
        ] {
            assert!(is_broken(code), "{code}");
        }
        for code in [
            "late final int x; external final int y; const z = 1;",
            "class A { static final int x; final int y; }",
            "external void f();",
            "f() async* { yield 1; } g() async { h() sync* { yield 1; } }",
            "extension E on int { static int x = 1; external int y; }",
            "class A { const factory A() = B; A.b() : this(); factory A.c() { return A(); } }",
        ] {
            assert!(!is_broken(code), "{code}");
        }
        let wrong = [
            "class B { Bx(this.a); int a = 0; }",
            "class B { m(int this.a()) {} }",
            "void g() { void f(this.a) {} }",
            "class B { external int m() => 1; }",
            "class B { external B() {} }",
            "class B { const B() {} }",
            "extension on int { void m(); }",
            "extension type T(final int a) {}",
            "extension type T(int a,) {}",
            "extension type T(int a, int b) {}",
            "extension type T(_) {}",
            "// @dart=3.8\nclass A {}",
        ];
        for text in wrong {
            assert!(is_broken(text), "{text}");
        }
        let right = [
            "class B { B(this.a, void this.f(int x)); int a; Function f; }",
            "class B { external int m(); external B(); const B.a(); }",
            "extension on int { external void m(); static void n() {} }",
            "extension type const T<X>(@a int a) implements int {}",
            "void g(x) { f(this.a); (y) => this.a; }",
            "// @dart=3.0\nclass A {}",
        ];
        for text in right {
            assert!(!is_broken(text), "{text}");
        }
    }

    #[test]
    fn keeps_the_language_version() {
        let file = |text: &str| scan(text, "/a.dart", &config()).file;
        let text = "// @dart=2.17\nimport 'a.dart';";
        assert_eq!(file(text).prelude, 14);
        assert_eq!(file("// a comment\nimport 'a.dart';").prelude, 0);
        assert_ne!(
            file(text).directives_hash,
            file("import 'a.dart';").directives_hash
        );
    }

    #[test]
    fn ranges_are_bytes() {
        let text = "// é 😀\nimport 'a.dart';\n/// ê\nclass A {}\nclass B {}";
        let file = scan(text, "/a.dart", &config()).file;
        let cut = |r: (u32, u32)| &text[r.0 as usize..r.1 as usize];
        assert_eq!(cut(file.directives[0].range), "import 'a.dart';");
        assert_eq!(cut(file.declarations[0].range), "/// ê\nclass A {}");
        assert_eq!(cut(file.declarations[1].range), "class B {}");
    }

    #[test]
    fn saves_and_loads() {
        let folder = std::env::temp_dir().join(format!("drr_index_{}", std::process::id()));
        let source = folder.join("a.dart");
        std::fs::create_dir_all(&folder).unwrap();
        std::fs::write(&source, "import 'b.dart';\nclass A extends B {}").unwrap();
        let source = source.to_str().unwrap();
        let saved = folder.join("index");
        let mut index = Index::default();
        let later = SystemTime::now() + std::time::Duration::from_secs(10);
        let missing = index.look_up_at(source, &config(), later).unwrap();
        index.add(source, missing);
        index.save(&saved, &[1; 16]).unwrap();

        let mut loaded = Index::load(&saved, &[1; 16]);
        assert!(loaded.look_up_at(source, &config(), later).is_none());
        let uses = loaded.file(source).declarations[0].uses.clone();
        assert_eq!(loaded.strings[uses[0] as usize], "B");
        let other = Index::load(&saved, &[2; 16]);
        assert!(other.look_up_at(source, &config(), later).is_some());

        // The clock of files has steps, on Linux of up to 10 ms.
        std::thread::sleep(std::time::Duration::from_millis(30));
        std::fs::write(source, "import 'b.dart';\nclass A extends C {}").unwrap();
        assert!(loaded.look_up_at(source, &config(), later).is_some());

        // The state of a new file is not certain, so it is never reused. On
        // other systems, the state is the content.
        let missing = loaded.look_up(source, &config()).unwrap();
        loaded.add(source, missing);
        assert_eq!(loaded.look_up(source, &config()).is_some(), cfg!(unix));
        std::fs::remove_dir_all(&folder).unwrap();
    }
}
