//! `lib/generators/injectable_config_generator.dart`: checks all dependencies
//! of a package and puts them in order.

use std::path::{Path, PathBuf};
use std::rc::Rc;

use anyhow::{Context, Result, bail, ensure};

use crate::Version;
use crate::model::*;
use crate::types::Type;

pub type Dep = Rc<Dependency<Type>>;

/// `lookupDependencyWithNoEnvOrHasAny`.
fn look_up(wanted: &Injected<Type>, all: &[Dep], environments: &[String]) -> bool {
    all.iter().any(|d| {
        d.instance_name == wanted.instance_name
            && (d.environments.is_empty()
                || environments.is_empty()
                || d.environments.iter().any(|e| environments.contains(e)))
            && d.ty.is_same(&wanted.ty)
    })
}

/// Whether [dep] can come after [sorted], as far as it needs [wanted]. [open]
/// also has those that this round already sorted.
fn is_ready_for(
    wanted: &Injected<Type>,
    dep: &Dep,
    open: &[Dep],
    sorted: &[Dep],
    version: Version,
) -> bool {
    if wanted.is_factory_param || version >= Version::V2_12_0 && is_environments(wanted) {
        return true;
    }
    let environments = dep.environments.as_slice();
    if version < Version::V2_8_0 || version < Version::V2_11_1 && !environments.is_empty() {
        return look_up(wanted, sorted, environments) || !look_up(wanted, open, environments);
    }
    if environments.is_empty() {
        let is_wanted =
            |d: &&Dep| d.ty.is_same(&wanted.ty) && d.instance_name == wanted.instance_name;
        let mut all = open.iter().filter(is_wanted);
        return all.all(|d| sorted.iter().any(|s| s.is_same(d)));
    }
    // Until 3.0.0, one that nothing registers is never ready.
    let is_external =
        version >= Version::V3_0_0 && !look_up(wanted, open, &[]) && !look_up(wanted, sorted, &[]);
    let mut environments = environments.iter();
    environments.all(|e| is_external || look_up(wanted, sorted, std::slice::from_ref(e)))
}

/// The set of environment names that `injectable` registers itself.
fn is_environments(wanted: &Injected<Type>) -> bool {
    let first = wanted.ty.arguments.first();
    wanted.ty.name == "Set"
        && first.is_some_and(|a| a.name == "String")
        && wanted.instance_name.as_deref() == Some(ENVIRONMENTS_NAME)
}

/// `sortDependencies`.
pub fn sort(all: &[Dep], version: Version) -> Result<Vec<Dep>> {
    let mut open = all.to_vec();
    if version >= Version::V2_6_1 {
        open.sort_by_cached_key(|d| d.identity(version >= Version::V2_11_1));
    } else {
        // The original does not define the order of equal names from 24
        // dependencies on: it uses random numbers.
        open.sort_by_cached_key(|d| d.ty.name.encode_utf16().collect::<Vec<_>>());
    }
    let mut sorted: Vec<Dep> = Vec::new();
    while !open.is_empty() {
        let count = sorted.len();
        let mut rest = Vec::new();
        for dep in &open {
            let is_ready = |i: &Injected<Type>| is_ready_for(i, dep, &open, &sorted, version);
            let is_ready = dep.dependencies.iter().all(is_ready);
            if is_ready {
                sorted.push(dep.clone());
            } else {
                rest.push(dep.clone());
            }
        }
        if sorted.len() == count {
            let names: Vec<String> = open.iter().map(|d| d.implementation.to_string()).collect();
            let names = names.join(", ");
            if (Version::V2_11_1..Version::V3_0_0).contains(&version) {
                bail!(
                    "these depend on each other, or have an environment and need something that \
                     is not registered for it, which injectable_generator 2.11.1 to 2.12.1 cannot \
                     sort: {names}"
                );
            }
            bail!("these depend on each other: {names}");
        }
        rest.retain(|d| !sorted.iter().any(|s| s.is_same(d)));
        open = rest;
    }
    sorted.sort_by_key(|d| d.order);
    if version >= Version::V3_1_4 {
        put_needed_before_eager(&mut sorted)?;
    }
    Ok(sorted)
}

/// `_fixEagerDependencyOrder`, since 3.1.4: what a singleton or a
/// pre-resolved dependency needs moves before it, also against `@Order`.
fn put_needed_before_eager(all: &mut Vec<Dep>) -> Result<()> {
    let before = all.clone();
    // The last one of the same type, as in a map.
    let by_type = |ty: &Type| before.iter().rfind(|d| is_key((&d.ty, &None), (ty, &None)));
    let has = |seen: &[Type], ty: &Type| (seen.iter()).any(|s| is_key((s, &None), (ty, &None)));
    // The original does not end when two such need each other.
    let mut moves = all.len() * all.len();
    let mut i = 0;
    while i < all.len() {
        let dependent = all[i].clone();
        i += 1;
        if !(dependent.kind == Kind::Singleton || dependent.pre_resolve) {
            continue;
        }
        let mut needed: Vec<Type> = Vec::new();
        let mut open = vec![dependent];
        while let Some(dep) = open.pop() {
            for injected in &dep.dependencies {
                if let Some(found) = by_type(&injected.ty)
                    && !has(&needed, &injected.ty)
                {
                    needed.push(injected.ty.clone());
                    open.push(found.clone());
                }
            }
        }
        let at = i - 1;
        if let Some(j) = (i..all.len()).find(|&j| has(&needed, &all[j].ty)) {
            ensure!(
                moves > 0,
                "singletons that need each other: injectable_generator does not end"
            );
            moves -= 1;
            let dependency = all.remove(j);
            all.insert(at, dependency);
            i = 0;
        }
    }
    Ok(())
}

/// `DependencyList`: which dependencies are async.
pub struct Dependencies {
    pub all: Vec<Dep>,
    /// For each one: whether something that it needs is async, and whether that
    /// or itself is.
    is_async: Vec<(bool, bool)>,
}

/// Whether a map has the key for both.
fn is_key(a: (&Type, &Option<String>), b: (&Type, &Option<String>)) -> bool {
    a.1 == b.1 && a.0.is_same(b.0) && a.0.hash() == b.0.hash()
}

impl Dependencies {
    pub fn new(all: &[Dep], version: Version) -> Result<Dependencies> {
        let mut out = Dependencies {
            all: sort(all, version)?,
            is_async: Vec::new(),
        };
        for i in 0..out.all.len() {
            let dep = out.all[i].clone();
            let needs_async = dep.dependencies.iter().any(|d| out.gives_async(d));
            let is_async = dep.is_async && !dep.pre_resolve;
            out.is_async.push((needs_async, is_async || needs_async));
        }
        Ok(out)
    }

    /// The last one with the type and name, among those that are known.
    fn position(&self, ty: &Type, name: &Option<String>) -> Option<usize> {
        let known = &self.all[..self.is_async.len()];
        known
            .iter()
            .rposition(|d| is_key((&d.ty, &d.instance_name), (ty, name)))
    }

    pub fn has_async_dependency(&self, dep: &Dependency<Type>) -> bool {
        let at = self.position(&dep.ty, &dep.instance_name);
        at.is_some_and(|i| self.is_async[i].0)
    }

    pub fn gives_async(&self, dependency: &Injected<Type>) -> bool {
        let at = self.position(&dependency.ty, &dependency.instance_name);
        at.is_some_and(|i| self.is_async[i].1)
    }
}

const ENVIRONMENTS_NAME: &str = "__environments__";

/// `_reportMissingDependencies`.
pub fn missing(all: &[Dep], ignored: &[Type], packages: &[String]) -> Vec<String> {
    let mut out = Vec::new();
    for dep in all {
        for needed in &dep.dependencies {
            if needed.is_factory_param || needed.instance_name.as_deref() == Some(ENVIRONMENTS_NAME)
            {
                continue;
            }
            let Some(import) = &needed.ty.import else {
                continue;
            };
            if ignored.iter().any(|t| t.is_same(&needed.ty))
                || (packages.iter()).any(|p| import.starts_with(&format!("package:{p}")))
            {
                continue;
            }
            let is_possible =
                |d: &&Dep| d.instance_name == needed.instance_name && d.ty.is_same(&needed.ty);
            let possible: Vec<&Dep> = all.iter().filter(is_possible).collect();
            let name = &dep.implementation;
            let ty = &needed.ty;
            if possible.is_empty() {
                out.push(format!(
                    "[{name}] depends on unregistered type [{ty}] from {import}"
                ));
                continue;
            }
            let available: Vec<&String> = possible.iter().flat_map(|d| &d.environments).collect();
            let is_missing = |e: &&String| !available.contains(e);
            let mut missing: Vec<&str> = Vec::new();
            for environment in dep.environments.iter().filter(is_missing) {
                if !missing.contains(&environment.as_str()) {
                    missing.push(environment);
                }
            }
            if !available.is_empty() && !missing.is_empty() {
                out.push(format!(
                    "[{name}] depends on [{ty}] from {import}, which is not available under \
                     environment keys {}",
                    missing.join(", ")
                ));
            }
        }
    }
    out
}

/// `_validateDuplicateDependencies`, and the check for async and sync ones.
pub fn check(all: &[Dep], allows_multiple: bool) -> Result<()> {
    let mut valid: Vec<&Dep> = Vec::new();
    for dep in all.iter().filter(|_| !allows_multiple) {
        let is_other = |d: &&&Dep| {
            d.instance_name == dep.instance_name && d.scope == dep.scope && d.ty.is_same(&dep.ty)
        };
        let registered: Vec<&&Dep> = valid.iter().filter(is_other).collect();
        if registered.is_empty() {
            valid.push(dep);
            continue;
        }
        let mut environments = registered.iter().flat_map(|d| &d.environments).peekable();
        ensure!(
            environments.peek().is_some() && !environments.any(|e| dep.environments.contains(e)),
            "{} [{}] is registered more than once under the same environment or in the same scope",
            dep.implementation,
            dep.ty
        );
    }
    for (i, dep) in all.iter().enumerate() {
        let is_async = |d: &Dep| d.is_async && !d.pre_resolve;
        let key = (&dep.ty, &dep.instance_name);
        let first = all[..i]
            .iter()
            .find(|d| is_key((&d.ty, &d.instance_name), key));
        ensure!(
            first.is_none_or(|f| is_async(f) == is_async(dep)),
            "dependencies of type [{}] must either all be async or all be sync",
            dep.ty
        );
    }
    Ok(())
}

/// The modules of `**.module.dart` files in [root]: name and import, in the
/// order of the file system, as `Directory.list` gives them.
/// Without those that [is_skipped].
pub fn module_files(
    root: &Path,
    is_skipped: &dyn Fn(&Path) -> bool,
) -> Result<Vec<(String, String)>> {
    let mut out = Vec::new();
    read_folder(root, is_skipped, &mut Vec::new(), &mut out)?;
    Ok(out)
}

fn read_folder(
    folder: &Path,
    is_skipped: &dyn Fn(&Path) -> bool,
    seen: &mut Vec<PathBuf>,
    out: &mut Vec<(String, String)>,
) -> Result<()> {
    // Links can lead back.
    let Ok(real) = folder.canonicalize() else {
        return Ok(());
    };
    if seen.contains(&real) {
        return Ok(());
    }
    seen.push(real);
    for entry in std::fs::read_dir(folder).into_iter().flatten().flatten() {
        let path = entry.path();
        let Ok(kind) = entry.file_type() else {
            continue;
        };
        if kind.is_dir() || kind.is_symlink() && path.is_dir() {
            read_folder(&path, is_skipped, seen, out)?;
        } else if path.to_string_lossy().ends_with(".module.dart") && !is_skipped(&path) {
            let name = path.display();
            let text = std::fs::read_to_string(&path);
            let text = text.with_context(|| format!("cannot read {name}"))?;
            let first = text.lines().next();
            let first = first.with_context(|| format!("{name} is empty"))?;
            let parts: Vec<&str> = first.split(';').collect();
            if let [annotation, name, import] = parts.as_slice()
                && annotation.contains("@GeneratedMicroModule")
            {
                out.push(((*name).to_owned(), (*import).to_owned()));
            }
        }
    }
    seen.pop();
    Ok(())
}
