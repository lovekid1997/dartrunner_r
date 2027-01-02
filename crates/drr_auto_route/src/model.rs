//! `lib/src/models/`: what the first builder finds in a library.

pub use drr_core::importer::Element;
use serde::{Deserialize, Serialize};

/// `ResolvedType`. [element] stands for its import.
#[derive(Clone, Debug, PartialEq, Eq, Serialize, Deserialize)]
pub struct Type<E> {
    pub name: String,
    pub element: Option<E>,
    pub is_nullable: bool,
    pub arguments: Vec<Type<E>>,
    pub is_record: bool,
    pub name_in_record: Option<String>,
}

/// Where the value of a parameter comes from.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Serialize, Deserialize)]
pub enum Source {
    Arguments,
    Path,
    /// `PathParam.inherit`.
    InheritedPath,
    Query,
    Fragment,
}

/// `ParamConfig`.
#[derive(Clone, Debug, Serialize, Deserialize)]
pub struct Parameter<E> {
    pub ty: Type<E>,
    pub name: String,
    /// `paramName`: the name in the URL.
    pub alias: String,
    pub is_positional: bool,
    pub is_optional: bool,
    /// Named, with `required`.
    pub is_required: bool,
    pub source: Source,
    pub default: Option<String>,
    /// For a `FunctionParamConfig`.
    pub function: Option<Function<E>>,
}

#[derive(Clone, Debug, Serialize, Deserialize)]
pub struct Function<E> {
    pub returns: Type<E>,
    pub parameters: Vec<Parameter<E>>,
}

/// `RouteConfig`.
#[derive(Clone, Debug, Serialize, Deserialize)]
pub struct Route<E> {
    pub name: Option<String>,
    pub class: String,
    pub page: Type<E>,
    pub parameters: Vec<Parameter<E>>,
    pub is_wrapped: bool,
    pub is_const: bool,
    pub is_deferred: Option<bool>,
}

/// `RouterConfig`.
#[derive(Clone, Debug, Serialize, Deserialize)]
pub struct Router {
    /// `replaceInRouteName`.
    pub replace: Option<String>,
    pub is_deferred: bool,
    pub is_part: bool,
    pub folders: Vec<String>,
    pub has_equality: bool,
    /// The language version of the library.
    pub language: (u32, u32),
}

/// What a library has for the `.gr.dart` files.
#[derive(Clone, Debug, Default, Serialize, Deserialize)]
pub struct Summary {
    pub routes: Vec<Route<Element>>,
    pub router: Option<Router>,
}

impl<E> Type<E> {
    pub fn map<F>(&self, f: &dyn Fn(&E) -> Option<F>) -> Type<F> {
        Type {
            name: self.name.clone(),
            element: self.element.as_ref().and_then(f),
            is_nullable: self.is_nullable,
            arguments: self.arguments.iter().map(|a| a.map(f)).collect(),
            is_record: self.is_record,
            name_in_record: self.name_in_record.clone(),
        }
    }
}

impl<E> Parameter<E> {
    fn map<F>(&self, f: &dyn Fn(&E) -> Option<F>) -> Parameter<F> {
        Parameter {
            ty: self.ty.map(f),
            name: self.name.clone(),
            alias: self.alias.clone(),
            is_positional: self.is_positional,
            is_optional: self.is_optional,
            is_required: self.is_required,
            source: self.source,
            default: self.default.clone(),
            function: self.function.as_ref().map(|function| Function {
                returns: function.returns.map(f),
                parameters: function.parameters.iter().map(|p| p.map(f)).collect(),
            }),
        }
    }

    /// Whether the argument cannot come from a URL.
    pub fn is_unparsable(&self) -> bool {
        (self.is_required || self.is_positional) && !self.is_in_path() && !self.is_in_query()
    }

    pub fn is_in_path(&self) -> bool {
        matches!(self.source, Source::Path | Source::InheritedPath)
    }

    pub fn is_in_query(&self) -> bool {
        self.source == Source::Query
    }
}

impl<E> Route<E> {
    pub fn map<F>(&self, f: &dyn Fn(&E) -> Option<F>) -> Route<F> {
        Route {
            name: self.name.clone(),
            class: self.class.clone(),
            page: self.page.map(f),
            parameters: self.parameters.iter().map(|p| p.map(f)).collect(),
            is_wrapped: self.is_wrapped,
            is_const: self.is_const,
            is_deferred: self.is_deferred,
        }
    }
}
