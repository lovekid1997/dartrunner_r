//! Reads the classes with `@RestApi`.

use anyhow::{Context, Result, bail};
use dartr_ast::ParameterKind;
use dartr_element::{
    Ctx, EId, ElementId, FormalParameterElement, InterfaceElement, MethodElement, TypeId, TypeKind,
};
use dartr_link::dump;
use dartr_typesystem::TypeExt;
use dartr_typesystem::type_algebra::MapSubstitution;
use drr_core::constants::{Value, class_of, peek, peek_string};
use drr_core::element::all_supertypes;
use drr_core::source::{Writes, source};

use crate::Config;
use crate::Version::*;
use crate::adapter::{self, Adapter};
use crate::literal;
use crate::types::Types;

/// In the order in which the generator looks for them.
const HTTP_METHODS: &[&str] = &[
    "GET", "POST", "DELETE", "PUT", "PATCH", "HEAD", "OPTIONS", "Method",
];

/// `TypeChecker.firstAnnotationOf` for the class [name] of `package:retrofit`.
fn find<'v>(ctx: &Ctx<'_>, annotations: &'v [Value], name: &str) -> Option<&'v Value> {
    annotations.iter().find(|a| is_retrofit(ctx, a, name))
}

/// Whether [value] is a [name] of `package:retrofit`, or a subclass of it.
pub fn is_retrofit(ctx: &Ctx<'_>, value: &Value, name: &str) -> bool {
    let is_wanted = |c: EId<InterfaceElement>| {
        ctx.element_name(c.raw()) == Some(name)
            && ctx
                .element_data(c.raw())
                .and_then(|d| d.library)
                .is_some_and(|l| dump::library_uri(ctx, l).starts_with("package:retrofit/"))
    };
    class_of(ctx, value)
        .is_some_and(|c| is_wanted(c) || all_supertypes(ctx, c).into_iter().any(is_wanted))
}

pub struct Parameter {
    pub name: String,
    pub ty: TypeId,
    pub kind: ParameterKind,
    pub default: Option<String>,
    annotations: Vec<Value>,
}

impl Parameter {
    fn read(
        types: Types<'_, '_, '_>,
        element: EId<FormalParameterElement>,
        substitution: &MapSubstitution,
    ) -> Result<Parameter> {
        let ctx = types.ctx;
        let name = ctx.element_name(element.raw()).unwrap_or_default();
        Ok(Parameter {
            name: name.to_owned(),
            ty: substitution.substitute_type(ctx, dump::formal_parameter_type(ctx, element)),
            kind: ctx.get(element).kind,
            default: default_value(ctx, element.raw(), types.writes)?,
            annotations: types
                .constants
                .annotations(element.raw())
                .with_context(|| format!("parameter {name}"))?,
        })
    }

    pub fn is_named(&self) -> bool {
        matches!(
            self.kind,
            ParameterKind::Named | ParameterKind::NamedRequired
        )
    }

    /// `ParameterElement.isOptional`.
    pub fn is_optional(&self) -> bool {
        matches!(self.kind, ParameterKind::Named | ParameterKind::Positional)
    }

    /// The first annotation of class [name] of `package:retrofit`.
    pub fn annotation(&self, ctx: &Ctx<'_>, name: &str) -> Option<&Value> {
        find(ctx, &self.annotations, name)
    }
}

/// `ParameterElement.defaultValueCode`.
fn default_value(ctx: &Ctx<'_>, element: ElementId, writes: Writes) -> Result<Option<String>> {
    let Some(initializer) = dump::constant_initializer2(ctx, element) else {
        return Ok(None);
    };
    let ast = ctx
        .store(initializer.fragment.store())
        .const_ast
        .try_get()
        .context("a default value has no syntax tree")?
        .ast();
    Ok(Some(source(ast, initializer.expression.0, writes)))
}

pub struct Method {
    pub name: String,
    pub returns: TypeId,
    pub is_future: bool,
    pub type_parameters: Vec<String>,
    pub parameters: Vec<Parameter>,
    /// `GET`, ... and the path.
    pub http_method: Option<String>,
    pub path: Option<String>,
    pub element: ElementId,
    pub annotations: Vec<Value>,
    pub adapter: Option<Adapter>,
    /// Without an implementation: only then there is a request.
    pub is_abstract: bool,
}

impl Method {
    /// The first annotation of class [name] of `package:retrofit`.
    pub fn annotation(&self, ctx: &Ctx<'_>, name: &str) -> Option<&Value> {
        find(ctx, &self.annotations, name)
    }

    /// All annotations of class [name] of `package:retrofit`.
    pub fn all<'m>(&'m self, ctx: &Ctx<'_>, name: &str) -> Vec<&'m Value> {
        self.annotations
            .iter()
            .filter(|a| is_retrofit(ctx, a, name))
            .collect()
    }

    /// The parameters with an annotation [name], and the annotation.
    pub fn annotated<'m>(&'m self, ctx: &Ctx<'_>, name: &str) -> Vec<(&'m Parameter, &'m Value)> {
        self.parameters
            .iter()
            .filter_map(|p| Some((p, p.annotation(ctx, name)?)))
            .collect()
    }

    /// `None` when the generator skips the method. [substitution]: the type
    /// arguments of a mixin. [class]: the `@RestApi`.
    fn read(
        types: Types<'_, '_, '_>,
        element: EId<MethodElement>,
        substitution: &MapSubstitution,
        class: &Value,
    ) -> Result<Option<Method>> {
        let ctx = types.ctx;
        let annotations = types.constants.annotations(element.raw())?;
        let http = HTTP_METHODS
            .iter()
            .find_map(|name| find(ctx, &annotations, name));
        let is_new = types.version >= V9_1_7;
        if http.is_none() && !is_new {
            return Ok(None);
        }
        let data = ctx.get(element);
        let returns = data.return_type.get().unwrap_or(TypeId::INVALID);
        let returns = substitution.substitute_type(ctx, returns);
        let is_future = types.is(returns, "dart:async", "Future");
        let is_abstract = dump::is_abstract(ctx, element.raw());
        let mut adapter = None;
        if is_new {
            let annotation = find(ctx, &annotations, "UseCallAdapter").unwrap_or(class);
            adapter = adapter::read(types, annotation, returns)?;
            if !is_abstract && adapter.is_none() {
                return Ok(None);
            }
            if is_abstract && http.is_none() {
                bail!("an abstract method needs an annotation such as @GET");
            }
        } else if !is_abstract || !(is_future || types.is(returns, "dart:async", "Stream")) {
            return Ok(None);
        }
        types.check(returns)?;
        let mut parameters = Vec::new();
        for &p in &data.formal_params {
            let parameter = Parameter::read(types, p, substitution)?;
            types
                .check(parameter.ty)
                .with_context(|| format!("parameter {}", parameter.name))?;
            parameters.push(parameter);
        }
        let text = |name| http.map(|http| peek_string(http, name)).transpose();
        let http_method = text("method")?.flatten();
        let path = text("path")?.flatten();
        Ok(Some(Method {
            name: ctx
                .element_name(element.raw())
                .unwrap_or_default()
                .to_owned(),
            returns,
            is_future,
            type_parameters: names(ctx, data.type_params.iter().map(|p| p.raw())),
            parameters,
            http_method,
            path,
            element: element.raw(),
            annotations,
            adapter,
            is_abstract,
        }))
    }
}

pub struct Constructor {
    pub name: String,
    pub parameters: Vec<Parameter>,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Parser {
    JsonSerializable,
    MapSerializable,
    DartJsonMapper,
    FlutterCompute,
    /// Since 10.2.1.
    DartMappable,
}

impl Parser {
    /// `_parseParser`: the option `parser` in `build.yaml`.
    pub fn from_option(name: &str) -> Option<Parser> {
        Some(match name.replace('_', "").to_lowercase().as_str() {
            "jsonserializable" => Parser::JsonSerializable,
            "mapserializable" => Parser::MapSerializable,
            "dartjsonmapper" => Parser::DartJsonMapper,
            "fluttercompute" => Parser::FlutterCompute,
            "dartmappable" => Parser::DartMappable,
            _ => return None,
        })
    }
}

pub struct RestApi {
    pub name: String,
    pub base_url: String,
    pub parser: Parser,
    /// `headers`, since 10.1.0: the names and the code of the values.
    pub headers: Vec<(String, String)>,
    /// The names of the type parameters.
    pub type_parameters: Vec<String>,
    /// The type parameters with their bounds.
    pub type_parameter_declarations: Vec<String>,
    /// Without factories and the default constructor.
    pub constructors: Vec<Constructor>,
    pub methods: Vec<Method>,
}

fn names(ctx: &Ctx<'_>, elements: impl Iterator<Item = ElementId>) -> Vec<String> {
    elements
        .map(|e| ctx.element_name(e).unwrap_or_default().to_owned())
        .collect()
}

impl RestApi {
    pub fn has_custom_options(&self, ctx: &Ctx<'_>) -> bool {
        self.methods
            .iter()
            .any(|m| !m.annotated(ctx, "DioOptions").is_empty())
    }

    pub fn read(
        types: Types<'_, '_, '_>,
        class: EId<InterfaceElement>,
        config: &Config,
    ) -> Result<RestApi> {
        let name = types.ctx.element_name(class.raw()).unwrap_or_default();
        Self::read_class(types, class, name.to_owned(), config)
            .with_context(|| format!("class {name}"))
    }

    fn read_class(
        types: Types<'_, '_, '_>,
        class: EId<InterfaceElement>,
        name: String,
        config: &Config,
    ) -> Result<RestApi> {
        let ctx = types.ctx;
        let annotations = types.constants.annotations(class.raw())?;
        let annotation = find(ctx, &annotations, "RestApi").context("@RestApi has no value")?;
        let parser = peek(annotation, "parser")
            .map(|p| peek_string(p, "_name"))
            .transpose()?
            .flatten();
        // An argument, also one that is the default, is before `build.yaml`.
        let is_named = (annotation.constructor_invocation())
            .is_some_and(|i| i.named_arguments.contains_key("parser"));
        let parser = parser.filter(|_| types.version < V10_3_2 || is_named);
        let parser = match parser.as_deref() {
            Some("MapSerializable") => Parser::MapSerializable,
            Some("DartJsonMapper") => Parser::DartJsonMapper,
            Some("FlutterCompute") => Parser::FlutterCompute,
            Some("DartMappable") if types.version >= V10_2_1 => Parser::DartMappable,
            Some(_) => Parser::JsonSerializable,
            None => config.parser.unwrap_or(Parser::JsonSerializable),
        };
        let mut headers = Vec::new();
        if types.version >= V10_1_0 {
            let values = peek(annotation, "headers").and_then(|v| v.to_map_value());
            for (key, value) in values.into_iter().flat_map(|v| v.iter()) {
                let key = key.to_string_value().unwrap_or("null").to_owned();
                headers.push((key, literal::header(types, value)?));
            }
        }

        let data = ctx.interface(class);
        let none = MapSubstitution::default();
        let mut constructors = Vec::new();
        for &c in &data.constructors {
            let name = match ctx.element_name(c.raw()) {
                None | Some("new") => "",
                Some(name) => name,
            };
            let parameters = &ctx.get(c).formal_params;
            let is_default = name.is_empty()
                && parameters.iter().all(|&p| {
                    matches!(
                        ctx.get(p).kind,
                        ParameterKind::Named | ParameterKind::Positional
                    )
                });
            if is_default || dump::is_factory(ctx, c.raw()) {
                continue;
            }
            let parameters = parameters
                .iter()
                .map(|&p| Parameter::read(types, p, &none))
                .collect::<Result<_>>()?;
            constructors.push(Constructor {
                name: name.to_owned(),
                parameters,
            });
        }

        let mut elements: Vec<_> = data.methods.iter().map(|&m| (m, none.clone())).collect();
        for &ty in data.mixins.get().map(|l| ctx.list(l)).unwrap_or_default() {
            let TypeKind::Interface { element, args, .. } = *ctx.ty(ty) else {
                continue;
            };
            let mixin = ctx.interface(element);
            let substitution = MapSubstitution::from_pairs(&mixin.type_params, ctx.list(args));
            elements.extend(mixin.methods.iter().map(|&m| (m, substitution.clone())));
        }
        let mut methods = Vec::new();
        for (element, substitution) in elements {
            let method =
                Method::read(types, element, &substitution, annotation).with_context(|| {
                    format!(
                        "method {}",
                        ctx.element_name(element.raw()).unwrap_or_default()
                    )
                })?;
            methods.extend(method);
        }
        Ok(RestApi {
            name,
            base_url: peek_string(annotation, "baseUrl")?.unwrap_or_default(),
            parser,
            headers,
            type_parameters: names(ctx, data.type_params.iter().map(|p| p.raw())),
            type_parameter_declarations: data
                .type_params
                .iter()
                .map(|&p| dartr_element::type_parameter_display_string(ctx, p))
                .collect(),
            constructors,
            methods,
        })
    }
}
