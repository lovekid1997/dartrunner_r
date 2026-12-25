//! Linked Dart libraries. This is the only module that drives dartr's
//! analysis driver.

use std::collections::HashMap;
use std::path::Path;
use std::sync::{Arc, Mutex, MutexGuard, PoisonError};

use anyhow::{Context, Result, bail};
use dartr_ast_builder::ParsedUnit;
use dartr_driver::cache_store::Hash128;
use dartr_driver::driver::Driver;
use dartr_driver::file_state::FileId;
use dartr_driver::project::context_driver;
use dartr_element::{Ctx, EId, FeatureSet, Generation, LibraryElement, NoopSink};
use dartr_project::{AnalysisContextCollection, CollectionOptions, fs as project_fs};
use dartr_resolver::constant::evaluation::ConstantEvaluationEngine;
use rayon::prelude::*;

use crate::constants::{Constants, Units, no_variables};
use crate::graph::{Graph, Rules};
use crate::index::Index;

/// One input library.
pub struct Library {
    pub path: String,
    pub element: EId<LibraryElement>,
    /// The defining unit, then the parts.
    pub units: Vec<Arc<ParsedUnit>>,
    context: usize,
}

pub struct Session {
    drivers: Vec<Driver>,
    pub libraries: Vec<Library>,
}

/// Makes a generated part look empty, as `build_runner` hides the outputs of
/// the current and later phases. Also a part that does not exist yet: the
/// program must look the same in the first run and in later ones.
pub fn hide_part(path: &str, library_name: &str) {
    project_fs::set_overlay(path, Some(format!("part of '{library_name}';\n")));
}

/// Gives a generated part the content that a builder of this run wrote.
pub fn show_part(path: &str, content: String) {
    project_fs::set_overlay(path, Some(content));
}

/// The deepest folder with all [paths].
fn common_folder(paths: &[String]) -> Vec<String> {
    let folder = |p: &String| Path::new(p).parent().map(Path::to_path_buf);
    let mut out = paths.first().and_then(folder);
    for path in paths {
        while let Some(folder) = &out
            && !Path::new(path).starts_with(folder)
        {
            out = folder.parent().map(Path::to_path_buf);
        }
    }
    let folder = out.map(|f| f.to_string_lossy().into_owned());
    folder.into_iter().collect()
}

/// The analysis contexts of the [included] files and folders, and the one of
/// each library at [paths].
fn contexts(
    included: &[String],
    paths: &[String],
    sdk: &Path,
) -> Result<(AnalysisContextCollection, HashMap<String, usize>)> {
    let collection = AnalysisContextCollection::new(
        included,
        &CollectionOptions {
            sdk_path: Some(sdk.to_string_lossy().into_owned()),
            ..Default::default()
        },
    );
    let mut contexts = HashMap::new();
    for path in paths {
        let context = (collection.contexts.iter())
            .position(|c| c.root.is_analyzed(path))
            .with_context(|| format!("{path} is excluded from analysis"))?;
        contexts.insert(path.clone(), context);
    }
    Ok((collection, contexts))
}

/// Overlays are global, so only one program at a time can use them.
static OVERLAYS: Mutex<()> = Mutex::new(());

fn lock() -> MutexGuard<'static, ()> {
    OVERLAYS.lock().unwrap_or_else(PoisonError::into_inner)
}

/// Overlays that hold until this value is dropped.
struct Overlays(Vec<(String, Option<String>)>);

impl Overlays {
    fn set(contents: Vec<(&str, String)>) -> Overlays {
        let set = |(path, content): (&str, String)| {
            let before = project_fs::has_overlay(path).then(|| project_fs::read_string(path));
            project_fs::set_overlay(path, Some(content));
            (path.to_owned(), before.flatten())
        };
        Overlays(contents.into_iter().map(set).collect())
    }
}

impl Drop for Overlays {
    fn drop(&mut self) {
        for (path, before) in self.0.drain(..) {
            project_fs::set_overlay(&path, before);
        }
    }
}

/// The libraries that a run can generate for, and all code that they import.
pub struct Program {
    collection: AnalysisContextCollection,
    /// The analysis context of each library.
    contexts: HashMap<String, usize>,
    /// One for each analysis context.
    graphs: Vec<Graph>,
}

impl Program {
    /// Reads the libraries at [paths] (absolute).
    pub fn read(paths: &[String], sdk: &Path, index: &mut Index) -> Result<Program> {
        let _lock = lock();
        // Each path that is passed costs time, so first only try the folder of
        // all libraries.
        let folder = common_folder(paths);
        let (collection, contexts) =
            contexts(&folder, paths, sdk).or_else(|_| contexts(paths, paths, sdk))?;
        let mut graphs = Vec::new();
        for i in 0..collection.contexts.len() {
            let mut driver = context_driver(&collection, i, Arc::new(Generation::new(0)));
            let of_context = |p: &&String| contexts[*p] == i;
            let roots: Vec<String> = paths.iter().filter(of_context).cloned().collect();
            graphs.push(Graph::new(&roots, &mut driver.fs, index));
        }
        Ok(Program {
            collection,
            contexts,
            graphs,
        })
    }

    /// The number of files that were read.
    pub fn file_count(&self) -> usize {
        self.graphs.iter().map(Graph::file_count).sum()
    }

    /// The result of [f] for the graph of each library, in parallel.
    fn each<T: Send>(&self, paths: &[String], f: impl Fn(&Graph, &str) -> T + Sync) -> Vec<T> {
        let graphs: Vec<&Graph> = (paths.iter())
            .map(|p| &self.graphs[self.contexts[p]])
            .collect();
        (paths.par_iter().zip(graphs))
            .map(|(p, g)| f(g, p))
            .collect()
    }

    /// For each library at [paths], a key that changes when anything changes
    /// that its outputs can depend on, except for files that are not Dart
    /// code.
    pub fn keys(&self, paths: &[String]) -> Vec<Hash128> {
        self.each(paths, Graph::key)
    }

    /// For each library, why it can have no output.
    pub fn problems(&self, paths: &[String], rules: &Rules<'_>) -> Vec<Option<String>> {
        self.each(paths, |graph, path| graph.problem(path, rules))
    }

    /// Whether each library still is as it was when the program was read.
    pub fn are_current(&self, paths: &[String]) -> Vec<bool> {
        let _lock = lock();
        self.each(paths, Graph::is_current)
    }

    /// Links the libraries at [paths]. [complete]: with all code that they
    /// import, and not only what they can depend on.
    pub fn link(&self, paths: &[String], complete: bool) -> Result<Session> {
        let _lock = lock();
        let generation = Arc::new(Generation::new(0));
        let mut drivers = Vec::new();
        let mut files: HashMap<&str, FileId> = HashMap::new();
        for (i, graph) in self.graphs.iter().enumerate() {
            let mut driver = context_driver(&self.collection, i, generation.clone());
            let own: Vec<&str> = (paths.iter().map(String::as_str))
                .filter(|p| self.contexts[*p] == i)
                .collect();
            let _overlays = if complete {
                None
            } else {
                Some(Overlays::set(graph.slices(&own)?))
            };
            let ids: Vec<FileId> = own.iter().map(|p| driver.fs.get_file_for_path(p)).collect();
            driver.fs.discover();
            driver.link_libraries(&ids);
            files.extend(own.into_iter().zip(ids));
            drivers.push(driver);
        }
        let mut libraries = Vec::new();
        for path in paths {
            let context = self.contexts[path];
            let Some((element, units)) = drivers[context].library_units(files[path.as_str()])
            else {
                bail!("{path} is not a library");
            };
            libraries.push(Library {
                path: path.clone(),
                element,
                units: units.into_iter().map(|u| u.parsed).collect(),
                context,
            });
        }
        Ok(Session { drivers, libraries })
    }
}

impl Session {
    /// Runs [f] for every library, with its index, in parallel. Results are
    /// in input order.
    pub fn map<T: Send>(&self, f: impl Fn(&Ctx<'_>, usize, &Library) -> T + Sync) -> Vec<T> {
        let features = FeatureSet::default();
        let worlds: Vec<_> = self
            .drivers
            .iter()
            .map(|d| {
                let world = &d.state.world;
                (world, dartr_link::types_builder::world_type_provider(world))
            })
            .collect();
        self.libraries
            .par_iter()
            .enumerate()
            .map(|(index, library)| {
                let (world, tp) = &worlds[library.context];
                let ctx = Ctx {
                    world,
                    current: None,
                    local: None,
                    tp,
                    features: &features,
                    req: &NoopSink,
                };
                f(&ctx, index, library)
            })
            .collect()
    }

    /// Runs [f] for one library, with access to the values of annotations.
    pub fn with_constants<T>(&self, library: &Library, f: impl FnOnce(&Constants<'_>) -> T) -> T {
        let world = &self.drivers[library.context].state.world;
        let tp = dartr_link::types_builder::world_type_provider(world);
        let external = Units::new(world, &tp);
        // Without resolved units, the engine resolves every annotation that
        // it needs from the linked library.
        f(&Constants::new(ConstantEvaluationEngine::new(
            world,
            &tp,
            library.element,
            no_variables(),
            &[],
            Some(&external),
        )))
    }
}
