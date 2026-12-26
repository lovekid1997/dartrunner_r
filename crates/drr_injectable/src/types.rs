//! `lib/models/importable_type.dart`, with the libraries that export a type.

use anyhow::{Result, bail};
use drr_core::graph::Exporters;

use crate::hash;
use crate::model::*;

/// `ImportableType`.
#[derive(Clone, Debug, Default)]
pub struct Type {
    pub import: Option<String>,
    pub others: Vec<String>,
    pub name: String,
    pub is_nullable: bool,
    pub arguments: Vec<Type>,
    pub is_record: bool,
    pub name_in_record: Option<String>,
}

impl Type {
    fn all_imports(&self) -> Vec<Option<&str>> {
        let others = self.others.iter().map(|o| Some(o.as_str()));
        std::iter::once(self.import.as_deref())
            .chain(others)
            .collect()
    }

    /// `==`. Not transitive: one library that exports both is enough.
    pub fn is_same(&self, other: &Type) -> bool {
        let others = other.all_imports();
        self.all_imports().iter().any(|i| others.contains(i))
            && self.name == other.name
            && self.is_nullable == other.is_nullable
            && self.name_in_record == other.name_in_record
            && self.is_record == other.is_record
            && all_same(&self.arguments, &other.arguments)
    }

    pub fn hash(&self) -> u32 {
        hash::set(self.all_imports().into_iter().map(hash::optional))
            ^ hash::string(&self.name)
            ^ hash::boolean(self.is_nullable)
            ^ hash::list(self.arguments.iter().map(Type::hash))
            ^ hash::boolean(self.is_record)
            ^ hash::optional(self.name_in_record.as_deref())
    }

    /// `identity.hashCode`.
    pub fn identity(&self) -> u32 {
        let import = self.import.as_deref().unwrap_or("null");
        hash::string(&format!("{import}#{}", self.name))
    }
}

/// `toString`.
impl std::fmt::Display for Type {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.write_str(&self.name)?;
        if self.arguments.is_empty() {
            return Ok(());
        }
        let arguments: Vec<String> = self.arguments.iter().map(Type::to_string).collect();
        write!(f, "<{}>", arguments.join(", "))
    }
}

fn all_same(a: &[Type], b: &[Type]) -> bool {
    a.len() == b.len() && a.iter().zip(b).all(|(a, b)| a.is_same(b))
}

fn option_is_same(a: &Option<Module<Type>>, b: &Option<Module<Type>>) -> bool {
    match (a, b) {
        (Some(a), Some(b)) => a.ty.is_same(&b.ty),
        (None, None) => true,
        _ => false,
    }
}

impl Injected<Type> {
    fn is_same(&self, other: &Self) -> bool {
        self.ty.is_same(&other.ty)
            && self.instance_name == other.instance_name
            && self.param_name == other.param_name
            && self.is_factory_param == other.is_factory_param
            && self.is_positional == other.is_positional
            && self.is_required == other.is_required
    }

    fn hash(&self, has_required: bool) -> u32 {
        let required = has_required.then(|| hash::boolean(self.is_required));
        required.unwrap_or_default()
            ^ self.ty.hash()
            ^ hash::optional(self.instance_name.as_deref())
            ^ hash::string(&self.param_name)
            ^ hash::boolean(self.is_factory_param)
            ^ hash::boolean(self.is_positional)
    }
}

impl Dependency<Type> {
    /// `==`, as far as two registrations can differ after the checks for
    /// duplicates.
    pub fn is_same(&self, other: &Self) -> bool {
        self.ty.is_same(&other.ty)
            && self.implementation.is_same(&other.implementation)
            && self.kind == other.kind
            && self.dependencies.len() == other.dependencies.len()
            && (self.dependencies.iter().zip(&other.dependencies)).all(|(a, b)| a.is_same(b))
            && self.instance_name == other.instance_name
            && self.signals_ready == other.signals_ready
            && self.environments == other.environments
            && self.constructor == other.constructor
            && self.is_async == other.is_async
            && self.is_cached == other.is_cached
            && all_same(&self.depends_on, &other.depends_on)
            && self.pre_resolve == other.pre_resolve
            && self.scope == other.scope
            && self.order == other.order
            && option_is_same(&self.module, &other.module)
    }

    /// `identityHash`, from 2.6.1. [has_required]: from 2.11.1.
    pub fn identity(&self, has_required: bool) -> u32 {
        self.ty.identity()
            ^ self.implementation.identity()
            ^ hash::integer(self.kind as i64)
            ^ hash::optional(self.instance_name.as_deref())
            ^ hash::integer(self.order)
            ^ hash::optional(self.scope.as_deref())
            ^ hash::list(self.dependencies.iter().map(|d| d.hash(has_required)))
            ^ hash::list(self.depends_on.iter().map(Type::hash))
            ^ hash::list(self.environments.iter().map(|e| hash::string(e)))
    }
}

/// The public libraries of the SDK that export [name] of the library [uri], in
/// the order of `Resolver.libraries`. `dart:core` never counts.
fn sdk_libraries<'u>(uri: &'u str, name: &str) -> Vec<&'u str> {
    match (uri, name) {
        ("dart:core", _) => Vec::new(),
        ("dart:_internal", "BytesBuilder") => vec!["dart:io", "dart:typed_data"],
        ("dart:_internal", "HttpStatus") => vec!["dart:html", "dart:io"],
        ("dart:_internal", "DoubleLinkedQueueEntry") => vec!["dart:collection"],
        ("dart:_http", _) => vec!["dart:io"],
        ("dart:math", "Point" | "Rectangle") => vec!["dart:html", "dart:math"],
        ("dart:js_util", "NullRejectionException") => vec!["dart:js_interop", "dart:js_util"],
        _ if uri.starts_with("dart:_") => Vec::new(),
        _ => vec![uri],
    }
}

/// Finds the imports for the types of one library.
pub struct Importer<'i> {
    pub exporters: Exporters<'i>,
    pub root: &'i str,
    pub package: &'i str,
}

/// `replaceAll(RegExp(r'//.*|\s'), '')`: the first builder does this to all of
/// its output, which is JSON in one line.
fn strip(text: &str) -> Result<String> {
    if text.contains("//") {
        bail!("`{text}` has `//`, which injectable_generator reads as a comment");
    }
    if text.contains('\0') {
        bail!("`{}` is not a valid string", text.replace('\0', "\\0"));
    }
    let is_space = |c: char| c.is_whitespace() && c != '\u{85}' || c == '\u{feff}';
    // JSON has an escape sequence for control characters.
    let is_kept = |c: &char| c.is_ascii_control() || !is_space(*c);
    Ok(text.chars().filter(is_kept).collect())
}

fn strip_option(text: &Option<String>) -> Result<Option<String>> {
    text.as_deref().map(strip).transpose()
}

fn strip_all(texts: &[String]) -> Result<Vec<String>> {
    texts.iter().map(|t| strip(t)).collect()
}

/// `asset:` for a file of the package that is not in `lib`.
pub fn asset_uri(uri: &str, root: &str, package: &str) -> String {
    let path = uri.strip_prefix("file://").unwrap_or(uri);
    match path.strip_prefix(root) {
        Some(path) => format!("asset:{package}{path}"),
        None => uri.to_owned(),
    }
}

impl Importer<'_> {
    /// `resolveImports`.
    fn imports(&self, element: &Element) -> Vec<String> {
        let Element { library, name } = element;
        if name.starts_with('_') {
            return Vec::new();
        }
        let mut declaring = vec![library.as_str()];
        let mut out = Vec::new();
        if library.starts_with("dart:") {
            let public = sdk_libraries(library, name);
            out.extend(public.iter().map(|&l| l.to_owned()));
            declaring.extend(public);
        }
        let exporters = self.exporters.of(&declaring, name).into_iter();
        out.extend(exporters.map(|uri| asset_uri(uri, self.root, self.package)));
        out
    }

    pub fn ty(&self, ty: &TypeRef) -> Result<Type> {
        let imports = ty.element.as_ref().map(|e| self.imports(e));
        let mut imports = imports.unwrap_or_default().into_iter();
        Ok(Type {
            import: imports.next(),
            others: imports.collect(),
            name: strip(&ty.name)?,
            is_nullable: ty.is_nullable,
            arguments: self.all(&ty.arguments)?,
            is_record: ty.is_record,
            name_in_record: ty.name_in_record.clone(),
        })
    }

    pub fn all(&self, types: &[TypeRef]) -> Result<Vec<Type>> {
        types.iter().map(|t| self.ty(t)).collect()
    }

    pub fn dependency(&self, d: &Dependency<TypeRef>) -> Result<Dependency<Type>> {
        let injected = |i: &Injected<TypeRef>| {
            anyhow::Ok(Injected {
                ty: self.ty(&i.ty)?,
                instance_name: strip_option(&i.instance_name)?,
                param_name: i.param_name.clone(),
                is_factory_param: i.is_factory_param,
                is_positional: i.is_positional,
                is_required: i.is_required,
            })
        };
        let ty = self.ty(&d.ty)?;
        let dispose = match &d.dispose {
            None => None,
            Some(Dispose::Method(name)) => Some(Dispose::Method(name.clone())),
            Some(Dispose::Function {
                function,
                parameter,
            }) => {
                let parameter = self.ty(parameter)?;
                if !parameter.is_same(&ty) {
                    bail!(
                        "the dispose function for {ty} must have the same signature as FutureOr \
                         Function({ty} instance)"
                    );
                }
                Some(Dispose::Function {
                    function: self.ty(function)?,
                    parameter,
                })
            }
        };
        let module = d.module.as_ref().map(|m| {
            anyhow::Ok(Module {
                is_abstract: m.is_abstract,
                is_method: m.is_method,
                ty: self.ty(&m.ty)?,
                initializer: m.initializer.clone(),
            })
        });
        let post_construct = d.post_construct.as_ref().map(|p| {
            anyhow::Ok(PostConstruct {
                method: p.method.clone(),
                returns: self.ty(&p.returns)?,
            })
        });
        Ok(Dependency {
            is_cached: d.is_cached,
            ty,
            implementation: self.ty(&d.implementation)?,
            kind: d.kind,
            dependencies: d.dependencies.iter().map(injected).collect::<Result<_>>()?,
            instance_name: strip_option(&d.instance_name)?,
            signals_ready: d.signals_ready,
            environments: strip_all(&d.environments)?,
            constructor: d.constructor.clone(),
            post_construct: post_construct.transpose()?,
            is_async: d.is_async,
            depends_on: self.all(&d.depends_on)?,
            pre_resolve: d.pre_resolve,
            can_be_const: d.can_be_const,
            module: module.transpose()?,
            dispose,
            order: d.order,
            scope: strip_option(&d.scope)?,
        })
    }
}
