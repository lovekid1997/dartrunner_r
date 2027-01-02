//! Runs generators for a package, in the order of `build_runner`.

use std::cell::Cell;
use std::collections::{BTreeMap, BTreeSet, HashMap, HashSet};
use std::panic::AssertUnwindSafe;
use std::path::{Path, PathBuf};
use std::sync::{LazyLock, Mutex};
use std::time::{Duration, Instant};

use anyhow::{Context, Result, anyhow, bail, ensure};
use dartr_ast::{Ast, Block, GenericTypeAlias, NamedType, NodeId};
use dartr_driver::cache_store::Hash128;
use dartr_element::Ctx;
use dartr_link::dump;
use dartr_typesystem::TypeExt;
use rayon::prelude::*;
use regex::Regex;

use crate::cache::{Cache, Saved};
use crate::constants::Constants;
use crate::element::{
    annotation_class, check_annotations, has_unresolved_annotation, part_of, top_level_elements,
};
use crate::generator::{Collection, Generator, Input, Kind, SHARED_EXTENSION};
use crate::graph::{Reach, Rules};
use crate::index::{declared_names, folder_state, has_part_directive, is_part_file};
use crate::output::{Combining, combine};
use crate::package::{BuilderConfig, Package, from_os, to_os};
use crate::session::{Library, Program, hide_part, show_part};

pub const FREEZED_EXTENSION: &str = ".freezed.dart";
/// The extension of the files of auto_route_generator.
pub const ROUTER_EXTENSION: &str = ".gr.dart";

thread_local! {
    static IS_GENERATING: Cell<bool> = const { Cell::new(false) };
}

/// Prints no message for a panic in a generator: it becomes the error of one
/// output.
pub fn hide_reported_panics() {
    let print = std::panic::take_hook();
    std::panic::set_hook(Box::new(move |info| {
        if !IS_GENERATING.get() {
            print(info);
        }
    }));
}

/// The path of an output (relative to the package) and its content, or
/// `None` when no generator applies.
pub type Output = (String, Result<Option<String>>);

pub struct Options<'o> {
    pub sdk: &'o Path,
    /// The folder of the present outputs.
    pub target: &'o Path,
    /// Whether to write an output.
    pub is_selected: &'o (dyn Fn(&str) -> bool + Sync),
    /// Where to keep what makes the next run faster.
    pub cache: Option<PathBuf>,
    /// Link all code that the package imports, and not only what the outputs
    /// can depend on. The outputs must be the same.
    pub complete: bool,
    /// Called for what happens in the run, also from other threads.
    pub progress: &'o (dyn Fn(&Progress<'_>) + Sync),
}

/// What happens in a run. All steps can come twice: retrofit_generator and
/// json_serializable can need the code that freezed generates.
pub enum Progress<'p> {
    Reading,
    /// All files that the libraries need.
    Read {
        files: usize,
    },
    /// The libraries without a saved result.
    Analyzing {
        libraries: usize,
    },
    Generating {
        libraries: usize,
    },
    /// The code for one library is ready.
    Library {
        file: &'p str,
        time: Duration,
    },
    Generated {
        libraries: usize,
    },
    Warning(&'p str),
}

/// A library, and the indexes of the generators that may write a part of it.
struct Job {
    file: String,
    generators: Vec<usize>,
}

/// The generated files that a generator sees. `build_runner` shows the outputs
/// of earlier builders only.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
struct View {
    freezed: bool,
    /// The `.g.dart` files.
    shared: bool,
    /// The `.gr.dart` files.
    routers: bool,
}

/// A generator, the output and the content.
type Generated = (usize, String, Part);
/// What the libraries of the files depend on.
type Reaches = Vec<(String, Reach)>;

/// Results from before the `.g.dart` files are there, for generators that see
/// them.
#[derive(Default)]
struct Early {
    results: HashMap<(usize, String), Part>,
    /// By library.
    reaches: HashMap<String, Reach>,
}

/// What [Run::jobs] finds.
#[derive(Default)]
struct Found {
    jobs: Vec<Job>,
    /// The present generated parts, by extension: the path (relative to the
    /// package) and the content.
    on_disk: Vec<(&'static str, String, String)>,
    /// Present outputs of libraries that have no annotation.
    old: Vec<String>,
}

struct Run<'r> {
    package: &'r Package,
    generators: &'r [Box<dyn Generator>],
    options: &'r Options<'r>,
    /// For each generator.
    views: Vec<View>,
    combining: Combining,
    /// The builder that writes the `.g.dart` files from the shared parts.
    combining_builder: BuilderConfig,
    /// Builders that are not ported and also write to `.g.dart` files.
    foreign: Vec<String>,
    /// Outputs that lack a `part` directive.
    without_part: Mutex<BTreeSet<String>>,
}

/// Generates all outputs of [package].
pub fn run(
    package: &Package,
    generators: &[Box<dyn Generator>],
    options: &Options<'_>,
) -> Result<Vec<Output>> {
    let has_shared = generators
        .iter()
        .any(|g| matches!(g.kind(), Kind::Shared(_)));
    package.check_dependencies()?;
    let combining_builder = package.builder_config("source_gen", "combining_builder")?;
    let run = Run {
        package,
        generators,
        options,
        views: views(package, generators)?,
        combining: if has_shared {
            let is_new = !package.is_older("source_gen", [4, 2, 0]);
            Combining::from_yaml(&combining_builder.options, is_new)?
        } else {
            Combining::default()
        },
        combining_builder,
        foreign: if has_shared {
            package.foreign_shared_builders()?
        } else {
            Vec::new()
        },
        without_part: Mutex::default(),
    };
    let environment = run.environment()?;
    let mut cache = Cache::open(options.cache.clone(), &environment);
    let outputs = run.generate(&mut cache);
    for output in run.without_part.lock().unwrap().iter() {
        let part = file_name(output);
        (options.progress)(&Progress::Warning(&format!(
            "{output} is not generated: its library needs `part '{part}';`"
        )));
    }
    if run.environment()? == environment {
        cache.save();
    }
    outputs
}

/// What each of [generators] sees in the order of `build_runner`.
fn views(package: &Package, generators: &[Box<dyn Generator>]) -> Result<Vec<View>> {
    if generators.is_empty() {
        return Ok(Vec::new());
    }
    let order = package.builder_order()?;
    let position = |key: &str| order.iter().position(|k| k == key);
    let freezed = position("freezed:freezed");
    let combining = position("source_gen:combining_builder");
    // When they are not written here, those on disk are always there.
    let has_routers = generators.iter().any(|g| is_router(g.as_ref()));
    let router = has_routers.then(|| position("auto_route_generator:auto_router_generator"));
    let view = |g: &dyn Generator| {
        let key = &g.builder().key;
        let own = position(key).with_context(|| format!("no builder {key}: run `dart pub get`"))?;
        let is_before = |other: Option<usize>| other.is_some_and(|p| p < own);
        Ok(View {
            freezed: is_before(freezed),
            shared: is_before(combining),
            routers: is_before(router.flatten()) && !is_router(g),
        })
    };
    generators.iter().map(|g| view(g.as_ref())).collect()
}

fn is_router(generator: &dyn Generator) -> bool {
    generator.kind() == Kind::Library(ROUTER_EXTENSION)
}

impl Run<'_> {
    /// What all outputs depend on, besides Dart code.
    fn environment(&self) -> Result<Vec<Vec<u8>>> {
        let mut out = vec![
            self.options.sdk.to_string_lossy().into_owned().into_bytes(),
            std::fs::read(self.options.sdk.join("version")).unwrap_or_default(),
            self.foreign.join("\n").into_bytes(),
        ];
        let names = self.generators.iter().map(|g| g.kind());
        out.push(format!("{:?}", names.collect::<Vec<_>>()).into_bytes());
        // As the package was read, and as it is now.
        out.extend(self.package.texts.iter().map(|t| t.clone().into_bytes()));
        let others = self.package.other_texts();
        out.extend(others.into_iter().map(String::into_bytes));
        let Package {
            root, resolved_in, ..
        } = self.package;
        for (folder, file) in [
            (root, "pubspec.yaml"),
            (root, "build.yaml"),
            (resolved_in, "pubspec.lock"),
            (resolved_in, ".dart_tool/package_config.json"),
        ] {
            out.push(std::fs::read(folder.join(file)).unwrap_or_default());
        }
        // Flutter's `dart:ui` is not a part of the Dart SDK.
        if let Some(folder) = self.package.dependency("sky_engine") {
            let state = folder_state(&folder.join("lib"), std::time::SystemTime::now());
            out.push(state.unwrap_or_default());
        }
        Ok(out)
    }

    fn generate(&self, cache: &mut Cache) -> Result<Vec<Output>> {
        let found = self.jobs()?;
        let is_selected =
            |job: &Job, g: usize| (self.options.is_selected)(&self.generators[g].output(&job.file));
        let is_shared = |g: usize| matches!(self.generators[g].kind(), Kind::Shared(_));
        let is_freezed = |g: usize| self.generators[g].kind() == Kind::File(FREEZED_EXTENSION);
        // A generator that collects needs all libraries for one output.
        let mut collects: Vec<bool> = (0..self.generators.len())
            .map(|g| {
                let generator = &self.generators[g];
                let of_g = found.jobs.iter().filter(|j| j.generators.contains(&g));
                let mut outputs = of_g.flat_map(|j| generator.outputs(&j.file));
                generator.collects() && outputs.any(|o| (self.options.is_selected)(&o))
            })
            .collect();
        // Later generators need all outputs that they see, selected or not.
        let mut needs = View::default();
        for job in &found.jobs {
            for &g in job
                .generators
                .iter()
                .filter(|&&g| collects[g] || is_selected(job, g))
            {
                needs.freezed |= self.views[g].freezed;
                needs.shared |= self.views[g].shared;
                needs.routers |= self.views[g].routers;
            }
        }
        for g in (0..self.generators.len()).filter(|&g| is_router(self.generators[g].as_ref())) {
            if needs.routers {
                collects[g] = true;
                needs.freezed |= self.views[g].freezed;
                needs.shared |= self.views[g].shared;
            }
        }
        for g in (0..self.generators.len()).filter(|&g| needs.shared && is_shared(g)) {
            needs.freezed |= self.views[g].freezed;
        }
        let must_run = |job: &Job, g: usize| {
            is_selected(job, g)
                || collects[g]
                || needs.freezed && is_freezed(g)
                || needs.shared && is_shared(g)
        };
        let steps = (0..8).map(|step| View {
            shared: step & 4 != 0,
            freezed: step & 2 != 0,
            routers: step & 1 != 0,
        });
        let of_step = |view: View| -> Vec<Job> {
            // `.g.dart` files rarely change an output. So first run without
            // them, together with others, and again only if they do.
            let has_company = !view.shared
                && (found.jobs.iter().flat_map(|j| &j.generators)).any(|&g| self.views[g] == view);
            let runs = |job: &Job, g: usize| {
                let own = self.views[g];
                // To collect, all libraries must be in one program.
                let is_early = has_company
                    && own.shared
                    && own.freezed == view.freezed
                    && own.routers == view.routers
                    && !self.generators[g].collects();
                (own == view || is_early) && must_run(job, g)
            };
            let of_job = |job: &Job| {
                let generators = job.generators.iter().copied();
                let generators: Vec<usize> = generators.filter(|&g| runs(job, g)).collect();
                let file = job.file.clone();
                (!generators.is_empty()).then_some(Job { file, generators })
            };
            found.jobs.iter().filter_map(of_job).collect()
        };

        let mut files: Vec<Output> = Vec::new();
        let mut parts: BTreeMap<String, Vec<(&str, Part)>> = BTreeMap::new();
        let mut shared: Vec<Output> = Vec::new();
        let mut shown = View::default();
        let mut early = Early::default();
        let mut program = None;
        for view in steps {
            let mut jobs = of_step(view);
            if jobs.is_empty() {
                continue;
            }
            if view.freezed && !shown.freezed {
                shown.freezed = true;
                self.show(FREEZED_EXTENSION, &found, &files);
            }
            if view.shared && !shown.shared {
                shown.shared = true;
                let taken = std::mem::take(&mut parts);
                let seen: Vec<Output> = (taken.iter())
                    .map(|(output, parts)| (output.clone(), Ok(self.seen(output, parts, &found))))
                    .collect();
                shared = self.combine_all(taken);
                self.show(SHARED_EXTENSION, &found, &seen);
            }
            if view.routers && !shown.routers {
                shown.routers = true;
                self.show(ROUTER_EXTENSION, &found, &files);
            }
            let mut results = Vec::new();
            if view.shared {
                self.reuse(&mut jobs, &mut early, &shared, &found, cache, &mut results);
            }
            if !jobs.is_empty() {
                let (new, reaches) = self.phase(&jobs, view, cache, &mut program)?;
                results.extend(new);
                early.reaches.extend(reaches);
            }
            for (g, generator) in self.generators.iter().enumerate() {
                if !collects[g] || self.views[g] != view {
                    continue;
                }
                let is_own = |r: &mut Generated| r.0 == g;
                let own: HashMap<String, Part> =
                    results.extract_if(.., is_own).map(|r| (r.1, r.2)).collect();
                files.extend(self.collect(generator.as_ref(), own, &found, &program, cache));
            }
            for (g, output, part) in results {
                if self.views[g] != view {
                    early.results.insert((g, output), part);
                    continue;
                }
                match self.generators[g].kind() {
                    Kind::File(_) | Kind::Library(_) => {
                        files.push((output, part.map(|p| p.map(|p| p.0))));
                    }
                    Kind::Shared(id) => parts.entry(output).or_default().push((id, part)),
                }
            }
        }
        if !shown.shared {
            shared = self.combine_all(parts);
        }
        files.extend(found.old.into_iter().map(|output| (output, Ok(None))));
        let shared: Vec<Output> = (shared.into_iter())
            .map(|(output, result)| {
                let result = result.and_then(|content| {
                    if let Some(content) = &content {
                        self.refuse_lost_part(&output, content, &files)?;
                    }
                    Ok(content)
                });
                (output, result)
            })
            .collect();
        files.extend(shared);
        files.retain(|(output, _)| (self.options.is_selected)(output));
        // Saved results came first.
        let is_shared = |output: &str| output.ends_with(SHARED_EXTENSION);
        files.sort_by(|a, b| (is_shared(&a.0), &a.0).cmp(&(is_shared(&b.0), &b.0)));
        Ok(files)
    }

    /// The outputs of a generator that needs the texts of all libraries: [own],
    /// by output.
    fn collect(
        &self,
        generator: &dyn Generator,
        mut own: HashMap<String, Part>,
        found: &Found,
        program: &Option<Program>,
        cache: &Cache,
    ) -> Vec<Output> {
        let Some(program) = program else {
            return Vec::new();
        };
        let text = |job: &Job| {
            let part = own.remove(&generator.output(&job.file))?;
            Some((job.file.clone(), part.map(|p| p.map(|p| p.0))))
        };
        let texts: Vec<_> = found.jobs.iter().filter_map(text).collect();
        let files: Vec<String> = texts.iter().map(|t| t.0.clone()).collect();
        let exporters = |file: &str| program.exporters(&self.absolute(file), &cache.index);
        let existing =
            |output: &str| std::fs::read_to_string(self.options.target.join(output)).ok();
        let collected = generator.collect(&Collection {
            texts,
            existing: &existing,
            exporters: &exporters,
        });
        for warning in &collected.warnings {
            (self.options.progress)(&Progress::Warning(warning));
        }
        let mut outputs = collected.outputs;
        for output in files.iter().flat_map(|f| generator.outputs(f)) {
            if !outputs.iter().any(|o| o.0 == output) && to_os(&self.absolute(&output)).exists() {
                outputs.push((output, Ok(None)));
            }
        }
        outputs
    }

    /// Moves the results from [early] that the shown `.g.dart` files cannot
    /// change, from [jobs] to [results].
    fn reuse(
        &self,
        jobs: &mut Vec<Job>,
        early: &mut Early,
        shared: &[Output],
        found: &Found,
        cache: &mut Cache,
        results: &mut Vec<Generated>,
    ) {
        if early.results.is_empty() {
            return;
        }
        let new = (shared.iter()).filter_map(|(file, result)| {
            let content = result.as_ref().ok()?.as_ref()?;
            Some((file, content))
        });
        let present = found.on_disk.iter().map(|(_, file, text)| (file, text));
        let shown: Vec<(&String, &String)> = new.chain(present).collect();
        let code: Vec<(Vec<String>, bool)> =
            shown.par_iter().map(|f| declared_names(f.1)).collect();
        let names: BTreeSet<&String> = code.iter().flat_map(|c| &c.0).collect();
        let names: Vec<u32> = names.into_iter().map(|n| cache.index.name(n)).collect();
        let with_constants = shown.iter().zip(&code).filter(|(_, c)| c.1);
        let files: Vec<String> = with_constants.map(|(f, _)| self.absolute(f.0)).collect();
        let is_affected = |job: &Job| {
            (early.reaches.get(&job.file)).is_none_or(|reach| {
                names.iter().any(|&n| reach.has_name(n)) || files.iter().any(|f| reach.has_file(f))
            })
        };
        let affected: Vec<bool> = jobs.par_iter().map(is_affected).collect();
        let mut affected = affected.into_iter();
        jobs.retain_mut(|job| {
            if affected.next() == Some(true) {
                return true;
            }
            job.generators.retain(|&g| {
                let output = self.generators[g].output(&job.file);
                // An error can come from a missing name.
                match early.results.remove(&(g, output.clone())) {
                    Some(Ok(part)) => results.push((g, output, Ok(part))),
                    _ => return true,
                }
                false
            });
            !job.generators.is_empty()
        });
    }

    /// Shows the generated parts with [extension] to the next generators:
    /// [outputs], and the files on disk that other builders wrote.
    fn show(&self, extension: &str, found: &Found, outputs: &[Output]) {
        for (_, file, text) in found.on_disk.iter().filter(|f| f.0 == extension) {
            // Without an output here, only code of others is current.
            let is_ours = extension == SHARED_EXTENSION && is_generated(self.package, file, text);
            if !is_ours {
                show_part(&self.absolute(file), text.clone());
            }
        }
        for (output, result) in outputs.iter().filter(|o| o.0.ends_with(extension)) {
            if let Ok(Some(content)) = result {
                show_part(&self.absolute(output), content.clone());
            }
        }
    }

    /// What later generators see of the `.g.dart` file [output]. When a
    /// generator fails, the original has the sections of the others. Here also
    /// the old section of the one that failed: it can be right, for code that is
    /// only not supported.
    fn seen(&self, output: &str, parts: &[(&str, Part)], found: &Found) -> Option<String> {
        let on_disk = found.on_disk.iter().find(|f| f.1 == output);
        let on_disk = on_disk.map_or("", |f| f.2.as_str());
        let mut contents: Vec<(&str, String)> = Vec::new();
        let mut header = None;
        for (id, part) in parts {
            match part {
                Err(_) => contents.extend(old_sections(on_disk, id).map(|text| (*id, text))),
                Ok(None) => {}
                Ok(Some((content, h))) => {
                    contents.push((*id, content.clone()));
                    header = Some(h);
                }
            }
        }
        contents.sort_by_key(|c| c.0);
        let Some(header) = header else {
            // Nothing new.
            let has_old = !contents.is_empty() && is_generated(self.package, output, on_disk);
            return has_old.then(|| on_disk.to_owned());
        };
        Some(combine(
            &self.combining,
            header.language_override,
            &header.part_of,
            file_name(output.strip_suffix(SHARED_EXTENSION).unwrap_or(output)),
            &contents,
        ))
    }

    fn combine_all(&self, parts: BTreeMap<String, Vec<(&str, Part)>>) -> Vec<Output> {
        let combine = |(output, parts)| self.combine(output, parts);
        parts.into_iter().map(combine).collect()
    }

    fn combine(&self, output: String, mut parts: Vec<(&str, Part)>) -> Output {
        parts.sort_by_key(|p| p.0);
        let mut contents: Vec<(&str, String)> = Vec::new();
        let mut library = None;
        for (id, part) in parts {
            match part {
                Err(e) => return (output, Err(e)),
                Ok(None) => {}
                Ok(Some((content, header))) => {
                    contents.push((id, content));
                    library = Some(header);
                }
            }
        }
        let content = library.map(|h| {
            let base = output.strip_suffix(SHARED_EXTENSION).unwrap_or(&output);
            combine(
                &self.combining,
                h.language_override,
                &h.part_of,
                file_name(base),
                &contents,
            )
        });
        (output, Ok(content))
    }

    /// Runs the generators of [jobs] that have no saved result.
    /// Also gives what each library reaches. [previous]: the program of the
    /// phase before, then of this one.
    fn phase(
        &self,
        jobs: &[Job],
        view: View,
        cache: &mut Cache,
        previous: &mut Option<Program>,
    ) -> Result<(Vec<Generated>, Reaches)> {
        let paths: Vec<String> = jobs.iter().map(|j| self.absolute(&j.file)).collect();
        let progress = self.options.progress;
        progress(&Progress::Reading);
        let is_hidden = |path: &str| self.package.is_hidden(path);
        self.package.limit_language_versions();
        let program = Program::read(
            &paths,
            self.options.sdk,
            &mut cache.index,
            previous.take(),
            &is_hidden,
        )?;
        let cache = &*cache;
        let name = |job: &Job, g: usize, view: View| {
            let View {
                freezed,
                shared,
                routers,
            } = view;
            let kind = self.generators[g].kind();
            format!("{} {kind:?} {freezed} {shared} {routers}", job.file)
        };
        let get = |job: &Job, g: usize, key: &Hash128| {
            let shared = false;
            cache.get(&name(job, g, view), key).or_else(|| {
                // The key says that the program is the same without them.
                let is_same = view.shared.then(|| name(job, g, View { shared, ..view }));
                cache.get(&is_same?, key)
            })
        };
        // For each job, its key and the saved results, or the generators that
        // must run.
        let rules = Rules {
            // Since 2.4.4, only errors count, not all diagnostics.
            doc_errors: !self.package.is_older("analyzer", [6, 3, 0])
                && self.package.is_older("build_resolvers", [2, 4, 4]),
        };
        let mut problems = program.problems(&paths, &rules);
        if self.package.is_older("analyzer", [6, 5, 0]) {
            let has_no_types = self.package.is_older("analyzer", [6, 0, 0]);
            let problem = |path: &String| {
                let text = std::fs::read_to_string(to_os(path)).unwrap_or_default();
                if has_no_types && EXTENSION_TYPE.is_match(&text) {
                    return Some("extension types need analyzer 6 or later".to_owned());
                }
                let is_new = text.contains(".new") && NEW_ANNOTATION.is_match(&text);
                is_new.then(|| "an annotation with `.new` needs analyzer 6.5 or later".to_owned())
            };
            let new: Vec<_> = paths.par_iter().map(problem).collect();
            for (problem, new) in problems.iter_mut().zip(new) {
                *problem = problem.take().or(new);
            }
        }
        let (keys, reaches): (Vec<Hash128>, Vec<Reach>) = program.keys(&paths).into_iter().unzip();
        let reaches = jobs.iter().map(|j| j.file.clone()).zip(reaches).collect();
        let programs = keys.into_iter().zip(problems);
        let saved: Vec<(Hash128, Vec<Generated>, Vec<usize>)> = (jobs.iter().zip(programs))
            .map(|(job, (key, problem))| {
                let mut results = Vec::new();
                let mut missing = Vec::new();
                for &g in &job.generators {
                    let output = self.generators[g].output(&job.file);
                    if let Some(problem) = &problem {
                        results.push((g, output, Err(anyhow!("{problem}"))));
                        continue;
                    }
                    match get(job, g, &key) {
                        None => missing.push(g),
                        Some(saved) => {
                            let part = part_of_saved(saved);
                            results.push((g, output, Ok(part)));
                        }
                    }
                }
                (key, results, missing)
            })
            .collect();
        let todo: Vec<usize> = (0..jobs.len())
            .filter(|&j| !saved[j].2.is_empty())
            .collect();
        progress(&Progress::Read {
            files: program.file_count(),
        });
        let mut results = Vec::new();
        if !todo.is_empty() {
            let libraries = todo.len();
            progress(&Progress::Analyzing { libraries });
            let paths: Vec<String> = todo.iter().map(|&j| paths[j].clone()).collect();
            let session = program.link(&paths, self.options.complete)?;
            let is_current = program.are_current(&paths);
            progress(&Progress::Generating { libraries });
            results = session.map(|ctx, index, library| {
                let start = Instant::now();
                let job = &jobs[todo[index]];
                let (key, _, generators) = &saved[todo[index]];
                let part_of = part_of(
                    ctx,
                    library.element,
                    file_name(&library.path),
                    self.package.part_of_name(),
                );
                let run = |&g: &usize| {
                    let generator = &self.generators[g];
                    let output = generator.output(&job.file);
                    let existing = std::fs::read_to_string(self.options.target.join(&output)).ok();
                    let reads_more = Cell::new(false);
                    let input = Input {
                        release: {
                            let version = ctx.get(library.element).language_version;
                            let version = version.override_.unwrap_or(version.package);
                            crate::output::release(self.package)
                                .with_language((version.major, version.minor))
                        },
                        is_hidden: &|path: &str| self.package.is_hidden(path),
                        ctx,
                        library,
                        session: &session,
                        part_of: &part_of,
                        root: &self.package.root,
                        package: &self.package.name,
                        existing: existing.as_deref(),
                        reads_more: &reads_more,
                    };
                    // One library must not stop the others.
                    let generate = AssertUnwindSafe(|| {
                        let result = generator.generate(&input)?;
                        // freezed copies the code of a type.
                        if result.is_some() && !output.ends_with(FREEZED_EXTENSION) {
                            let mut units = library.units.iter();
                            let is_wrong = units.any(|u| has_nullable_null(&u.ast, u.unit.into()));
                            ensure!(!is_wrong, "the type `Null?` is not supported: use `Null`");
                        }
                        Ok(result)
                    });
                    let content = guarded(generate);
                    let part = guarded(AssertUnwindSafe(|| {
                        let content = content?;
                        let Some(content) = content else {
                            return Ok(None);
                        };
                        if let Kind::Shared(id) = generator.kind() {
                            // riverpod has its own checks. json_serializable
                            // looks for three annotations.
                            let own = match id {
                                "envied" => Some(&["Envied"][..]),
                                "go_router" => Some(
                                    &[
                                        "TypedGoRoute",
                                        "TypedRelativeGoRoute",
                                        "TypedShellRoute",
                                        "TypedStatefulShellBranch",
                                        "TypedStatefulShellRoute",
                                    ][..],
                                ),
                                "hive_generator" | "hive_type_adapter_generator" => {
                                    Some(&["HiveType"][..])
                                }
                                "hive_adapters_generator" => Some(&["GenerateAdapters"][..]),
                                "retrofit" => Some(&["RestApi"][..]),
                                "json_serializable" => Some(&[][..]),
                                _ => None,
                            };
                            if let Some(own) = own {
                                let check =
                                    |c: &Constants<'_>| check_annotations(c, library.element, own);
                                input.with_constants(check)?;
                            }
                            if has_unresolved_annotation(ctx, library.element) {
                                bail!("cannot resolve an annotation of the library");
                            }
                            self.refuse_foreign(ctx, library)?;
                        }
                        let header = Header {
                            language_override: input.language_override(),
                            part_of: part_of.clone(),
                        };
                        Ok(Some((content, header)))
                    }));
                    if let Ok(part) = &part
                        && !reads_more.get()
                        && is_current[index]
                    {
                        cache.put(name(job, g, view), *key, saved_part(part.as_ref()));
                    }
                    (g, output, part)
                };
                let results = generators.iter().map(run).collect::<Vec<_>>();
                progress(&Progress::Library {
                    file: &job.file,
                    time: start.elapsed(),
                });
                results
            });
            progress(&Progress::Generated { libraries });
        }
        let saved = saved.into_iter().flat_map(|s| s.1);
        let results = saved.chain(results.into_iter().flatten()).collect();
        *previous = Some(program);
        Ok((results, reaches))
    }

    /// Fails when a generator that is not ported may also have a part in the
    /// `.g.dart` file: writing the file would lose that part.
    fn refuse_foreign(&self, ctx: &Ctx<'_>, library: &Library) -> Result<()> {
        if self.foreign.is_empty() {
            return Ok(());
        }
        // Only a builder of the package itself knows its annotations.
        let own = format!("{}:", self.package.name);
        let has_own = self.foreign.iter().any(|f| f.starts_with(&own));
        for element in top_level_elements(ctx, library.element) {
            for annotation in crate::element::annotations(ctx, element) {
                let uri = annotation_class(ctx, &annotation)
                    .and_then(|c| ctx.element_data(c.raw())?.library)
                    .map(|l| dump::library_uri(ctx, l));
                let Some(uri) = uri.filter(|u| !u.starts_with("dart:")) else {
                    continue;
                };
                let package = uri
                    .strip_prefix("package:")
                    .and_then(|u| u.split('/').next());
                // A file that is not in `lib/` has no `package:` URI.
                let package = package.unwrap_or(&self.package.name);
                let is_known = NO_SHARED_PART.contains(&package)
                    || package == "go_router" && self.package.foreign_go_router().is_none();
                if !is_known && (has_own || package != self.package.name) {
                    bail!(
                        "the annotation of `{}` is from package:{package}, and these builders \
                         are not ported: {}. They may write to the same .g.dart file",
                        ctx.element_name(element).unwrap_or_default(),
                        self.foreign.join(", ")
                    );
                }
            }
        }
        Ok(())
    }

    /// As [Self::refuse_foreign], for generators that work without an
    /// annotation, such as those of mobx and built_value: the library uses a
    /// name `_$x` that nothing here declares, or the file on disk has a section
    /// that is not from here.
    fn refuse_lost_part(&self, output: &str, content: &str, files: &[Output]) -> Result<()> {
        if self.foreign.is_empty() {
            return Ok(());
        }
        let read = |file: &str| std::fs::read_to_string(self.package.root.join(file)).ok();
        let on_disk = read(output).unwrap_or_default();
        let is_foreign = |line: &&str| {
            line.strip_prefix("// ")
                .is_some_and(|l| l.ends_with("Generator") && !is_section(self.package, l))
        };
        if let Some(section) = on_disk.lines().find(is_foreign) {
            bail!(
                "the present file has a part of {}, which is not ported. Without that part, the \
                 file would be wrong. If the part is old, delete the file",
                &section[3..]
            );
        }

        let source = format!(
            "{}.dart",
            output.strip_suffix(SHARED_EXTENSION).unwrap_or(output)
        );
        let folder = source.rsplit_once('/').map_or("", |(folder, _)| folder);
        let mut code = vec![read(&source).unwrap_or_default()];
        let mut declared = vec![content.to_owned()];
        for part in PART.captures_iter(&code[0].clone()) {
            let file = format!("{folder}/{}", &part[1]);
            let new = files.iter().find(|f| f.0 == file);
            match new {
                Some((_, Ok(Some(text)))) => declared.push(text.clone()),
                // That error is reported, and this one could only follow from it.
                Some((_, Err(_))) => return Ok(()),
                _ if file == output => {}
                _ => {
                    let text = read(&file).unwrap_or_default();
                    // The part of another generator, or code.
                    declared.push(text.clone());
                    if !text.contains("GENERATED CODE") {
                        code.push(text);
                    }
                }
            }
        }
        let names = |text: &str| -> HashSet<String> {
            let names = PRIVATE_NAME.find_iter(text);
            names.map(|m| m.as_str().to_owned()).collect()
        };
        let declared: HashSet<String> = declared.iter().flat_map(|t| names(t)).collect();
        let used = code.iter().flat_map(|t| names(&COMMENT.replace_all(t, "")));
        if let Some(name) = used.filter(|n| !declared.contains(n)).min() {
            bail!(
                "nothing here generates `{name}`, and these builders are not ported: {}. They may \
                 write to the same .g.dart file",
                self.foreign.join(", ")
            );
        }
        Ok(())
    }

    fn absolute(&self, file: &str) -> String {
        from_os(&self.package.root.join(file))
    }

    /// Finds the libraries to generate for, and hides the present outputs.
    fn jobs(&self) -> Result<Found> {
        let mut found = Found::default();
        let extensions = [FREEZED_EXTENSION, SHARED_EXTENSION];
        let mut files = self.package.dart_files()?;
        files.retain(|f| !extensions.iter().any(|e| f.ends_with(e)));
        let read = |file: String| {
            let path = self.absolute(&file);
            let text = std::fs::read_to_string(to_os(&path))
                .with_context(|| format!("cannot read {file}"))?;
            Ok((file, path, text))
        };
        let files: Vec<(String, String, String)> =
            files.into_par_iter().map(read).collect::<Result<_>>()?;
        let texts: Vec<&str> = files.iter().map(|f| f.2.as_str()).collect();
        self.generators.iter().for_each(|g| g.see_all(&texts));
        for (file, path, text) in files {
            for extension in extensions {
                let part = output_path(&path, extension);
                let runs = |g: &dyn Generator| g.kind() == Kind::File(extension);
                let builder = if extension == SHARED_EXTENSION {
                    Some(&self.combining_builder)
                } else {
                    (self.generators.iter())
                        .find(|g| runs(g.as_ref()))
                        .map(|g| g.builder())
                };
                if builder.is_some_and(|b| !b.matches(&file)) {
                    // Not an output of this build, so always there.
                    continue;
                }
                let content = std::fs::read_to_string(to_os(&part)).ok();
                if content.is_some() || has_part_directive(&text, file_name(&part)) {
                    hide_part(&part, file_name(&file));
                }
                if let Some(content) = content
                    && (extension == SHARED_EXTENSION || builder.is_none())
                {
                    let part = output_path(&file, extension);
                    found.on_disk.push((extension, part, content));
                }
            }
            let mut is_input = |g: &dyn Generator| {
                if !g.has_output(&file) {
                    return false;
                }
                let output = g.output(&file);
                let is_combined = matches!(g.kind(), Kind::Shared(_));
                if !g.matches(&file) || is_combined && !self.combining_builder.matches(&file) {
                    return false;
                }
                if matches!(g.kind(), Kind::Library(_)) {
                    let is_input =
                        self.names_annotation(&path, &text, &|t| g.may_have_output(&file, t));
                    for output in g.outputs(&file) {
                        let present = self.absolute(&output);
                        if is_input {
                            // Not there yet when the generator runs.
                            show_part(&present, String::new());
                        } else if to_os(&present).exists() {
                            found.old.push(output);
                        }
                    }
                    return is_input;
                }
                let has_part = has_part_directive(&text, file_name(&output));
                if !has_part
                    && (self.options.is_selected)(&output)
                    && has_annotation(&text, g.annotations())
                {
                    self.without_part.lock().unwrap().insert(output.clone());
                }
                // Without the directive, there is no output any more.
                if !has_part
                    && !found.old.contains(&output)
                    && to_os(&self.absolute(&output)).exists()
                    && !is_part(&text)
                {
                    found.old.push(output);
                }
                has_part
            };
            let generators: Vec<usize> = (0..self.generators.len())
                .filter(|&g| is_input(self.generators[g].as_ref()))
                .collect();
            if !generators.is_empty() {
                found.jobs.push(Job { file, generators });
            }
        }
        Ok(found)
    }

    /// Whether [has_name] is true for the library at [path] or one of its parts.
    fn names_annotation(&self, path: &str, text: &str, has_name: &dyn Fn(&str) -> bool) -> bool {
        let path = to_os(path);
        let folder = path.parent().unwrap_or(Path::new(""));
        let in_part = |part: regex::Captures<'_>| {
            let is_generated = [SHARED_EXTENSION, FREEZED_EXTENSION]
                .iter()
                .any(|e| part[1].ends_with(e));
            !is_generated
                && std::fs::read_to_string(folder.join(&part[1])).is_ok_and(|t| has_name(&t))
        };
        (has_name(text) || PART.captures_iter(text).any(in_part)) && !is_part(text)
    }
}

/// Whether a line starts with one of [annotations], in a file that is not a
/// part. Only good enough for a warning.
fn has_annotation(text: &str, annotations: &[&str]) -> bool {
    let mut lines = text.lines();
    let is_annotation = |line: &str| {
        line.strip_prefix('@').is_some_and(|rest| {
            annotations.iter().any(|a| match a.strip_suffix('(') {
                Some(_) => rest.starts_with(a),
                None => rest.trim_end() == *a,
            })
        })
    };
    lines.any(is_annotation) && !is_part(text)
}

/// The sections that the ported generators write to a `.g.dart` file.
const SECTIONS: &[&str] = &[
    "EnviedGenerator",
    "JsonLiteralGenerator",
    "JsonSerializableGenerator",
    "RetrofitGenerator",
    "RiverpodGenerator",
];

/// The sections that each of these packages writes. Versions of them that are not
/// ported stop the run before.
const HIVE_SECTIONS: &[&str] = &["AdaptersGenerator", "TypeAdapterGenerator"];

/// Whether a generator here writes the section [name] for [package].
fn is_section(package: &Package, name: &str) -> bool {
    if HIVE_SECTIONS.contains(&name) {
        let mut generators = ["hive_generator", "hive_ce_generator"].into_iter();
        return generators.any(|g| package.locked_version(g).is_some());
    }
    if name == "GoRouterGenerator" {
        return package.foreign_go_router().is_none();
    }
    SECTIONS.contains(&name)
}

/// The sections of the builder [id] in [text], a `.g.dart` file.
fn old_sections(text: &str, id: &str) -> Option<String> {
    let names: &[&str] = match id {
        "envied" => &["EnviedGenerator"],
        "go_router" => &["GoRouterGenerator"],
        "hive_generator" | "hive_type_adapter_generator" => &["TypeAdapterGenerator"],
        "hive_adapters_generator" => &["AdaptersGenerator"],
        "json_serializable" => &["JsonSerializableGenerator", "JsonLiteralGenerator"],
        "retrofit" => &["RetrofitGenerator"],
        _ => &["RiverpodGenerator"],
    };
    let line = format!("// {}\n", "*".repeat(74));
    // Before the first line, then the names and the code in turn.
    let mut pieces = text.split(line.as_str()).skip(1);
    let mut out = String::new();
    while let (Some(name), Some(code)) = (pieces.next(), pieces.next()) {
        let is_own = (name.trim().strip_prefix("// ")).is_some_and(|n| names.contains(&n));
        if is_own {
            out.push_str(&format!("{line}{name}{line}{code}"));
        }
    }
    (!out.is_empty()).then_some(out)
}

/// Whether the generators here wrote all of [text], a file at [output] on disk.
pub fn is_generated(package: &Package, output: &str, text: &str) -> bool {
    if output.ends_with(".mocks.dart") {
        return text.starts_with("// Mocks generated by Mockito ");
    }
    if output.ends_with(".module.dart") {
        return text.starts_with("//@GeneratedMicroModule;");
    }
    if output.ends_with(".config.dart") {
        return text.contains("\n// InjectableConfigGenerator\n");
    }
    if output.ends_with(ROUTER_EXTENSION) {
        return text.contains("\n// AutoRouterGenerator\n");
    }
    if !text.contains("// GENERATED CODE - DO NOT MODIFY BY HAND") {
        return false;
    }
    if output.ends_with(FREEZED_EXTENSION) {
        return text.contains("// FreezedGenerator");
    }
    // The name of a section is between two lines of `*`.
    let lines: Vec<&str> = text.lines().collect();
    let is_line = |l: &str| l.starts_with("// ****");
    let sections = lines.windows(3).filter(|l| is_line(l[0]) && is_line(l[2]));
    let mut sections = sections.filter_map(|l| l[1].strip_prefix("// ")).peekable();
    sections.peek().is_some() && sections.all(|s| is_section(package, s))
}

/// Runs [f] for one library. What is not supported can also be a panic.
fn guarded<T>(f: impl FnOnce() -> Result<T> + std::panic::UnwindSafe) -> Result<T> {
    IS_GENERATING.set(true);
    let result = std::panic::catch_unwind(f);
    IS_GENERATING.set(false);
    result.unwrap_or_else(|panic| {
        let text = (panic.downcast_ref::<String>().map(String::as_str))
            .or_else(|| panic.downcast_ref::<&str>().copied());
        let text = text.unwrap_or("internal error");
        if text.contains("LocalArena") {
            bail!(
                "a function type with parameters is not supported as a type argument in an \
                 annotation"
            );
        }
        bail!("something in this code is not supported ({text})")
    })
}

static PART: LazyLock<Regex> =
    LazyLock::new(|| Regex::new(r#"(?m)^\s*part\s+['"]([^'"]+)['"]"#).unwrap());
static PART_OF: LazyLock<Regex> =
    LazyLock::new(|| Regex::new(r"(?m)^\u{feff}?(?:\s|/\*.*?\*/)*part\s+of\s").unwrap());
/// Whether the file is a part of a library. Such a line can also be in a string
/// or a comment.
fn is_part(text: &str) -> bool {
    PART_OF.is_match(text) && is_part_file(text)
}

/// Whether a type below [node] is written as `Null?`. The analyzer of drr takes
/// it for `Null`, the original does not.
fn has_nullable_null(ast: &Ast, node: NodeId) -> bool {
    let is_null = |ty: &NamedType| ast.tokens.lexeme(ty.name) == "Null";
    if let Some(ty) = ast.cast::<NamedType>(node)
        && ast[ty].question.is_some()
        && is_null(&ast[ty])
    {
        return true;
    }
    if let Some(alias) = ast.cast::<GenericTypeAlias>(node)
        && let Some(ty) = ast.cast::<NamedType>(ast[alias].type_)
        && is_null(&ast[ty])
    {
        return true;
    }
    // Not the code of functions.
    !ast.is::<Block>(node)
        && ast
            .children(node)
            .into_iter()
            .any(|c| has_nullable_null(ast, c))
}

static NEW_ANNOTATION: LazyLock<Regex> = LazyLock::new(|| {
    Regex::new(r"@[\w$]+(?:\.[\w$]+)?(?:<[^()\n]*>)?\.new\b").expect("the pattern is valid")
});
static EXTENSION_TYPE: LazyLock<Regex> =
    LazyLock::new(|| Regex::new(r"(?m)^extension\s+type\s+(?:const\s+)?\w+\s*[<(.]").unwrap());
static PRIVATE_NAME: LazyLock<Regex> = LazyLock::new(|| Regex::new(r"\b_\$\w+").unwrap());
static COMMENT: LazyLock<Regex> = LazyLock::new(|| Regex::new(r"//.*|(?s:/\*.*?\*/)").unwrap());

/// Packages whose annotations never lead to a shared part of a builder that
/// is not ported.
const NO_SHARED_PART: &[&str] = &[
    "auto_route",
    "collection",
    "envied",
    "flutter",
    "freezed_annotation",
    "hive",
    "hive_ce",
    "injectable",
    "json_annotation",
    "meta",
    "retrofit",
    "riverpod_annotation",
];

/// What the combined file needs from the library.
struct Header {
    language_override: Option<(u32, u32)>,
    part_of: String,
}

type Part = Result<Option<(String, Header)>>;

fn saved_part(part: Option<&(String, Header)>) -> Saved {
    Saved {
        content: part.map(|p| p.0.clone()),
        language_override: part.and_then(|p| p.1.language_override),
        part_of: part.map(|p| p.1.part_of.clone()).unwrap_or_default(),
    }
}

fn part_of_saved(saved: Saved) -> Option<(String, Header)> {
    let header = Header {
        language_override: saved.language_override,
        part_of: saved.part_of,
    };
    saved.content.map(|content| (content, header))
}

pub fn file_name(path: &str) -> &str {
    path.rsplit('/').next().unwrap_or(path)
}

pub fn output_path(input: &str, extension: &str) -> String {
    format!(
        "{}{extension}",
        input.strip_suffix(".dart").unwrap_or(input)
    )
}

#[cfg(test)]
mod tests {
    use super::*;

    /// The sections of a generator that failed.
    #[test]
    fn sections_of_a_file() {
        let line = format!("// {}\n", "*".repeat(74));
        let section = |name: &str, code: &str| format!("{line}// {name}\n{line}\n{code}\n");
        let (literal, provider) = (
            section("JsonLiteralGenerator", "a"),
            section("RiverpodGenerator", "b"),
        );
        let file = format!("// header\n\npart of 'a.dart';\n\n{literal}{provider}");
        assert_eq!(old_sections(&file, "json_serializable"), Some(literal));
        assert_eq!(old_sections(&file, "riverpod"), Some(provider));
        assert_eq!(old_sections(&file, "envied"), None);
        assert_eq!(old_sections("", "envied"), None);
    }

    #[test]
    fn annotations_with_new() {
        for text in ["@A.new()", "class B {} @p.A<int>.new() class C {}"] {
            assert!(NEW_ANNOTATION.is_match(text), "{text}");
        }
        for text in ["@A() const x = A.new;", "@A(B.new)", "@A.newest()"] {
            assert!(!NEW_ANNOTATION.is_match(text), "{text}");
        }
    }
}
