//! `lib/models/`: what the first builder finds in a library.

use serde::{Deserialize, Serialize};

/// An element, to find the libraries that export it.
#[derive(Clone, Debug, PartialEq, Eq, Serialize, Deserialize)]
pub struct Element {
    /// The path of its library, or the URI of a library of the SDK.
    pub library: String,
    pub name: String,
}

/// `ImportableType`, before the libraries that export it are known.
#[derive(Clone, Debug, Default, PartialEq, Eq, Serialize, Deserialize)]
pub struct TypeRef {
    pub name: String,
    pub element: Option<Element>,
    pub is_nullable: bool,
    pub arguments: Vec<TypeRef>,
    pub is_record: bool,
    pub name_in_record: Option<String>,
}

/// `InjectedDependency`.
#[derive(Clone, Debug, Serialize, Deserialize)]
pub struct Injected<T> {
    pub ty: T,
    pub instance_name: Option<String>,
    pub param_name: String,
    pub is_factory_param: bool,
    pub is_positional: bool,
    /// Always false before 2.11.1.
    pub is_required: bool,
}

/// `ModuleConfig`.
#[derive(Clone, Debug, Serialize, Deserialize)]
pub struct Module<T> {
    pub is_abstract: bool,
    pub is_method: bool,
    pub ty: T,
    pub initializer: String,
}

/// `DisposeFunctionConfig`.
#[derive(Clone, Debug, Serialize, Deserialize)]
pub enum Dispose<T> {
    /// A method of the instance.
    Method(String),
    Function {
        function: T,
        /// The type of its only parameter: that of the instance.
        parameter: T,
    },
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, Serialize, Deserialize)]
pub enum Kind {
    Factory,
    Singleton,
    LazySingleton,
}

/// `DependencyConfig`.
#[derive(Clone, Debug, Serialize, Deserialize)]
pub struct Dependency<T> {
    pub ty: T,
    pub implementation: T,
    pub kind: Kind,
    pub dependencies: Vec<Injected<T>>,
    pub instance_name: Option<String>,
    pub signals_ready: Option<bool>,
    pub environments: Vec<String>,
    pub constructor: String,
    pub post_construct: Option<PostConstruct<T>>,
    pub is_async: bool,
    pub depends_on: Vec<T>,
    pub pre_resolve: bool,
    pub can_be_const: bool,
    pub module: Option<Module<T>>,
    pub dispose: Option<Dispose<T>>,
    pub order: i64,
    pub scope: Option<String>,
    pub is_cached: bool,
}

#[derive(Clone, Debug, Serialize, Deserialize)]
pub struct PostConstruct<T> {
    pub method: String,
    /// What it returns, without `Future`.
    pub returns: T,
}

/// `ExternalModuleConfig`.
#[derive(Clone, Debug, Serialize, Deserialize)]
pub struct External<T> {
    pub module: T,
    pub scope: Option<String>,
}

/// An `InjectableInit` annotation.
#[derive(Clone, Debug, Serialize, Deserialize)]
pub struct Init {
    pub folders: Vec<String>,
    pub uses_null_safety: bool,
    pub is_micro_package: bool,
    pub uses_constructor_callback: bool,
    pub throws_on_missing: bool,
    pub prefers_relative_imports: bool,
    pub includes_micro_packages: bool,
    pub root_folder: Option<String>,
    pub name: String,
    pub is_extension: bool,
    pub ignored_types: Vec<TypeRef>,
    pub ignored_packages: Vec<String>,
    pub before: Vec<External<TypeRef>>,
    pub after: Vec<External<TypeRef>>,
    /// The path of the file with the annotation.
    pub file: String,
    /// The language version of that file.
    pub language: (u32, u32),
    /// `generateForEnvironments`, or nothing for all.
    pub environments: Vec<Option<String>>,
    pub has_accessors: bool,
    pub allows_multiple: bool,
}

/// What a library has for the config files.
#[derive(Clone, Debug, Default, Serialize, Deserialize)]
pub struct Summary {
    pub dependencies: Vec<Dependency<TypeRef>>,
    pub inits: Vec<Init>,
}
