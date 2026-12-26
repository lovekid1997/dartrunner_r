//! Reads the annotated functions and classes of a library. Ported from
//! riverpod_analyzer_utils 0.5.8: `riverpod_ast/generator_provider_declaration.dart`,
//! `riverpod_ast/riverpod_annotation.dart` and `riverpod_element.dart`.
//!
//! The original also reads `ref.watch(...)` and other calls in all bodies. That
//! is for lints and does not change the output.

use anyhow::{Context, Result, bail};
use dartr_ast::{
    Annotation as AnnotationNode, Ast, BlockClassBody, ClassDeclaration, Comment, FunctionBody,
    FunctionDeclaration, FunctionDeclarationStatement, Id, ListLiteral, MethodDeclaration,
    MethodInvocation, NameWithTypeParameters, NamedArgument, NodeId, NodeList, ParameterKind,
    PrefixedIdentifier, SimpleIdentifier, TypeAnnotation, VariableDeclaration,
};
use dartr_ast_builder::ParsedUnit;
use dartr_element::{
    Ctx, DirectiveUri, EId, ElementId, ExecutableElement, FormalParameterElement, InterfaceElement,
    LibraryElement, TypeId, TypeKind,
};
use dartr_link::dump;
use dartr_resolver::element_metadata::element_annotations;
use dartr_typesystem::TypeExt;
use drr_core::constants::{Constants, Value};
use drr_core::element::{
    annotation_class, default_value_code, display, exported, interface_of, is_named,
    top_level_elements,
};
use drr_core::session::Library;
use drr_core::source::{to_source, to_source_of};
use sha1::{Digest, Sha1};

use crate::{Behavior, Version};

const UNSUPPORTED_DEPENDENCY: &str =
    "Unsupported dependency. Only functions and classes annotated by @riverpod are supported.";
const URI: &str = "package:riverpod_annotation/src/riverpod_annotation.dart";

pub struct Provider {
    pub is_class: bool,
    pub name: String,
    pub is_external: bool,
    pub docs: String,
    pub hash: String,
    pub keep_alive: bool,
    pub dependencies: Option<Vec<Dependency>>,
    /// Without the `ref` of a function.
    pub parameters: Vec<Parameter>,
    pub created: Created,
}

/// Another provider that `@Riverpod(dependencies: ...)` names.
#[derive(Clone)]
pub struct Dependency {
    element: ElementId,
    pub name: String,
    pub is_family: bool,
}

pub struct Parameter {
    pub name: String,
    pub ty: String,
    pub kind: ParameterKind,
    pub default: Option<String>,
}

#[derive(Clone, Copy, PartialEq)]
pub enum Async {
    No,
    Future,
    Stream,
}

/// What the function or the `build` method returns.
pub struct Created {
    pub kind: Async,
    /// `createdTypeDisplayString`.
    pub created: String,
    /// `valueTypeDisplayString`.
    pub value: String,
    /// `exposedTypeDisplayString`.
    pub exposed: String,
}

/// All providers of [library], in source order.
pub fn providers(
    constants: &Constants<'_>,
    library: &Library,
    behavior: Behavior,
) -> Result<Vec<Provider>> {
    let ctx = &constants.ctx();
    let elements = top_level_elements(ctx, library.element);
    let mut any = false;
    for &element in &elements {
        any |= annotation_index(constants, element)?.is_some();
    }
    for unit in &library.units {
        let ast = &unit.ast;
        let children = ast.list(ast[unit.unit].declarations).iter();
        for child in children.flat_map(|&d| ast.children(d)) {
            if let Some(annotation) = ast.cast::<AnnotationNode>(child)
                && ast[annotation].arguments.is_some()
                && to_source(ast, ast[annotation].name) == "riverpod"
            {
                bail!("@riverpod has no arguments: use @Riverpod(...)");
            }
        }
    }
    if !any {
        return Ok(Vec::new());
    }
    let parser = Parser {
        constants,
        ctx,
        behavior,
    };
    let has_async_value = has_async_value(ctx, library.element);
    let mut out = Vec::new();
    for unit in &library.units {
        let ast = &unit.ast;
        check_functions(ctx, library.element, ast, unit.unit.into())?;
        for &member in ast.list(ast[unit.unit].declarations) {
            let named = |name: &str| {
                let is_wanted = |e: &ElementId| ctx.element_name(*e) == Some(name);
                elements.iter().copied().find(is_wanted)
            };
            let provider = if let Some(function) = ast.cast::<FunctionDeclaration>(member) {
                let name = ast.tokens.lexeme(ast[function].name);
                let Some(element) = named(name) else {
                    continue;
                };
                parser
                    .function(unit, function, element)
                    .with_context(|| format!("function {name}"))?
            } else if let Some(class) = ast.cast::<ClassDeclaration>(member) {
                let part = ast
                    .cast::<NameWithTypeParameters>(ast[class].name_part)
                    .context("primary constructors are not supported")?;
                let name = ast.tokens.lexeme(ast[part].type_name);
                let element = named(name).with_context(|| format!("no class {name}"))?;
                parser
                    .class(unit, class, element)
                    .with_context(|| format!("class {name}"))?
            } else {
                None
            };
            if let Some(provider) = &provider
                && provider.created.kind != Async::No
                && !has_async_value
            {
                bail!(
                    "No AsyncValue accessible in the library. Did you forget to import Riverpod?"
                );
            }
            out.extend(provider);
        }
    }
    Ok(out)
}

/// The index of the first `@Riverpod` of [element]. Fails when an annotation
/// before it is not a valid constant.
fn annotation_index(constants: &Constants<'_>, element: ElementId) -> Result<Option<usize>> {
    let ctx = &constants.ctx();
    for (i, annotation) in element_annotations(ctx, element, None).iter().enumerate() {
        constants.annotation(element, i)?;
        if annotation_class(ctx, annotation)
            .is_some_and(|c| is_named(ctx, c.raw(), URI, "Riverpod"))
        {
            return Ok(Some(i));
        }
    }
    Ok(None)
}

/// Whether [library] imports the class [name] of riverpod.
fn imports(ctx: &Ctx<'_>, library: EId<LibraryElement>, name: &str) -> bool {
    let fragment = ctx.fragment(ctx.get(library).first_fragment());
    fragment.library_imports.iter().any(|import| {
        let DirectiveUri::Library { library, .. } = &import.directive.uri else {
            return false;
        };
        let element = exported(ctx, *library, name);
        let library = element.and_then(|e| ctx.element_data(e)?.library);
        library.is_some_and(|l| dump::library_uri(ctx, l).starts_with("package:riverpod/"))
    })
}

/// `findAsyncValue`: whether a library that [library] imports exports the
/// class of riverpod.
fn has_async_value(ctx: &Ctx<'_>, library: EId<LibraryElement>) -> bool {
    imports(ctx, library, "AsyncValue")
}

struct Parser<'c, 'a> {
    constants: &'c Constants<'a>,
    ctx: &'c Ctx<'c>,
    behavior: Behavior,
}

/// `RiverpodAnnotationElement`.
struct Annotation {
    keep_alive: bool,
    dependencies: Option<Vec<Dependency>>,
}

impl Parser<'_, '_> {
    fn function(
        &self,
        unit: &ParsedUnit,
        node: Id<FunctionDeclaration>,
        element: ElementId,
    ) -> Result<Option<Provider>> {
        let ast = &unit.ast;
        let function = &ast[node];
        if ast[function.function_expression].parameters.is_none() {
            // The original has no output for a getter.
            return Ok(None);
        }
        let Some(annotation) = self.annotation(ast, function.metadata, element)? else {
            return Ok(None);
        };
        let executable: EId<ExecutableElement> = element.cast().context("not a function")?;
        let mut parameters = self.parameters(executable)?;
        if !parameters.is_empty() {
            parameters.remove(0);
        }
        Ok(Some(Provider {
            is_class: false,
            name: ast.tokens.lexeme(function.name).to_owned(),
            is_external: function.external_keyword.is_some(),
            docs: self.docs(ast, function.documentation_comment, element),
            hash: hash(ast, node, self.behavior.old_for),
            keep_alive: annotation.keep_alive,
            dependencies: annotation.dependencies,
            parameters,
            created: self.created(ast, function.return_type, executable, true)?,
        }))
    }

    fn class(
        &self,
        unit: &ParsedUnit,
        node: Id<ClassDeclaration>,
        element: ElementId,
    ) -> Result<Option<Provider>> {
        let ast = &unit.ast;
        let class = &ast[node];
        let Some(annotation) = self.annotation(ast, class.metadata, element)? else {
            return Ok(None);
        };
        let interface: EId<InterfaceElement> = element.cast().context("not a class")?;
        let body = ast.cast::<BlockClassBody>(class.body);
        let members = body.map(|b| ast.list(ast[b].members)).unwrap_or_default();
        let methods = members.iter().filter_map(|&m| ast.cast(m));
        let methods: Vec<Id<MethodDeclaration>> = methods.collect();
        let is_build = |m: &Id<MethodDeclaration>| ast.tokens.lexeme(ast[*m].name) == "build";
        let build = methods.into_iter().find(is_build);
        let element_of_build = self.build_method(interface);
        let (Some(build), Some(executable)) = (build, element_of_build) else {
            bail!(
                "No \"build\" method found. Classes annotated with @riverpod must define a method \
                 named \"build\"."
            );
        };
        if self.behavior.version >= Version::V2_3_10 {
            if class.abstract_keyword.is_some() {
                bail!("`@riverpod` can only be used on concrete classes.");
            }
            self.check_constructor(interface)?;
        }
        let name = self.ctx.element_name(element).unwrap_or_default();
        Ok(Some(Provider {
            is_class: true,
            name: name.to_owned(),
            is_external: false,
            docs: self.docs(ast, class.documentation_comment, element),
            hash: hash(ast, node, self.behavior.old_for),
            keep_alive: annotation.keep_alive,
            dependencies: annotation.dependencies,
            parameters: self.parameters(executable)?,
            created: self.created(ast, ast[build].return_type, executable, false)?,
        }))
    }

    /// `validateClassBasedProvider`.
    fn check_constructor(&self, class: EId<InterfaceElement>) -> Result<()> {
        let constructors = &self.ctx.interface(class).constructors;
        let is_default = |name: Option<&str>| matches!(name, None | Some("" | "new"));
        let default = (constructors.iter().copied())
            .find(|c| is_default(self.ctx.element_name(c.raw())))
            .context("The class must have a default constructor.")?;
        let executable: EId<ExecutableElement> =
            default.raw().cast().context("not a constructor")?;
        let parameters = &self.ctx.executable(executable).formal_params;
        if parameters
            .iter()
            .any(|&p| self.ctx.get(p).kind.is_required())
        {
            bail!("The default constructor must have not have required parameters.");
        }
        Ok(())
    }

    fn build_method(&self, class: EId<InterfaceElement>) -> Option<EId<ExecutableElement>> {
        let is_build = |e: &ElementId| self.ctx.element_name(*e) == Some("build");
        let methods = self.ctx.interface(class).methods.iter();
        methods.map(|m| m.raw()).find(is_build)?.cast()
    }

    /// `RiverpodAnnotation._parse`.
    fn annotation(
        &self,
        ast: &Ast,
        metadata: NodeList<AnnotationNode>,
        element: ElementId,
    ) -> Result<Option<Annotation>> {
        let Some(index) = annotation_index(self.constants, element)? else {
            return Ok(None);
        };
        let node = *ast.list(metadata).get(index).context("no annotation")?;
        let mut names = None;
        let arguments = ast[node].arguments.map(|a| ast.list(ast[a].arguments));
        for &argument in arguments.unwrap_or_default() {
            if let Some(named) = ast.cast::<NamedArgument>(argument)
                && ast.tokens.lexeme(ast[named].name) == "dependencies"
            {
                names = Some(self.dependency_names(ast, ast[named].argument_expression.into())?);
            }
        }
        let annotation = self.annotation_element(element, &mut Vec::new())?;
        let dependencies = annotation.iter().flat_map(|a| &a.dependencies);
        let found: Vec<&str> = dependencies.flatten().map(|d| d.name.as_str()).collect();
        // A constant or a typedef with another name is not a provider, and an
        // unknown name has no value.
        if let Some(names) = names
            && let Some(name) = (names.iter()).find(|n| !found.contains(&n.as_str()))
        {
            bail!("{UNSUPPORTED_DEPENDENCY} (`{name}`)");
        }
        // Or they have the same name.
        let library = self.ctx.element_data(element).and_then(|d| d.library);
        let library = self.ctx.get(library.context("no library")?);
        let aliases = (library.top_level_variables.iter().map(|e| e.raw()))
            .chain(library.type_aliases.iter().map(|e| e.raw()));
        for alias in aliases {
            let name = self.ctx.element_name(alias).unwrap_or_default();
            if found.contains(&name) {
                bail!("{UNSUPPORTED_DEPENDENCY} (`{name}`)");
            }
        }
        Ok(annotation)
    }

    /// `_parseDependencies`, which only accepts names in a list.
    fn dependency_names(&self, ast: &Ast, node: NodeId) -> Result<Vec<String>> {
        let Some(list) = ast.cast::<ListLiteral>(node) else {
            bail!("@Riverpod(dependencies: <...>) only support list literals (using []).");
        };
        let name = |&item| {
            let name = ast.cast::<SimpleIdentifier>(item).context(
                "Only elements annotated with @riverpod are supported as \"dependencies\".",
            )?;
            Ok(ast.tokens.lexeme(ast[name].token).to_owned())
        };
        ast.list(ast[list].elements).iter().map(name).collect()
    }

    /// `RiverpodAnnotationElement.parse`. [parents]: the providers that depend
    /// on this one.
    fn annotation_element(
        &self,
        element: ElementId,
        parents: &mut Vec<ElementId>,
    ) -> Result<Option<Annotation>> {
        let Some(index) = annotation_index(self.constants, element)? else {
            return Ok(None);
        };
        if parents.last() == Some(&element) {
            // The original runs out of stack here, and goes on without them.
            return Ok(Some(Annotation {
                keep_alive: false,
                dependencies: None,
            }));
        }
        if parents.contains(&element) {
            bail!("the dependencies of a provider have a cycle");
        }
        parents.push(element);
        let value = self.constants.annotation(element, index)?;
        let keep_alive = value.get_field("keepAlive").and_then(Value::to_bool_value);
        let list = value
            .get_field("dependencies")
            .and_then(Value::to_list_value);
        let mut dependencies = None;
        if let Some(list) = list {
            let mut all: Vec<Dependency> = Vec::new();
            for value in list {
                let dependency = self.dependency(value, parents)?;
                if all.iter().all(|d| d.element != dependency.element) {
                    all.push(dependency);
                }
            }
            dependencies = Some(all);
        }
        parents.pop();
        Ok(Some(Annotation {
            keep_alive: keep_alive.unwrap_or(false),
            dependencies,
        }))
    }

    /// `_parseDependency`.
    fn dependency(&self, value: &Value, parents: &mut Vec<ElementId>) -> Result<Dependency> {
        let ctx = self.ctx;
        let of_function = value.to_function_value().map(|f| (f.raw(), Some(f), 1));
        let of_class = || {
            let class = interface_of(ctx, value.to_type_value()?)?;
            Some((class.raw(), self.build_method(class), 0))
        };
        if let Some((element, build, own)) = of_function.or_else(of_class)
            && self.annotation_element(element, parents)?.is_some()
        {
            let build = build.context("No \"build\" method found in a dependency.")?;
            return Ok(Dependency {
                element,
                name: ctx.element_name(element).unwrap_or_default().to_owned(),
                is_family: ctx.executable(build).formal_params.len() > own,
            });
        }
        bail!(UNSUPPORTED_DEPENDENCY)
    }

    /// Analyzers before 5.13 have no `InvalidType`.
    fn display(&self, ty: TypeId) -> String {
        let text = display(self.ctx, ty);
        match self.behavior.has_invalid_type {
            true => text,
            false => text.replace("InvalidType", "dynamic"),
        }
    }

    fn parameters(&self, executable: EId<ExecutableElement>) -> Result<Vec<Parameter>> {
        let ctx = self.ctx;
        let parameters = &ctx.executable(executable).formal_params;
        let parameter = |&p: &EId<FormalParameterElement>| {
            Ok(Parameter {
                name: ctx.element_name(p.raw()).unwrap_or_default().to_owned(),
                ty: self.display(dump::formal_parameter_type(ctx, p)),
                kind: ctx.get(p).kind,
                default: default_value_code(ctx, p, self.behavior.old_for)?,
            })
        };
        parameters.iter().map(parameter).collect()
    }

    /// `providerDocFor`.
    fn docs(&self, ast: &Ast, comment: Option<Id<Comment>>, element: ElementId) -> String {
        let name = self.ctx.element_name(element).unwrap_or_default();
        let Some(comment) = comment else {
            return format!("/// See also [{name}].");
        };
        let tokens = ast.token_list(ast[comment].tokens).iter();
        let lines: Vec<&str> = tokens.map(|&t| ast.tokens.lexeme(t)).collect();
        let lines = lines.join("\n").replace("\r\n", "\n");
        format!("{lines}\n///\n/// Copied from [{name}].")
    }

    fn kind(&self, ty: TypeId) -> Async {
        let ctx = self.ctx;
        let alias = match ctx.ty(ty) {
            TypeKind::Interface { alias, .. } => *alias,
            TypeKind::Function(f) => f.alias,
            _ => None,
        };
        let is_raw = alias.is_some_and(|a| is_named(ctx, ctx.alias(a).element.raw(), URI, "Raw"));
        if is_raw {
            Async::No
        } else if ctx.is_dart_async_future(ty) || ctx.is_dart_async_future_or(ty) {
            Async::Future
        } else if ctx.is_dart_async_stream(ty) {
            Async::Stream
        } else {
            Async::No
        }
    }

    /// `_computeExposedType` and `_getValueType`.
    fn created(
        &self,
        ast: &Ast,
        node: Option<Id<TypeAnnotation>>,
        executable: EId<ExecutableElement>,
        is_function: bool,
    ) -> Result<Created> {
        let ctx = self.ctx;
        let ty = dump::return_type(ctx, executable);
        let kind = self.kind(ty);
        if self.behavior.version < Version::V2_3_5 {
            // Types, not code. The generator then writes `FutureOr` only for
            // functions.
            let (kind, ty) = match node {
                Some(_) => (kind, ty),
                // Also when `build` overrides one with a type.
                None => (Async::No, TypeId::DYNAMIC),
            };
            let created = self.display(ty);
            let value = match ctx.ty(ty) {
                TypeKind::Interface { args, .. } if kind != Async::No => {
                    let argument = ctx.list(*args).first().copied();
                    self.display(argument.context("no type argument")?)
                }
                _ => created.clone(),
            };
            return Ok(Created {
                kind,
                exposed: if kind == Async::No {
                    created.clone()
                } else {
                    format!("AsyncValue<{value}>")
                },
                created: if kind == Async::Future && is_function {
                    format!("FutureOr<{value}>")
                } else {
                    created
                },
                value,
            });
        }
        let object = "Object?".to_owned();
        let Some(node) = node else {
            return Ok(Created {
                kind: Async::No,
                created: object.clone(),
                value: object.clone(),
                exposed: object,
            });
        };
        let source = to_source(ast, node);
        if kind == Async::No {
            return Ok(Created {
                kind,
                created: source.clone(),
                value: source.clone(),
                exposed: source,
            });
        }
        let is_known = ["Future", "FutureOr", "Stream"].iter().any(|name| {
            source == *name
                || source
                    .strip_prefix(name)
                    .is_some_and(|s| s.starts_with('<'))
        });
        if !is_known {
            bail!(
                "Returning a typedef of type Future/FutureOr/Stream is not supported\nThe code \
                 that triggered this error is: {source}"
            );
        }
        let named = ast
            .cast::<dartr_ast::NamedType>(node)
            .context("not a named type")?;
        let argument = (ast[named].type_arguments)
            .and_then(|a| ast.list(ast[a].arguments).first().copied())
            .map(|a| to_source(ast, a));
        let value = argument.clone().unwrap_or(object);
        Ok(Created {
            kind,
            created: if kind == Async::Future
                && (is_function || self.behavior.build_returns_future_or)
            {
                format!("FutureOr<{value}>")
            } else {
                source
            },
            value,
            exposed: match argument {
                None => "AsyncValue".to_owned(),
                Some(argument) => format!("AsyncValue<{argument}>"),
            },
        })
    }
}

/// The original also reads functions inside of functions, for code that then
/// does not compile, and fails for setters. It fails for some providers that are
/// written by hand.
fn check_functions(
    ctx: &Ctx<'_>,
    library: EId<LibraryElement>,
    ast: &Ast,
    unit: NodeId,
) -> Result<()> {
    // The names in bodies are not linked: there, each one can be of riverpod.
    let is_provider = |name: &str, in_body: bool| {
        name.ends_with("Provider") && (in_body || imports(ctx, library, name))
    };
    let is_annotated = |function: &FunctionDeclaration| {
        ast.list(function.metadata).iter().any(|&a| {
            let name = to_source(ast, ast[a].name);
            matches!(name.rsplit('.').next(), Some("riverpod" | "Riverpod"))
        })
    };
    // With whether it is in the body of a function.
    let mut todo: Vec<(NodeId, bool)> = vec![(unit, false)];
    while let Some((node, in_body)) = todo.pop() {
        if let Some(statement) = ast.cast::<FunctionDeclarationStatement>(node)
            && is_annotated(&ast[ast[statement].function_declaration])
        {
            bail!("@riverpod for a function in a function is not supported");
        }
        if let Some(variable) = ast.cast::<VariableDeclaration>(node)
            && let Some(value) = ast[variable].initializer
            && let Some(call) = ast.cast::<MethodInvocation>(value)
            && let Some(target) = ast[call].target
            && !ast.is::<SimpleIdentifier>(target)
            && !ast.is::<PrefixedIdentifier>(target)
        {
            let name = to_source(ast, ast[call].method_name);
            let target = to_source(ast, target);
            let mut names = target.split(['(', ')', '.']);
            if ["family", "autoDispose"].contains(&name.as_str())
                && names.any(|n| is_provider(n, in_body))
            {
                bail!("the original fails for the provider `{target}.{name}`");
            }
        }
        if let Some(function) = ast.cast::<FunctionDeclaration>(node)
            && let Some(keyword) = ast[function].property_keyword
            && ast.tokens.lexeme(keyword) == "set"
            && is_annotated(&ast[function])
        {
            bail!("@riverpod is not for setters");
        }
        let in_body = in_body || ast.is::<FunctionBody>(node);
        todo.extend(ast.children(node).into_iter().map(|c| (c, in_body)));
    }
    Ok(())
}

/// `computeProviderHash`.
pub fn hash(ast: &Ast, node: impl Into<NodeId>, old_for: bool) -> String {
    let digest = Sha1::digest(to_source_of(ast, node, old_for).as_bytes());
    digest.iter().map(|b| format!("{b:02x}")).collect()
}
