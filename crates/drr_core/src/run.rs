//! Runs generators for a package, in the order of `build_runner`.

use std::cell::Cell;
use std::collections::{BTreeMap, BTreeSet, HashSet};
use std::path::{Path, PathBuf};
use std::sync::{LazyLock, Mutex};
use std::time::{Duration, Instant};

use anyhow::{Context, Result, anyhow, bail};
use dartr_driver::cache_store::Hash128;
use dartr_element::Ctx;
use dartr_link::dump;
use dartr_resolver::element_metadata::element_annotations;
use dartr_typesystem::TypeExt;
use rayon::prelude::*;
use regex::Regex;

use crate::cache::{Cache, Saved};
use crate::element::{annotation_class, part_of, top_level_elements};
use crate::generator::{Generator, Input, Kind, SHARED_EXTENSION};
use crate::graph::Rules;
use crate::index::{folder_state, has_part_directive};
use crate::output::{Combining, combine};
use crate::package::{BuilderConfig, Package, Toolchain};
use crate::session::{Library, Program, hide_part, show_part};

pub const FREEZED_EXTENSION: &str = ".freezed.dart";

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

/// The path and the content of a file on disk.
type OnDisk = (String, String);

struct Run<'r> {
    package: &'r Package,
    generators: &'r [Box<dyn Generator>],
    options: &'r Options<'r>,
    toolchain: Toolchain,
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
    let combining_builder = package.builder_config("source_gen", "combining_builder")?;
    let run = Run {
        package,
        generators,
        options,
        toolchain: package.toolchain(package.freezed_runs_first()?),
        combining: if has_shared {
            Combining::from_yaml(&combining_builder.options)?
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
        for file in [
            "pubspec.yaml",
            "pubspec.lock",
            "build.yaml",
            ".dart_tool/package_config.json",
        ] {
            out.push(std::fs::read(self.package.root.join(file)).unwrap_or_default());
        }
        // Flutter's `dart:ui` is not a part of the Dart SDK.
        if let Some(folder) = self.package.dependency("sky_engine") {
            let state = folder_state(&folder.join("lib"), std::time::SystemTime::now());
            out.push(state.unwrap_or_default());
        }
        Ok(out)
    }

    fn generate(&self, cache: &mut Cache) -> Result<Vec<Output>> {
        let (jobs, freezed_on_disk) = self.jobs()?;
        let is_late = |g: usize| {
            matches!(self.generators[g].kind(), Kind::Shared(_))
                && self.generators[g].sees_freezed(self.toolchain)
        };
        let selected = |job: &Job, g: usize| {
            (self.options.is_selected)(&output_path(
                &job.file,
                self.generators[g].kind().extension(),
            ))
        };
        let of = |keep: &dyn Fn(&Job, usize) -> bool| -> Vec<Job> {
            let mut out = Vec::new();
            for job in &jobs {
                let generators: Vec<usize> = job
                    .generators
                    .iter()
                    .copied()
                    .filter(|&g| keep(job, g))
                    .collect();
                if !generators.is_empty() {
                    out.push(Job {
                        file: job.file.clone(),
                        generators,
                    });
                }
            }
            out
        };
        let late = of(&|job, g| is_late(g) && selected(job, g));
        // The late generators need all freezed classes, selected or not.
        let early = of(&|job, g| {
            let is_freezed = self.generators[g].kind() == Kind::File(FREEZED_EXTENSION);
            !is_late(g) && (selected(job, g) || is_freezed && !late.is_empty())
        });

        let mut files: Vec<Output> = Vec::new();
        let mut shared: BTreeMap<String, Vec<(&str, Part)>> = BTreeMap::new();
        for (i, jobs) in [early, late].iter().enumerate() {
            if jobs.is_empty() {
                continue;
            }
            if i == 1 {
                for (path, content) in &freezed_on_disk {
                    show_part(path, content.clone());
                }
                for (output, result) in &files {
                    if let Ok(Some(content)) = result {
                        show_part(&self.absolute(output), content.clone());
                    }
                }
            }
            for (output, kind, part) in self.phase(jobs, cache)? {
                match kind {
                    Kind::File(_) => files.push((output, part.map(|p| p.map(|p| p.0)))),
                    Kind::Shared(id) => shared.entry(output).or_default().push((id, part)),
                }
            }
        }
        files.retain(|(output, _)| (self.options.is_selected)(output));
        // Saved results came first.
        files.sort_by(|a, b| a.0.cmp(&b.0));
        let shared: Vec<Output> = (shared.into_iter())
            .map(|(output, parts)| {
                let (output, result) = self.combine(output, parts);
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
        Ok(files)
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
    fn phase(&self, jobs: &[Job], cache: &mut Cache) -> Result<Vec<(String, Kind, Part)>> {
        let paths: Vec<String> = jobs.iter().map(|j| self.absolute(&j.file)).collect();
        let progress = self.options.progress;
        progress(&Progress::Reading);
        let program = Program::read(&paths, self.options.sdk, &mut cache.index)?;
        let cache = &*cache;
        let name = |job: &Job, g: usize| {
            let generator = &self.generators[g];
            let sees_freezed = generator.sees_freezed(self.toolchain);
            format!("{} {:?} {sees_freezed}", job.file, generator.kind())
        };
        type Results = Vec<(String, Kind, Part)>;
        // For each job, its key and the saved results, or the generators that
        // must run.
        let is_hidden = |path: &str| {
            let root = self.package.root.to_string_lossy();
            let file = path.strip_prefix(&*root).and_then(|p| p.strip_prefix('/'));
            file.is_some_and(|f| {
                !f.ends_with(SHARED_EXTENSION)
                    && !f.ends_with(FREEZED_EXTENSION)
                    && Path::new(path).exists()
                    && !self.package.is_source(f)
            })
        };
        let rules = Rules {
            doc_errors: !self.package.is_older("analyzer", [6, 3, 0]),
            is_hidden: self.package.has_sources().then_some(&is_hidden),
        };
        let problems = program.problems(&paths, &rules);
        let programs = program.keys(&paths).into_iter().zip(problems);
        let saved: Vec<(Hash128, Results, Vec<usize>)> = (jobs.iter().zip(programs))
            .map(|(job, (key, problem))| {
                let mut results = Vec::new();
                let mut missing = Vec::new();
                for &g in &job.generators {
                    let kind = self.generators[g].kind();
                    if let Some(problem) = &problem {
                        let output = output_path(&job.file, kind.extension());
                        results.push((output, kind, Err(anyhow!("{problem}"))));
                        continue;
                    }
                    match cache.get(&name(job, g), &key) {
                        None => missing.push(g),
                        Some(saved) => {
                            let part = part_of_saved(saved);
                            results.push((
                                output_path(&job.file, kind.extension()),
                                kind,
                                Ok(part),
                            ));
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
                    self.toolchain.part_of_name,
                );
                let run = |&g: &usize| {
                    let generator = &self.generators[g];
                    let output = output_path(&job.file, generator.kind().extension());
                    let existing = std::fs::read_to_string(self.options.target.join(&output)).ok();
                    let reads_more = Cell::new(false);
                    let input = Input {
                        ctx,
                        library,
                        session: &session,
                        part_of: &part_of,
                        root: &self.package.root,
                        existing: existing.as_deref(),
                        reads_more: &reads_more,
                    };
                    let part = generator.generate(&input).and_then(|content| {
                        let Some(content) = content else {
                            return Ok(None);
                        };
                        if matches!(generator.kind(), Kind::Shared(_)) {
                            self.refuse_foreign(ctx, library)?;
                        }
                        let header = Header {
                            language_override: input.language_override(),
                            part_of: part_of.clone(),
                        };
                        Ok(Some((content, header)))
                    });
                    if let Ok(part) = &part
                        && !reads_more.get()
                        && is_current[index]
                    {
                        cache.put(name(job, g), *key, saved_part(part.as_ref()));
                    }
                    (output, generator.kind(), part)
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
        Ok(saved.chain(results.into_iter().flatten()).collect())
    }

    /// Fails when a generator that is not ported may also have a part in the
    /// `.g.dart` file: writing the file would lose that part.
    fn refuse_foreign(&self, ctx: &Ctx<'_>, library: &Library) -> Result<()> {
        if self.foreign.is_empty() {
            return Ok(());
        }
        for element in top_level_elements(ctx, library.element) {
            for annotation in element_annotations(ctx, element, None) {
                let uri = annotation_class(ctx, &annotation)
                    .and_then(|c| ctx.element_data(c.raw())?.library)
                    .map(|l| dump::library_uri(ctx, l));
                let Some(package) = uri.and_then(|u| u.strip_prefix("package:")?.split('/').next())
                else {
                    continue;
                };
                if !NO_SHARED_PART.contains(&package) && package != self.package.name {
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
                .is_some_and(|l| l.ends_with("Generator") && !SECTIONS.contains(&l))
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
        self.package.root.join(file).to_string_lossy().into_owned()
    }

    /// The libraries with a part for one of the generators. Hides the parts
    /// that exist: nothing is generated yet. Without a freezed generator,
    /// also returns its files on disk.
    fn jobs(&self) -> Result<(Vec<Job>, Vec<OnDisk>)> {
        let freezed_runs = self
            .generators
            .iter()
            .any(|g| g.kind() == Kind::File(FREEZED_EXTENSION));
        let mut jobs = Vec::new();
        let mut freezed_on_disk = Vec::new();
        let extensions = [FREEZED_EXTENSION, SHARED_EXTENSION];
        let mut files = self.package.dart_files()?;
        files.retain(|f| !extensions.iter().any(|e| f.ends_with(e)));
        let read = |file: String| {
            let path = self.absolute(&file);
            let text =
                std::fs::read_to_string(&path).with_context(|| format!("cannot read {path}"))?;
            Ok((file, path, text))
        };
        let files: Vec<(String, String, String)> =
            files.into_par_iter().map(read).collect::<Result<_>>()?;
        for (file, path, text) in files {
            for extension in extensions {
                let part = output_path(&path, extension);
                if extension == FREEZED_EXTENSION
                    && !freezed_runs
                    && let Ok(content) = std::fs::read_to_string(&part)
                {
                    freezed_on_disk.push((part.clone(), content));
                }
                if has_part_directive(&text, file_name(&part)) || Path::new(&part).exists() {
                    hide_part(&part, file_name(&file));
                }
            }
            let is_input = |g: &dyn Generator| {
                let output = output_path(&file, g.kind().extension());
                let is_combined = matches!(g.kind(), Kind::Shared(_));
                if !g.builder().matches(&file)
                    || is_combined && !self.combining_builder.matches(&file)
                {
                    return false;
                }
                let has_part = has_part_directive(&text, file_name(&output));
                if !has_part
                    && (self.options.is_selected)(&output)
                    && has_annotation(&text, g.annotations())
                {
                    self.without_part.lock().unwrap().insert(output);
                }
                has_part
            };
            let generators: Vec<usize> = (0..self.generators.len())
                .filter(|&g| is_input(self.generators[g].as_ref()))
                .collect();
            if !generators.is_empty() {
                jobs.push(Job { file, generators });
            }
        }
        Ok((jobs, freezed_on_disk))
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
    lines.any(is_annotation) && !text.lines().any(|l| l.starts_with("part of "))
}

/// The sections that the ported generators write to a `.g.dart` file.
const SECTIONS: &[&str] = &[
    "EnviedGenerator",
    "JsonLiteralGenerator",
    "JsonSerializableGenerator",
    "RetrofitGenerator",
];

/// Whether the generators here wrote all of [text], a file at [output] on disk.
pub fn is_generated(output: &str, text: &str) -> bool {
    if !text.contains("// GENERATED CODE - DO NOT MODIFY BY HAND") {
        return false;
    }
    if output.ends_with(FREEZED_EXTENSION) {
        return text.contains("// FreezedGenerator");
    }
    let sections = text.lines().filter_map(|l| l.strip_prefix("// "));
    let mut sections = sections.filter(|l| l.ends_with("Generator")).peekable();
    sections.peek().is_some() && sections.all(|s| SECTIONS.contains(&s))
}

static PART: LazyLock<Regex> =
    LazyLock::new(|| Regex::new(r#"(?m)^\s*part\s+['"]([^'"]+)['"]"#).unwrap());
static PRIVATE_NAME: LazyLock<Regex> = LazyLock::new(|| Regex::new(r"\b_\$\w+").unwrap());
static COMMENT: LazyLock<Regex> = LazyLock::new(|| Regex::new(r"//.*|(?s:/\*.*?\*/)").unwrap());

/// Packages whose annotations never lead to a shared part of a builder that
/// is not ported.
const NO_SHARED_PART: &[&str] = &[
    "collection",
    "envied",
    "flutter",
    "freezed_annotation",
    "json_annotation",
    "meta",
    "retrofit",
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
