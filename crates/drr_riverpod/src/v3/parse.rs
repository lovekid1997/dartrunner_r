//! Ported from riverpod_analyzer_utils 1.0.0-dev.10 (`lib/src/nodes/`) and
//! `lib/src/parse_generator.dart` of riverpod_generator.

use std::rc::Rc;

use anyhow::{Context, Result, bail, ensure};
use dartr_ast::{
    Annotation as AnnotationNode, Ast, BlockClassBody, ClassDeclaration, Comment,
    ConstructorDeclaration, FormalParameterList, FunctionDeclaration, Id, ListLiteral,
    MethodDeclaration, NameWithTypeParameters, NamedArgument, NodeId, NodeList, NullLiteral,
    ParameterKind, PrefixedIdentifier, PropertyAccess, RegularFormalParameter, SimpleIdentifier,
    TypeParameterList,
};
use dartr_element::{EId, ElementId, ExecutableElement, InterfaceElement, Tag, TypeId, TypeKind};
use dartr_link::dump;
use dartr_resolver::element_metadata::element_annotations;
use dartr_syntax::TokenId;
use dartr_typesystem::TypeExt;
use drr_core::constants::{Constants, Value};
use drr_core::element::{all_supertypes, annotation_class, interface_of, is_named};
use drr_core::session::Library;
use drr_core::source::{Writes, source, to_source};

use super::source::hash;

use super::buffer::Code;
use crate::parse::Async;
use crate::{Options, Version, titled};

const URI: &str = "package:riverpod_annotation/src/riverpod_annotation.dart";

pub struct Parser<'c, 'a> {
    pub constants: &'c Constants<'a>,
    pub code: Code<'c, 'a>,
    pub library: &'c Library,
    pub options: &'c Options,
    pub version: Version,
    pub reads_all_comments: bool,
    /// Since analyzer 13, also named and optional parameters are nodes with
    /// their own comment.
    pub all_parameter_docs: bool,
    pub writes: Writes,
}

/// `GeneratorProviderDeclarationElement`: what other providers see.
pub struct Element {
    id: ElementId,
    pub name: String,
    /// `isFamily`.
    pub is_family: bool,
    /// `providerName`.
    pub provider_name: String,
    keep_alive: bool,
    dependencies: Option<Vec<Rc<Element>>>,
}

impl Element {
    /// `providerTypeName`.
    pub fn type_name(&self) -> String {
        format!("{}Provider", titled(&self.name))
    }
}

pub struct Parameter {
    pub name: String,
    pub kind: ParameterKind,
    /// `typeDisplayString`.
    pub ty: String,
    pub docs: String,
    /// The annotations, with a space at the end.
    pub metadata: String,
    /// The code of the default value.
    pub default: Option<String>,
}

impl Parameter {
    pub fn is_named(&self) -> bool {
        self.kind.is_named()
    }
}

pub struct Provider {
    pub element: Rc<Element>,
    pub is_class: bool,
    /// `isScoped`.
    pub is_scoped: bool,
    pub docs: String,
    pub metadata: String,
    pub hash: String,
    /// The code of `retry`.
    pub retry: String,
    /// The providers and the fields for `$allTransitiveDependencies`.
    pub transitive: Option<Vec<String>>,
    pub parameters: Vec<Parameter>,
    /// `genericsDefinition()`.
    pub generics_definition: String,
    /// The names of the type parameters.
    pub generics: Vec<String>,
    pub has_type_parameters: bool,
    pub kind: Async,
    pub created: String,
    pub value: String,
    pub exposed: String,
    pub value_type: TypeId,
    /// `buildMethod.isAbstract`.
    pub is_abstract: bool,
    /// Whether it has an annotation that is a `RiverpodPersist`.
    pub is_persisted: bool,
    /// With `@JsonPersist`.
    pub is_json: bool,
}

impl Provider {
    pub fn name(&self) -> &str {
        &self.element.name
    }

    pub fn keeps_alive(&self) -> bool {
        self.element.keep_alive
    }

    pub fn dependencies(&self) -> Option<&[Rc<Element>]> {
        self.element.dependencies.as_deref()
    }
}

/// Something in the unit that can be a provider.
struct Declaration<'n> {
    ast: &'n Ast,
    node: NodeId,
    element: ElementId,
    comment: Option<Id<Comment>>,
    metadata: NodeList<AnnotationNode>,
}

impl Parser<'_, '_> {
    /// The providers in the files with an annotation of the class [name].
    pub fn providers(&self, name: &str) -> Result<Vec<Provider>> {
        let ctx = &self.constants.ctx();
        let data = ctx.get(self.library.element);
        // `allElements` of source_gen 3.
        let elements = (data.classes.iter().map(|e| e.raw()))
            .chain(data.enums.iter().map(|e| e.raw()))
            .chain(data.extensions.iter().map(|e| e.raw()))
            .chain(data.extension_types.iter().map(|e| e.raw()))
            .chain(data.getters.iter().map(|e| e.raw()))
            .chain(data.mixins.iter().map(|e| e.raw()))
            .chain(data.setters.iter().map(|e| e.raw()))
            .chain(data.top_level_functions.iter().map(|e| e.raw()))
            .chain(data.top_level_variables.iter().map(|e| e.raw()))
            .chain(data.type_aliases.iter().map(|e| e.raw()));
        let mut units: Vec<usize> = Vec::new();
        for element in elements {
            let annotations = element_annotations(ctx, element, None);
            let mut classes = annotations.iter().filter_map(|a| annotation_class(ctx, a));
            if !classes.any(|c| is_annotation(ctx, c, name)) {
                continue;
            }
            let unit = drr_core::element::unit_of(ctx, self.library.element, element);
            if !units.contains(&unit) {
                units.push(unit);
            }
        }
        if self.version < Version::V4_0_0 {
            // Only the file of the first one.
            units.truncate(1);
        }
        let mut out = Vec::new();
        for unit in units {
            let unit = &self.library.units[unit];
            let ast = &unit.ast;
            for &member in ast.list(ast[unit.unit].declarations) {
                if let Some(node) = ast.cast::<FunctionDeclaration>(member) {
                    let function = &ast[node];
                    let name = ast.tokens.lexeme(function.name);
                    let mut functions = data.top_level_functions.iter().map(|e| e.raw());
                    let element = functions.find(|&e| ctx.element_name(e) == Some(name));
                    let Some(element) = element.filter(|_| function.property_keyword.is_none())
                    else {
                        let has_provider = ast.list(function.metadata).iter().any(|&a| {
                            let name = to_source(ast, ast[a].name);
                            matches!(name.rsplit('.').next(), Some("riverpod" | "Riverpod"))
                        });
                        ensure!(!has_provider, "@riverpod is not for getters and setters");
                        continue;
                    };
                    let declaration = Declaration {
                        ast,
                        node: node.into(),
                        element,
                        comment: function.documentation_comment,
                        metadata: function.metadata,
                    };
                    let provider = self.function(&declaration, node);
                    out.extend(provider.with_context(|| format!("function {name}"))?);
                } else if let Some(node) = ast.cast::<ClassDeclaration>(member) {
                    let class = &ast[node];
                    let part = ast.cast::<NameWithTypeParameters>(class.name_part);
                    let Some(part) = part else {
                        // It has a constructor in its header.
                        continue;
                    };
                    let name = ast.tokens.lexeme(ast[part].type_name);
                    let mut classes = data.classes.iter().map(|e| e.raw());
                    let element = classes.find(|&e| ctx.element_name(e) == Some(name));
                    let declaration = Declaration {
                        ast,
                        node: node.into(),
                        element: element.with_context(|| format!("no class {name}"))?,
                        comment: class.documentation_comment,
                        metadata: class.metadata,
                    };
                    let types = ast[part].type_parameters;
                    let provider = self.class(&declaration, node, types);
                    out.extend(provider.with_context(|| format!("class {name}"))?);
                }
            }
        }
        Ok(out)
    }

    /// The index of the first `@Riverpod`.
    fn annotation_index(&self, element: ElementId) -> Option<usize> {
        let ctx = &self.constants.ctx();
        let annotations = element_annotations(ctx, element, None);
        annotations.iter().position(|a| {
            annotation_class(ctx, a).is_some_and(|c| is_annotation(ctx, c, "Riverpod"))
        })
    }

    fn function(
        &self,
        declaration: &Declaration<'_>,
        node: Id<FunctionDeclaration>,
    ) -> Result<Option<Provider>> {
        let ast = declaration.ast;
        let Some(annotation) = self.annotation_index(declaration.element) else {
            return Ok(None);
        };
        let function = &ast[node];
        let expression = &ast[function.function_expression];
        let executable: EId<ExecutableElement> =
            declaration.element.cast().context("not a function")?;
        let mut provider = self.provider(
            declaration,
            annotation,
            executable,
            expression.type_parameters,
            expression.parameters.context("no parameters")?,
        )?;
        if !provider.parameters.is_empty() {
            // `ref`
            provider.parameters.remove(0);
        }
        provider.is_scoped |= function.external_keyword.is_some();
        Ok(Some(provider))
    }

    fn class(
        &self,
        declaration: &Declaration<'_>,
        node: Id<ClassDeclaration>,
        types: Option<Id<TypeParameterList>>,
    ) -> Result<Option<Provider>> {
        let ast = declaration.ast;
        let Some(annotation) = self.annotation_index(declaration.element) else {
            return Ok(None);
        };
        let class = &ast[node];
        ensure!(
            class.abstract_keyword.is_none(),
            "Classes annotated with @riverpod cannot be abstract."
        );
        let body = ast.cast::<BlockClassBody>(class.body);
        let members = body.map(|b| ast.list(ast[b].members)).unwrap_or_default();
        let constructors = members.iter().filter_map(|&m| ast.cast(m));
        let constructors: Vec<Id<ConstructorDeclaration>> = constructors.collect();
        let default = constructors.iter().find(|&&c| ast[c].name.is_none());
        match default {
            None => ensure!(
                constructors.is_empty(),
                "Classes annotated with @riverpod must have a default constructor."
            ),
            Some(&default) => {
                let parameters = ast.list(ast[ast[default].parameters].parameters);
                let is_required = |&p: &_| kind_of(ast, p).is_none_or(|k| k.is_required());
                ensure!(
                    !parameters.iter().any(is_required),
                    "The default constructor of classes annotated with @riverpod cannot have \
                     required parameters."
                );
            }
        }
        let interface: EId<InterfaceElement> = declaration.element.cast().context("not a class")?;
        let methods = members.iter().filter_map(|&m| ast.cast(m));
        let is_build = |m: &Id<MethodDeclaration>| ast.tokens.lexeme(ast[*m].name) == "build";
        let build = { methods }.find(is_build);
        let (Some(build), Some(executable)) = (build, self.build_method(interface)) else {
            bail!(
                "No \"build\" method found. Classes annotated with @riverpod must define a method \
                 named \"build\"."
            );
        };
        let parameters = ast[build].parameters.context("`build` is a getter")?;
        let mut provider = self.provider(declaration, annotation, executable, types, parameters)?;
        provider.is_class = true;
        provider.is_abstract = dump::is_abstract(&self.constants.ctx(), executable.raw());
        provider.is_scoped |= provider.is_abstract;
        Ok(Some(provider))
    }

    fn build_method(&self, class: EId<InterfaceElement>) -> Option<EId<ExecutableElement>> {
        let ctx = self.constants.ctx();
        let mut methods = ctx.interface(class).methods.iter().map(|m| m.raw());
        methods
            .find(|&m| ctx.element_name(m) == Some("build"))?
            .cast()
    }

    fn provider(
        &self,
        declaration: &Declaration<'_>,
        annotation: usize,
        executable: EId<ExecutableElement>,
        types: Option<Id<TypeParameterList>>,
        parameters: Id<FormalParameterList>,
    ) -> Result<Provider> {
        let Declaration {
            ast,
            node,
            element,
            comment,
            metadata,
        } = *declaration;
        let ctx = &self.constants.ctx();
        let own = self
            .element(element, &mut Vec::new())?
            .context("no provider")?;
        let annotation = *ast
            .list(metadata)
            .get(annotation)
            .context("no annotation")?;
        let named = |name: &str| {
            let arguments = ast[annotation]
                .arguments
                .map(|a| ast.list(ast[a].arguments));
            let mut named = arguments.unwrap_or_default().iter();
            named.find_map(|&argument| {
                let named = ast.cast::<NamedArgument>(argument)?;
                let is_it = ast.tokens.lexeme(ast[named].name) == name;
                is_it.then(|| NodeId::from(ast[named].argument_expression))
            })
        };
        let retry = match named("retry") {
            None => "null".to_owned(),
            Some(node) => {
                let is_symbol = ast.is::<SimpleIdentifier>(node)
                    || (self.version >= Version::V4_0_0
                        && (ast.is::<PrefixedIdentifier>(node) || ast.is::<PropertyAccess>(node)));
                ensure!(is_symbol, "The \"retry\" argument must be a variable.");
                to_source(ast, node)
            }
        };
        let mut has_list = false;
        if let Some(node) = named("dependencies") {
            has_list = !ast.is::<NullLiteral>(node);
            self.check_dependencies(ast, node, &own)?;
        }
        ensure!(
            has_list == own.dependencies.is_some(),
            "Only list literals (using []) as supported."
        );
        let transitive = own.dependencies.as_deref().map(transitive_dependencies);

        let mut annotations = Vec::new();
        let mut is_persisted = false;
        let mut is_json = false;
        let sources = self.constants.annotation_sources(element);
        for (i, a) in element_annotations(ctx, element, None).iter().enumerate() {
            let class = annotation_class(ctx, a);
            if let Some(class) = class {
                is_json |= is_annotation(ctx, class, "JsonPersist");
                is_persisted |= is_annotation(ctx, class, "RiverpodPersist")
                    || (all_supertypes(ctx, class).iter())
                        .any(|&c| is_annotation(ctx, c, "RiverpodPersist"));
                if is_annotation(ctx, class, "Riverpod") {
                    continue;
                }
            }
            let is_do_not_store = a.element.is_some_and(|e| {
                let library = ctx.element_data(e).and_then(|d| d.library);
                ctx.element_name(e) == Some("doNotStore")
                    && library
                        .is_some_and(|l| dump::library_uri(ctx, l) == "package:meta/meta.dart")
            });
            if is_do_not_store {
                continue;
            }
            let value = self.constants.annotation(element, i)?;
            annotations.push(format!(
                "@{}",
                self.code.constant(&value, sources.get(i), false)?
            ));
        }

        let generics = types.map(|t| ast.list(ast[t].type_parameters).iter());
        let generics = generics.into_iter().flatten();
        let generics = generics.map(|&t| ast.tokens.lexeme(ast[t].name).to_owned());
        let elements = &ctx.executable(executable).formal_params;
        let nodes = ast.list(ast[parameters].parameters);
        ensure!(nodes.len() == elements.len(), "parameters without elements");
        let mut parsed = Vec::new();
        for (i, (&node, &element)) in nodes.iter().zip(elements).enumerate() {
            let is_ref = i == 0 && element_is_function(executable);
            parsed.push(self.parameter(ast, node, element, is_ref)?);
        }

        let returned = dump::return_type(ctx, executable);
        let kind = self.kind(returned);
        let argument = match ctx.ty(returned) {
            TypeKind::Interface { args, .. } if kind != Async::No => {
                Some(ctx.list(*args).first().copied().unwrap_or(TypeId::DYNAMIC))
            }
            _ => None,
        };
        let value_type = argument.unwrap_or(returned);
        let value = self.code.ty(value_type)?;
        let created = match kind {
            Async::Future => self.code.ty(ctx.tp.future_or_type(ctx, value_type))?,
            Async::No | Async::Stream => self.code.ty(returned)?,
        };
        let exposed = match kind {
            Async::No => created.clone(),
            Async::Future | Async::Stream => format!("{}<{value}>", self.code.async_value()?),
        };
        Ok(Provider {
            is_class: false,
            is_scoped: own.dependencies.is_some(),
            element: own,
            docs: docs(ast, comment),
            metadata: annotations.join(" "),
            hash: hash(ast, node, self.writes),
            retry,
            transitive,
            parameters: parsed,
            generics_definition: types
                .map(|t| source(ast, t, self.writes))
                .unwrap_or_default(),
            generics: generics.collect(),
            has_type_parameters: types.is_some(),
            kind,
            created,
            value,
            exposed,
            value_type,
            is_abstract: false,
            is_persisted,
            is_json,
        })
    }

    fn parameter(
        &self,
        ast: &Ast,
        node: Id<dartr_ast::FormalParameter>,
        element: EId<dartr_element::FormalParameterElement>,
        is_ref: bool,
    ) -> Result<Parameter> {
        let ctx = &self.constants.ctx();
        let simple = ast.cast::<RegularFormalParameter>(node);
        let simple = simple.filter(|&p| ast[p].function_typed_suffix.is_none());
        let Some(simple) = simple else {
            // Nobody asks for the type of `ref`.
            ensure!(
                is_ref,
                "Only parameters of the form \"Type name\" are supported"
            );
            return Ok(Parameter {
                name: "ref".to_owned(),
                kind: ParameterKind::Required,
                ty: String::new(),
                docs: String::new(),
                metadata: String::new(),
                default: None,
            });
        };
        let p = &ast[simple];
        let name = p.name.context("a parameter has no name")?;
        let ty = match p.type_ {
            _ if is_ref => String::new(),
            None => "dynamic".to_owned(),
            Some(_) => self.code.ty(dump::formal_parameter_type(ctx, element))?,
        };
        let sources = ast.list(p.metadata).iter();
        let sources = sources.map(|&a| source(ast, a, self.writes));
        let mut metadata = sources.collect::<Vec<_>>().join(" ");
        if !metadata.is_empty() {
            metadata.push(' ');
        }
        let mut default = None;
        if let Some(clause) = p.default_clause {
            let value = self.constants.value_of(element.raw());
            let text = to_source(ast, ast[clause].value);
            let value = value.with_context(|| format!("cannot evaluate `{text}`"))?;
            let source = self.constants.source_of(element.raw());
            default = Some(self.code.constant(&value, source.as_ref(), true)?);
        }
        let docs = if p.kind == ParameterKind::Required || self.all_parameter_docs {
            docs(ast, p.documentation_comment)
        } else {
            let begin = (ast.list(p.metadata).first().map(|&a| ast[a].at_sign))
                .or(p.required_keyword)
                .or(p.covariant_keyword)
                .or(p.const_final_or_var_keyword)
                .or(p.type_.map(|t| ast.begin_token(t)))
                .unwrap_or(name);
            // `beginToken.precedingComments` of a node with no comment of its
            // own. Since analyzer 12, that token can be a doc comment, with
            // nothing before it.
            let doc = p
                .documentation_comment
                .map(|c| ast.token_list(ast[c].tokens));
            let doc = doc.and_then(|t| t.first().copied());
            let comments: Vec<TokenId> = ast.tokens.comments(begin).collect();
            if !self.reads_all_comments && doc.is_some_and(|d| comments.contains(&d)) {
                String::new()
            } else {
                lines(ast, comments.into_iter())
            }
        };
        Ok(Parameter {
            name: ast.tokens.lexeme(name).to_owned(),
            kind: p.kind,
            ty,
            docs,
            metadata,
            default,
        })
    }

    /// `SupportedCreatedType.from`.
    fn kind(&self, ty: TypeId) -> Async {
        let ctx = &self.constants.ctx();
        let alias = match ctx.ty(ty) {
            TypeKind::Interface { alias, .. } => *alias,
            _ => None,
        };
        if alias.is_some_and(|a| is_named(ctx, ctx.alias(a).element.raw(), URI, "Raw")) {
            Async::No
        } else if ctx.is_dart_async_future(ty) || ctx.is_dart_async_future_or(ty) {
            Async::Future
        } else if ctx.is_dart_async_stream(ty) {
            Async::Stream
        } else {
            Async::No
        }
    }

    /// `providerDependencyList`: only names in a list.
    fn check_dependencies(&self, ast: &Ast, node: NodeId, own: &Element) -> Result<()> {
        if ast.is::<NullLiteral>(node) {
            return Ok(());
        }
        let list = ast.cast::<ListLiteral>(node);
        let list = list.context("Only list literals (using []) as supported.")?;
        let found = own.dependencies.as_deref().unwrap_or_default();
        for &item in ast.list(ast[list].elements) {
            // A class can have a prefix, a function cannot.
            let (name, has_prefix) = if let Some(name) = ast.cast::<SimpleIdentifier>(item) {
                (ast[name].token, false)
            } else if let Some(name) = ast.cast::<PrefixedIdentifier>(item)
                && self.version >= Version::V4_0_4
            {
                (ast[ast[name].identifier].token, true)
            } else {
                bail!("Only elements annotated with @riverpod are supported.");
            };
            let name = ast.tokens.lexeme(name);
            let is_it =
                |d: &Rc<Element>| d.name == name && !(has_prefix && d.id.tag() != Tag::Class);
            ensure!(
                found.iter().any(is_it),
                "Only elements annotated with @riverpod are supported. (`{name}`)"
            );
        }
        Ok(())
    }

    /// `RiverpodAnnotationElement` and the element with it.
    fn element(
        &self,
        element: ElementId,
        parents: &mut Vec<ElementId>,
    ) -> Result<Option<Rc<Element>>> {
        let ctx = &self.constants.ctx();
        let Some(index) = self.annotation_index(element) else {
            return Ok(None);
        };
        if parents.contains(&element) {
            bail!("the dependencies of a provider have a cycle");
        }
        parents.push(element);
        let value = self.constants.annotation(element, index)?;
        let keep_alive = value.get_field("keepAlive").and_then(Value::to_bool_value);
        let name = ctx.element_name(element).unwrap_or_default().to_owned();
        let own_name = value.get_field("name").and_then(Value::to_string_value);
        let list = value
            .get_field("dependencies")
            .and_then(Value::to_list_value);
        let mut dependencies = None;
        if let Some(list) = list {
            let mut all: Vec<Rc<Element>> = Vec::new();
            for value in list {
                let function = value.to_function_value().map(|f| f.raw());
                let class = || Some(interface_of(ctx, value.to_type_value()?)?.raw());
                let dependency = match function.or_else(class) {
                    Some(dependency) => self.element(dependency, parents)?,
                    None => None,
                };
                let dependency = dependency.context(
                    "Unsupported dependency. Only functions and classes annotated by @riverpod \
                     are supported.",
                )?;
                if all.iter().all(|d| d.id != dependency.id) {
                    all.push(dependency);
                }
            }
            dependencies = Some(all);
        }
        parents.pop();
        let is_family = if let Some(class) = element.cast::<InterfaceElement>() {
            let build = self.build_method(class);
            let build = build.context("No \"build\" method found.")?;
            !ctx.executable(build).formal_params.is_empty()
                || !ctx.interface(class).type_params.is_empty()
        } else {
            let function: EId<ExecutableElement> = element.cast().context("not a function")?;
            ctx.executable(function).formal_params.len() > 1
                || !ctx.executable(function).type_params.is_empty()
        };
        let provider_name = match own_name {
            Some(name) => name.to_owned(),
            None => self.options.provider_name_v3(&name, is_family)?,
        };
        Ok(Some(Rc::new(Element {
            id: element,
            name,
            is_family,
            provider_name,
            keep_alive: keep_alive.unwrap_or(false),
            dependencies,
        })))
    }
}

/// Whether [class] is the class [name] of riverpod_annotation.
fn is_annotation(ctx: &dartr_element::Ctx<'_>, class: EId<InterfaceElement>, name: &str) -> bool {
    let library = ctx.element_data(class.raw()).and_then(|d| d.library);
    ctx.element_name(class.raw()) == Some(name)
        && library
            .is_some_and(|l| dump::library_uri(ctx, l).starts_with("package:riverpod_annotation/"))
}

fn element_is_function(element: EId<ExecutableElement>) -> bool {
    element.raw().tag() == Tag::TopLevelFunction
}

fn kind_of(ast: &Ast, node: Id<dartr_ast::FormalParameter>) -> Option<ParameterKind> {
    if let Some(p) = ast.cast::<RegularFormalParameter>(node) {
        return Some(ast[p].kind);
    }
    if let Some(p) = ast.cast::<dartr_ast::FieldFormalParameter>(node) {
        return Some(ast[p].kind);
    }
    let p = ast.cast::<dartr_ast::SuperFormalParameter>(node)?;
    Some(ast[p].kind)
}

/// `_computeAllTransitiveDependencies`.
fn transitive_dependencies(dependencies: &[Rc<Element>]) -> Vec<String> {
    /// Like the original, not only the first time for each provider.
    fn collect<'e>(element: &'e Element, out: &mut Vec<&'e Element>) {
        for dependency in element.dependencies.as_deref().unwrap_or_default() {
            if out.iter().all(|e| e.id != dependency.id) {
                out.push(dependency);
            }
            collect(dependency, out);
        }
    }
    let mut out = Vec::new();
    let mut seen: Vec<ElementId> = Vec::new();
    let mut is_new = |id: ElementId| {
        let is_new = !seen.contains(&id);
        if is_new {
            seen.push(id);
        }
        is_new
    };
    for dependency in dependencies {
        if !is_new(dependency.id) {
            continue;
        }
        out.push(dependency.provider_name.clone());
        let mut transitive = Vec::new();
        collect(dependency, &mut transitive);
        for (index, element) in transitive.into_iter().enumerate() {
            if is_new(element.id) {
                let name = dependency.type_name();
                out.push(format!("{name}.$allTransitiveDependencies{index}"));
            }
        }
    }
    out
}

fn lines(ast: &Ast, tokens: impl Iterator<Item = TokenId>) -> String {
    let lines = tokens.map(|t| format!("{}\n", ast.tokens.lexeme(t)));
    lines.collect()
}

/// `ParameterDoc.doc` of an `AnnotatedNode`: from the first line of the doc
/// comment, all comments that follow.
fn docs(ast: &Ast, comment: Option<Id<Comment>>) -> String {
    let tokens = comment.map(|c| ast.token_list(ast[c].tokens));
    let first = tokens.and_then(|t| t.first().copied());
    let next = |&token: &TokenId| {
        let next = ast.tokens.next(token);
        (next != TokenId::NONE).then_some(next)
    };
    lines(ast, std::iter::successors(first, next))
}
