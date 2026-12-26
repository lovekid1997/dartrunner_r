//! The part of a program that a library can depend on.
//!
//! Linking all code that an app imports takes most of the time of a run. The
//! generators need far less of it: the declarations that a library uses, those
//! that these use, and so on. Uses are compared by name only, over all files.
//! This finds too much, but never too little: a declaration is left out only
//! when nothing in the result has an identifier with its name.

use std::collections::HashMap;
use std::sync::Arc;

use anyhow::{Result, bail};
use dartr_driver::cache_store::{ByteWriter, Hash128, content_hash, content_hash_bytes};
use dartr_driver::file_state::{FileId, FileSystemState};
use dartr_driver::uri::Uri;
use dartr_project::fs as project_fs;
use dartr_project::paths::to_os;
use rayon::prelude::*;

use crate::generator::SHARED_EXTENSION;
use crate::index::{Directive, DirectiveKind, File, Index, Name};

type Declaration = (usize, usize);

/// Which libraries export an element, for one library.
pub struct Exporters<'g> {
    graph: &'g Graph,
    index: &'g Index,
    places: Vec<Option<usize>>,
}

impl<'g> Exporters<'g> {
    pub(crate) fn new(graph: &'g Graph, index: &'g Index, path: &str) -> Exporters<'g> {
        Exporters {
            graph,
            index,
            places: graph.order(path),
        }
    }

    /// The URIs of the libraries that export the element [name] of [declaring]
    /// (paths, or URIs of the SDK), in the order of `Resolver.libraries`.
    /// Libraries of the SDK are not in the result.
    pub fn of(&self, declaring: &[&str], name: &str) -> Vec<&'g str> {
        let nodes = &self.graph.nodes;
        let Some(name) = self.index.known(name) else {
            return Vec::new();
        };
        let node = |&d: &&str| match self.graph.by_path.get(d) {
            Some(&n) => Some(n),
            None => nodes.iter().position(|n| n.file.is_none() && n.uri == *d),
        };
        let declaring = declaring.iter().filter_map(node).collect();
        let mut out: Vec<(usize, &str)> = (self.graph.exporting(declaring, name).into_iter())
            .filter(|&n| nodes[n].file.is_some())
            .filter_map(|n| Some((self.places[n]?, nodes[n].uri.as_str())))
            .collect();
        out.sort_unstable();
        out.into_iter().map(|(_, uri)| uri).collect()
    }
}

/// Adds spaces in place of [text]: what follows keeps its offset, which the
/// parser counts in UTF-16.
fn blank(text: &str, out: &mut String) {
    let length = if text.is_ascii() {
        text.len()
    } else {
        text.encode_utf16().count()
    };
    out.extend(std::iter::repeat_n(' ', length));
}

fn changed<T>(path: &str) -> Result<T> {
    bail!("{path} changed during the run")
}

struct Node {
    path: String,
    uri: String,
    /// `None` for a library of the SDK. These are always complete.
    file: Option<Arc<File>>,
    /// The targets of the URIs of each directive.
    targets: Vec<Vec<usize>>,
    /// The libraries that this file is a part of.
    part_of: Vec<usize>,
    /// The libraries that export this one.
    exported_by: Vec<usize>,
    /// Of the directives and of the language version.
    hash: Hash128,
}

pub struct Graph {
    nodes: Vec<Node>,
    by_path: HashMap<String, usize>,
    /// The declarations with a name.
    by_name: Vec<Vec<Declaration>>,
    looked_up: Vec<Name>,
    implied: (Name, Vec<Name>),
    mocks: Vec<Name>,
    /// The `.g.dart` files.
    shared: Vec<usize>,
    exports: Hash128,
}

/// What else makes an output impossible.
pub struct Rules {
    /// Whether a wrong directive in a doc comment is a syntax error.
    pub doc_errors: bool,
}

/// The declarations that a set of libraries can depend on.
struct Closure {
    /// The files of the libraries.
    own: Vec<usize>,
    declarations: Vec<Declaration>,
    /// For each name, whether something in the result uses it.
    seen: Vec<bool>,
    /// For each file, whether all of its constants are in the result.
    with_constants: Vec<bool>,
}

/// What a library reaches, to know if a new file can change its output.
pub struct Reach {
    /// The names that it uses, as bits.
    names: Vec<u64>,
    /// The `.g.dart` files with all of their constants.
    files: Vec<String>,
}

impl Reach {
    pub fn has_name(&self, name: Name) -> bool {
        let word = self.names.get(name as usize / 64);
        word.is_some_and(|w| w >> (name % 64) & 1 == 1)
    }

    pub fn has_file(&self, path: &str) -> bool {
        self.files.iter().any(|f| f == path)
    }
}

impl Graph {
    /// Finds all files that the libraries at [roots] import. [fs] only
    /// resolves URIs; it reads no file.
    pub fn new(
        roots: &[String],
        fs: &mut FileSystemState,
        index: &mut Index,
        is_hidden: &dyn Fn(&str) -> bool,
    ) -> Graph {
        let looked_up = index.looked_up();
        let implied = index.implied();
        let mocks = index.mocks();
        let mut graph = Graph {
            nodes: Vec::new(),
            by_path: HashMap::new(),
            by_name: Vec::new(),
            looked_up,
            implied,
            mocks,
            shared: Vec::new(),
            exports: [0; 16],
        };
        let mut ids: Vec<FileId> = Vec::new();
        for root in roots {
            let id = fs.get_file_for_path(root);
            graph.node(id, fs, &mut ids, is_hidden);
        }
        let mut done = 0;
        while done < ids.len() {
            let new = done..ids.len();
            done = ids.len();
            let missing: Vec<_> = (new.clone().into_par_iter())
                .filter(|&n| !fs.file(ids[n]).uri_properties.is_dart)
                .filter_map(|n| {
                    let state = fs.file(ids[n]);
                    Some((n, index.look_up(&state.path, &state.config)?))
                })
                .collect();
            for (n, missing) in missing {
                index.add(&graph.nodes[n].path, missing);
            }
            for n in new {
                if !fs.file(ids[n]).uri_properties.is_dart {
                    graph.add_file(n, fs, &mut ids, index, is_hidden);
                }
            }
        }
        graph.finish(index);
        graph
    }

    fn node(
        &mut self,
        id: FileId,
        fs: &FileSystemState,
        ids: &mut Vec<FileId>,
        is_hidden: &dyn Fn(&str) -> bool,
    ) -> usize {
        let path = fs.file(id).path.to_string();
        let uri = fs.file(id).uri.to_string();
        if let Some(&n) = self.by_path.get(&path) {
            return n;
        }
        // To the code that imports it, an empty file is like a missing one.
        if !fs.file(id).uri_properties.is_dart
            && is_hidden(&path)
            && !project_fs::has_overlay(&path)
            && to_os(&path).exists()
        {
            project_fs::set_overlay(&path, Some(String::new()));
        }
        ids.push(id);
        self.by_path.insert(path.clone(), self.nodes.len());
        self.nodes.push(Node {
            path,
            uri,
            file: None,
            targets: Vec::new(),
            part_of: Vec::new(),
            exported_by: Vec::new(),
            hash: [0; 16],
        });
        self.nodes.len() - 1
    }

    fn add_file(
        &mut self,
        n: usize,
        fs: &mut FileSystemState,
        ids: &mut Vec<FileId>,
        index: &mut Index,
        is_hidden: &dyn Fn(&str) -> bool,
    ) {
        let file = index.file(&self.nodes[n].path);
        let base = fs.file(ids[n]).uri.clone();
        let mut hash = ByteWriter::new();
        hash.write_str(&format!("{:?}", fs.file(ids[n]).config));
        for directive in &file.directives {
            let mut targets = Vec::new();
            hash.write_u32(directive.uris.len() as u32);
            for &uri in &directive.uris {
                let uri = Uri::try_parse(&index.strings[uri as usize]);
                let id = uri.and_then(|u| fs.get_file_for_uri(&Uri::resolve_relative(&base, &u)));
                let Some(id) = id else {
                    continue;
                };
                let target = self.node(id, fs, ids, is_hidden);
                hash.write_str(&self.nodes[target].path);
                targets.push(target);
                match directive.kind {
                    DirectiveKind::Export => self.nodes[target].exported_by.push(n),
                    DirectiveKind::Part => self.nodes[target].part_of.push(n),
                    DirectiveKind::Import | DirectiveKind::Other => {}
                }
            }
            self.nodes[n].targets.push(targets);
        }
        hash.write_hash128(&file.directives_hash);
        self.nodes[n].hash = content_hash_bytes(hash.as_slice());
        self.nodes[n].file = Some(file);
    }

    fn finish(&mut self, index: &Index) {
        self.by_name = vec![Vec::new(); index.strings.len()];
        let is_shared = |n: &usize| self.nodes[*n].path.ends_with(SHARED_EXTENSION);
        self.shared = (0..self.nodes.len()).filter(is_shared).collect();
        let mut exporting = Vec::new();
        for (n, node) in self.nodes.iter().enumerate() {
            let Some(file) = &node.file else {
                continue;
            };
            for (d, declaration) in file.declarations.iter().enumerate() {
                for &name in &declaration.names {
                    self.by_name[name as usize].push((n, d));
                }
            }
            let mut kinds = file.directives.iter().map(|d| d.kind);
            if kinds.any(|k| k == DirectiveKind::Export) {
                exporting.push((&node.path, node.hash));
            }
        }
        exporting.sort_unstable();
        let mut all = ByteWriter::new();
        for (path, hash) in exporting {
            all.write_str(path);
            all.write_hash128(&hash);
        }
        self.exports = content_hash_bytes(all.as_slice());
    }

    /// The library at [n] and its parts.
    fn library(&self, n: usize) -> Vec<usize> {
        let mut out = vec![n];
        let mut next = 0;
        while next < out.len() {
            let node = &self.nodes[out[next]];
            next += 1;
            let directives = node.file.iter().flat_map(|f| &f.directives);
            for (directive, targets) in directives.zip(&node.targets) {
                if directive.kind == DirectiveKind::Part {
                    for target in targets {
                        if !out.contains(target) {
                            out.push(*target);
                        }
                    }
                }
            }
        }
        out
    }

    /// The files that the file [n] is a part of, directly or not.
    fn ancestors(&self, n: usize) -> Vec<usize> {
        let mut out = self.nodes[n].part_of.clone();
        let mut next = 0;
        while next < out.len() {
            for by in &self.nodes[out[next]].part_of {
                if !out.contains(by) {
                    out.push(*by);
                }
            }
            next += 1;
        }
        out
    }

    /// All files of the library that has the file [n].
    fn whole_library(&self, n: usize) -> Vec<usize> {
        let libraries = self.ancestors(n);
        if libraries.is_empty() {
            return self.library(n);
        }
        libraries
            .into_iter()
            .flat_map(|l| self.library(l))
            .collect()
    }

    fn closure(&self, libraries: &[&str]) -> Closure {
        let mut own = Vec::new();
        let mut is_own = vec![false; self.nodes.len()];
        for path in libraries {
            for n in self.library(self.by_path[*path]) {
                if !std::mem::replace(&mut is_own[n], true) {
                    own.push(n);
                }
            }
        }
        let mut names = self.looked_up.clone();
        for &n in &own {
            let file = self.nodes[n].file.as_ref();
            let declarations = file.iter().flat_map(|f| &f.declarations);
            names.extend(declarations.flat_map(|d| &d.uses));
            let directives = file.iter().flat_map(|f| &f.directives);
            names.extend(directives.flat_map(|d| &d.uses));
        }
        let mut seen = vec![false; self.by_name.len()];
        let mut kept: Vec<Vec<bool>> = vec![Vec::new(); self.nodes.len()];
        let mut with_constants = vec![false; self.nodes.len()];
        let mut declarations = Vec::new();
        let mut keep = |n: usize, d: usize, names: &mut Vec<Name>| {
            if is_own[n] {
                return;
            }
            let all = &self.nodes[n].file.as_ref().expect("a file").declarations;
            if kept[n].is_empty() {
                kept[n] = vec![false; all.len()];
            }
            if !std::mem::replace(&mut kept[n][d], true) {
                declarations.push((n, d));
                names.extend(&all[d].uses);
            }
        };
        let mut sealed = Vec::new();
        loop {
            while let Some(name) = names.pop() {
                if std::mem::replace(&mut seen[name as usize], true) {
                    continue;
                }
                if name == self.implied.0 {
                    names.extend(&self.implied.1);
                }
                for &(n, d) in &self.by_name[name as usize] {
                    keep(n, d, &mut names);
                    let file = self.nodes[n].file.as_ref().expect("a file");
                    if file.syntax_error.is_some() {
                        (0..file.declarations.len()).for_each(|d| keep(n, d, &mut names));
                    }
                    if file.declarations[d].is_sealed {
                        sealed.push((n, d));
                    }
                    if !file.declarations[d].has_const_constructor {
                        continue;
                    }
                    for n in self.whole_library(n) {
                        if !std::mem::replace(&mut with_constants[n], true) {
                            let file = self.nodes[n].file.iter();
                            for (d, other) in file.flat_map(|f| &f.declarations).enumerate() {
                                if other.has_constants {
                                    keep(n, d, &mut names);
                                }
                            }
                        }
                    }
                }
            }
            if !self.mocks.iter().any(|&m| seen[m as usize]) || sealed.is_empty() {
                break;
            }
            for (n, d) in std::mem::take(&mut sealed) {
                for (n, d) in self.subtypes(n, d) {
                    keep(n, d, &mut names);
                }
            }
        }
        declarations.sort_unstable();
        Closure {
            own,
            declarations,
            seen,
            with_constants,
        }
    }

    /// Changes when anything changes that the code of the library at [path]
    /// can depend on. Also gives what it reaches.
    pub fn key(&self, path: &str) -> (Hash128, Reach) {
        let closure = self.closure(&[path]);
        let mut out = ByteWriter::new();
        out.write_hash128(&self.exports);
        for &n in &closure.own {
            let node = &self.nodes[n];
            out.write_str(&node.path);
            out.write_hash128(&node.hash);
            out.write_hash128(&node.file.as_ref().map_or([0; 16], |f| f.hash));
        }
        // By path: the order of the nodes depends on unrelated files.
        let mut files: Vec<(&str, usize, &[Declaration])> = closure
            .declarations
            .chunk_by(|a, b| a.0 == b.0)
            .map(|all| (self.nodes[all[0].0].path.as_str(), all[0].0, all))
            .collect();
        files.sort_unstable();
        for (path, n, declarations) in files {
            let node = &self.nodes[n];
            out.write_str(path);
            out.write_hash128(&node.hash);
            for library in self.ancestors(n) {
                out.write_str(&self.nodes[library].path);
                out.write_hash128(&self.nodes[library].hash);
            }
            let file = node.file.as_ref().expect("a file");
            if file.syntax_error.is_some() {
                out.write_hash128(&file.hash);
            }
            for &(_, d) in declarations {
                out.write_hash128(&file.declarations[d].hash);
            }
        }
        let word = |bits: &[bool]| {
            let bits = bits.iter().enumerate();
            bits.fold(0, |word, (i, &bit)| word | u64::from(bit) << i)
        };
        let names = closure.seen.chunks(64).map(word).collect();
        let with_constants = &closure.with_constants;
        let constants = (self.shared.iter().copied()).filter(|&n| with_constants[n]);
        let files = constants.map(|n| self.nodes[n].path.clone()).collect();
        (content_hash_bytes(out.as_slice()), Reach { names, files })
    }

    pub fn file_count(&self) -> usize {
        self.nodes.iter().filter(|n| n.file.is_some()).count()
    }

    /// The declarations that can be subtypes of the class [d] in the file [n],
    /// as all of a sealed class are in its library: those that use its name,
    /// or that of another one.
    fn subtypes(&self, n: usize, d: usize) -> Vec<(usize, usize)> {
        let own = |n: usize| self.nodes[n].file.iter().flat_map(|f| &f.declarations);
        let library = self.whole_library(n);
        let mut rest: Vec<(usize, usize)> = (library.iter())
            .flat_map(|&n| own(n).enumerate().map(move |(d, _)| (n, d)))
            .collect();
        let declaration = |(n, d): (usize, usize)| own(n).nth(d).expect("a declaration");
        let mut found = Vec::new();
        let mut names = declaration((n, d)).names.clone();
        while !names.is_empty() {
            let (new, others): (Vec<_>, Vec<_>) = rest
                .into_iter()
                .partition(|&at| declaration(at).uses.iter().any(|u| names.contains(u)));
            rest = others;
            names = new
                .iter()
                .flat_map(|&at| &declaration(at).names)
                .copied()
                .collect();
            found.extend(new);
        }
        found
    }

    /// Why there can be no output for the library at [path]: a syntax error in
    /// it or in its parts, or a file that cannot be read among all that it
    /// needs.
    pub fn problem(&self, path: &str, rules: &Rules) -> Option<String> {
        for n in self.library(self.by_path[path]) {
            let Some(file) = &self.nodes[n].file else {
                continue;
            };
            let doc_error = file.doc_error.as_ref().filter(|_| rules.doc_errors);
            if let Some(error) = file.syntax_error.as_ref().or(doc_error) {
                let name = &self.nodes[n].path;
                return Some(format!("syntax error in {name}, {error}"));
            }
            if let Some(reason) = &file.unsupported {
                return Some(format!("{}, {reason}", self.nodes[n].path));
            }
        }
        let is_unreadable = |n: usize| self.nodes[n].file.as_ref().is_some_and(|f| f.is_unreadable);
        if let Some(file) = self.find_import(path, &is_unreadable) {
            return Some(format!("{file} is not UTF-8"));
        }
        None
    }

    /// The first file that is [wanted] among those that the library at [path]
    /// imports, directly or not.
    fn find_import(&self, path: &str, wanted: &dyn Fn(usize) -> bool) -> Option<&str> {
        if !(0..self.nodes.len()).any(wanted) {
            return None;
        }
        let mut found = vec![false; self.nodes.len()];
        let mut pending = vec![self.by_path[path]];
        while let Some(n) = pending.pop() {
            if wanted(n) {
                return Some(&self.nodes[n].path);
            }
            if !std::mem::replace(&mut found[n], true) {
                pending.extend(self.nodes[n].targets.iter().flatten());
            }
        }
        None
    }

    /// The place of each library in `Resolver.libraries` of build_resolvers for
    /// the library at [path]: breadth-first, for each one its imports and then
    /// its exports.
    fn order(&self, path: &str) -> Vec<Option<usize>> {
        let mut places = vec![None; self.nodes.len()];
        let mut found = vec![self.by_path[path]];
        places[found[0]] = Some(0);
        let mut next = 0;
        while next < found.len() {
            let node = &self.nodes[found[next]];
            next += 1;
            let directives = node.file.iter().flat_map(|f| &f.directives);
            for kind in [DirectiveKind::Import, DirectiveKind::Export] {
                let directives = directives.clone().zip(&node.targets);
                // Without `-D`, the first URI counts.
                let targets = directives.filter_map(|(d, targets)| {
                    (d.kind == kind).then(|| targets.first().copied()).flatten()
                });
                for target in targets {
                    if places[target].is_none() {
                        places[target] = Some(found.len());
                        found.push(target);
                    }
                }
            }
        }
        places
    }

    /// The libraries whose export namespace has [name] from one of [declaring].
    fn exporting(&self, declaring: Vec<usize>, name: Name) -> Vec<usize> {
        let mut out = declaring;
        let mut next = 0;
        while next < out.len() {
            let n = out[next];
            next += 1;
            for &by in &self.nodes[n].exported_by {
                if out.contains(&by) {
                    continue;
                }
                let file = self.nodes[by].file.as_ref().expect("a file");
                let shows = |(directive, targets): (&Directive, &Vec<usize>)| {
                    directive.kind == DirectiveKind::Export
                        && targets.first() == Some(&n)
                        && (directive.combinators.iter())
                            .all(|(s, names)| *s == names.contains(&name))
                };
                // Its own declaration hides an exported one.
                let declares = |&n: &usize| {
                    let file = self.nodes[n].file.iter();
                    { file }.any(|f| {
                        f.declarations
                            .iter()
                            .any(|d| d.names.first() == Some(&name))
                    })
                };
                if file
                    .directives
                    .iter()
                    .zip(&self.nodes[by].targets)
                    .any(shows)
                    && !self.library(by).iter().any(declares)
                {
                    out.push(by);
                }
            }
        }
        out
    }

    /// Whether the files of the library still are as they were indexed.
    pub fn is_current(&self, path: &str) -> bool {
        self.library(self.by_path[path]).into_iter().all(|n| {
            let hash = self.nodes[n].file.as_ref().map(|f| f.hash);
            let text = project_fs::read_string_strict(&self.nodes[n].path).unwrap_or_default();
            hash.is_none_or(|h| h == content_hash(&text))
        })
    }

    /// The paths and new contents of all files that [libraries] import, with
    /// only what they can depend on.
    pub fn slices(&self, libraries: &[&str]) -> Result<Vec<(&str, String)>> {
        let closure = self.closure(libraries);
        let mut is_own = vec![false; self.nodes.len()];
        for &n in &closure.own {
            is_own[n] = true;
        }
        let mut kept: Vec<&[Declaration]> = vec![&[]; self.nodes.len()];
        for all in closure.declarations.chunk_by(|a, b| a.0 == b.0) {
            kept[all[0].0] = all;
        }
        // The libraries with a declaration of the closure, and those that
        // export one of these. Exports of the SDK stay as they are.
        let mut declares = is_own.clone();
        for n in 0..self.nodes.len() {
            if !kept[n].is_empty() || is_own[n] {
                declares[n] = true;
                for library in self.ancestors(n) {
                    declares[library] = true;
                }
            }
        }
        let mut provides = declares.clone();
        let mut todo: Vec<usize> = (0..self.nodes.len())
            .filter(|&n| provides[n] || self.nodes[n].file.is_none())
            .collect();
        while let Some(n) = todo.pop() {
            for &by in self.nodes[n]
                .exported_by
                .iter()
                .chain(&self.nodes[n].part_of)
            {
                if !std::mem::replace(&mut provides[by], true) {
                    todo.push(by);
                }
            }
        }
        let is_needed = |n: usize| provides[n] || self.nodes[n].file.is_none();

        // Only files that the result can reach.
        let mut reached = is_own.clone();
        let mut todo = closure.own.clone();
        while let Some(n) = todo.pop() {
            for (d, targets) in self.nodes[n].targets.iter().enumerate() {
                if !is_own[n] && !self.keeps(n, d, declares[n], &is_needed) {
                    continue;
                }
                for &target in targets {
                    if !std::mem::replace(&mut reached[target], true) {
                        todo.push(target);
                    }
                }
            }
        }
        (0..self.nodes.len())
            .into_par_iter()
            .filter(|&n| reached[n] && !is_own[n])
            .filter_map(|n| {
                let node = &self.nodes[n];
                let file = node.file.as_ref()?;
                let text = project_fs::read_string_strict(&node.path)?;
                if content_hash(&text) != file.hash {
                    return Some(changed(&node.path));
                }
                let text = text.strip_prefix('\u{feff}').unwrap_or(&text);
                if file.syntax_error.is_some() {
                    return Some(Ok((node.path.as_str(), text.to_owned())));
                }
                let mut out = String::new();
                let mut at = 0;
                let mut add = |range: (u32, u32)| {
                    let (start, end) = (range.0 as usize, range.1 as usize);
                    blank(&text[at..start], &mut out);
                    out.push_str(&text[start..end]);
                    at = end;
                };
                add((0, file.prelude));
                for (d, directive) in file.directives.iter().enumerate() {
                    if self.keeps(n, d, declares[n], &is_needed) {
                        add(directive.range);
                    }
                }
                for &(_, d) in kept[n] {
                    add(file.declarations[d].range);
                }
                Some(Ok((node.path.as_str(), out)))
            })
            .collect()
    }

    /// Whether a file that is not complete keeps its directive [d].
    /// [declares]: it still has declarations, which may use the imports.
    fn keeps(&self, n: usize, d: usize, declares: bool, is_needed: &dyn Fn(usize) -> bool) -> bool {
        let Some(file) = &self.nodes[n].file else {
            return true;
        };
        if file.syntax_error.is_some() {
            return true;
        }
        let directive = &file.directives[d];
        let targets = &self.nodes[n].targets[d];
        match directive.kind {
            DirectiveKind::Import => {
                declares && (directive.has_prefix || targets.iter().any(|&t| is_needed(t)))
            }
            DirectiveKind::Export => targets.iter().any(|&t| is_needed(t)),
            DirectiveKind::Part => declares || targets.iter().any(|&t| is_needed(t)),
            DirectiveKind::Other => true,
        }
    }
}
