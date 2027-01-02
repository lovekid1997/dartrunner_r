//! `lib/src/resolvers/`: the routes and the router of a library.

use anyhow::{Context, Result, bail, ensure};
use dartr_ast::to_source::to_source;
use dartr_element::{
    Ctx, DirectiveUri, EId, ElementId, ExecutableElement, FnParam, FormalParameterElement,
    InterfaceElement, LibraryElement, TypeId, TypeKind,
};
use dartr_link::dump;
use dartr_typesystem::TypeExt;
use drr_core::constants::{Constants, Value, class_of, peek};
use drr_core::element::{
    annotated_classes, annotations, check_annotations, default_value_code, default_value_source,
    display, has_question, is_named, top_level_elements,
};
use drr_core::generator::Input;
use drr_core::source::Writes;

use crate::Version;
use crate::model::*;

const PACKAGE: &str = "auto_route";
const FILE: &str = "src/common/auto_route_annotations.dart";

/// `validPathParamTypes`.
const PATH_TYPES: [&str; 6] = ["String", "int", "double", "num", "bool", "dynamic"];

pub struct Resolver<'r, 'a> {
    pub constants: &'r Constants<'a>,
    pub version: Version,
    pub writes: Writes,
    /// Before analyzer 6.5.0.
    pub is_old_analyzer: bool,
}

fn name_of(ctx: &Ctx<'_>, e: ElementId) -> String {
    ctx.element_name(e).unwrap_or_default().to_owned()
}

fn string(value: &Value, field: &str) -> Option<String> {
    value.get_field(field)?.to_string_value().map(str::to_owned)
}

fn boolean(value: &Value, field: &str) -> Option<bool> {
    peek(value, field)?.to_bool_value()
}

impl Resolver<'_, '_> {
    fn ctx(&self) -> Ctx<'_> {
        self.constants.ctx()
    }

    /// Everything that the library has for the `.gr.dart` files.
    pub fn summary(&self, input: &Input<'_, '_>) -> Result<Summary> {
        let library = input.library.element;
        Ok(Summary {
            routes: self.routes(library)?,
            router: self.router(library)?,
        })
    }

    /// `hasAnyTopLevelAnnotations`: only the name counts, so `@routePage` or
    /// one with a prefix is not enough.
    fn has_annotation(&self, library: EId<LibraryElement>, name: &str) -> bool {
        let ctx = self.ctx();
        let elements = top_level_elements(&ctx, library);
        let all = elements.iter().flat_map(|&e| annotations(&ctx, e));
        { all }.any(|a| to_source(a.ast, a.ast[a.node].name) == name)
    }

    /// The elements that `annotatedWith` finds, which are all classes.
    fn annotated(
        &self,
        library: EId<LibraryElement>,
        name: &str,
    ) -> Result<Vec<(EId<InterfaceElement>, Value)>> {
        if !self.has_annotation(library, name) {
            return Ok(Vec::new());
        }
        check_annotations(self.constants, library, &[name])?;
        let ctx = self.ctx();
        let classes = annotated_classes(&ctx, library, PACKAGE, FILE, name)?;
        let value = |class: EId<InterfaceElement>| {
            let found = self.annotation(class.raw(), name, false)?;
            Ok((class, found.context("an annotation without a value")?))
        };
        classes.into_iter().map(value).collect()
    }

    /// `firstAnnotationOf`, or `firstAnnotationOfExact`.
    fn annotation(&self, element: ElementId, name: &str, is_exact: bool) -> Result<Option<Value>> {
        let ctx = self.ctx();
        let uri = format!("package:{PACKAGE}/{FILE}");
        for (i, annotation) in annotations(&ctx, element).iter().enumerate() {
            let value =
                (annotation.element).and_then(|_| self.constants.annotation(element, i).ok());
            let Some(value) = value else {
                bail!(
                    "cannot resolve an annotation of `{}`",
                    name_of(&ctx, element)
                );
            };
            let is_wanted = if is_exact {
                class_of(&ctx, &value).is_some_and(|c| is_named(&ctx, c.raw(), &uri, name))
            } else {
                drr_core::constants::is_instance(&ctx, &value, &uri, name)
            };
            if is_wanted {
                return Ok(Some(value));
            }
        }
        Ok(None)
    }

    // ---- RoutePage ----

    fn routes(&self, library: EId<LibraryElement>) -> Result<Vec<Route<Element>>> {
        let ctx = self.ctx();
        let route = |(class, annotation): &(EId<InterfaceElement>, Value)| {
            let route = self.route(*class, annotation);
            route.with_context(|| format!("class `{}`", name_of(&ctx, class.raw())))
        };
        self.annotated(library, "RoutePage")?
            .iter()
            .map(route)
            .collect()
    }

    /// `RouteConfigResolver.resolve`.
    fn route(&self, class: EId<InterfaceElement>, annotation: &Value) -> Result<Route<Element>> {
        let ctx = self.ctx();
        let page = dump::this_type(&ctx, class);
        let supertypes = ctx.element_all_supertypes(class).iter();
        let constructor = ctx.interface(class).constructors.iter().find(|c| {
            let name = ctx.element_name(c.raw()).unwrap_or_default();
            name.is_empty() || name == "new"
        });
        let constructor = constructor
            .context("route pages must have an unnamed constructor")?
            .raw();
        let executable = constructor
            .cast::<ExecutableElement>()
            .context("a constructor")?;
        let found = &ctx.executable(executable).formal_params;
        let type_of = |p: EId<FormalParameterElement>| dump::formal_parameter_type(&ctx, p);
        let is_const = dump::is_const(&ctx, constructor)
            && matches!(found.as_slice(), [only] if self.display(type_of(*only)) == "Key");
        let mut parameters = Vec::new();
        if !is_const {
            for &parameter in found {
                let name = || format!("parameter `{}`", name_of(&ctx, parameter.raw()));
                parameters.push(self.parameter(parameter).with_context(name)?);
            }
        }
        let fragments = parameters.iter().filter(|p| p.source == Source::Fragment);
        ensure!(
            fragments.count() <= 1,
            "only one parameter can be annotated with @urlFragment"
        );
        for parameter in parameters.iter().filter(|p| p.is_in_path()) {
            ensure!(
                PATH_TYPES.contains(&parameter.ty.name.as_str()),
                "parameter `{}` must be of a type that can be parsed from a path: {}",
                parameter.name,
                PATH_TYPES.join(", ")
            );
        }
        Ok(Route {
            name: peek(annotation, "name")
                .and_then(Value::to_string_value)
                .map(str::to_owned),
            class: self.display(page),
            page: self.ty(page),
            parameters,
            is_wrapped: { supertypes }.any(|&t| self.display(t) == "AutoRouteWrapper"),
            is_const,
            is_deferred: boolean(annotation, "deferredLoading"),
        })
    }

    /// `RouteParameterResolver.resolve`.
    fn parameter(&self, parameter: EId<FormalParameterElement>) -> Result<Parameter<Element>> {
        let ctx = self.ctx();
        let element = parameter.raw();
        let kind = ctx.get(parameter).kind;
        let declared = dump::formal_parameter_type(&ctx, parameter);
        let default = if self.is_old_analyzer {
            default_value_code(&ctx, parameter, true)?
        } else {
            default_value_source(&ctx, parameter, self.writes)?
        };
        let name = name_of(&ctx, element);
        let mut out = Parameter {
            ty: self.ty(declared),
            alias: name.clone(),
            name,
            is_positional: kind.is_positional(),
            is_optional: !kind.is_required(),
            is_required: kind.is_required() && !kind.is_positional(),
            source: Source::Arguments,
            default,
            function: None,
        };
        out.function = self.function(declared)?;
        if out.function.is_some() {
            return Ok(out);
        }
        out.name = self.public_name(&out.name);
        out.alias = out.name.clone();
        let path = self.annotation(element, "PathParam", true)?;
        let query = self.annotation(element, "QueryParam", true)?;
        let fragment = self.annotation(element, "UrlFragment", true)?;
        ensure!(
            [&path, &query, &fragment]
                .iter()
                .filter(|a| a.is_some())
                .count()
                <= 1,
            "it can only be annotated with one of @PathParam, @QueryParam or @urlFragment"
        );
        let can_be_absent = out.ty.is_nullable || out.default.is_some();
        if let Some(path) = path {
            let inherited = path.get_field("_inherited").and_then(Value::to_bool_value);
            out.source = if inherited == Some(true) {
                Source::InheritedPath
            } else {
                Source::Path
            };
            out.alias = string(&path, "name").unwrap_or(out.alias);
        } else if let Some(query) = query {
            ensure!(
                can_be_absent,
                "a query parameter must be nullable or have a default value"
            );
            out.source = Source::Query;
            out.alias = string(&query, "name").unwrap_or(out.alias);
        } else if fragment.is_some() {
            ensure!(
                out.ty.name == "String",
                "a URL fragment must be of type String"
            );
            ensure!(
                can_be_absent,
                "a URL fragment must be nullable or have a default value"
            );
            out.source = Source::Fragment;
        }
        Ok(out)
    }

    /// `_resolveFunctionType`, for a function type without an alias.
    fn function(&self, ty: TypeId) -> Result<Option<Function<Element>>> {
        let ctx = self.ctx();
        let TypeKind::Function(function) = ctx.ty(ty) else {
            return Ok(None);
        };
        if ctx.type_alias(ty).is_some() {
            return Ok(None);
        }
        let parameter = |p: &FnParam| {
            let name = p
                .name
                .map(|n| ctx.name_str(n).to_owned())
                .unwrap_or_default();
            let function = self.function(p.ty)?;
            let name = if function.is_some() {
                name
            } else {
                self.public_name(&name)
            };
            Ok(Parameter {
                ty: self.ty(p.ty),
                alias: name.clone(),
                name,
                is_positional: p.kind.is_positional(),
                is_optional: !p.kind.is_required(),
                is_required: p.kind.is_required() && !p.kind.is_positional(),
                source: Source::Arguments,
                default: None,
                function,
            })
        };
        let parameters = ctx.list(function.params).iter().map(parameter);
        Ok(Some(Function {
            returns: self.ty(function.ret),
            parameters: parameters.collect::<Result<_>>()?,
        }))
    }

    /// Before 10.3.0, the first `_` is removed wherever it is.
    fn public_name(&self, name: &str) -> String {
        if self.version < Version::V10_3_0 {
            return name.replacen('_', "", 1);
        }
        name.strip_prefix('_').unwrap_or(name).to_owned()
    }

    // ---- types ----

    /// `nameWithoutSuffix`.
    fn display(&self, ty: TypeId) -> String {
        let text = display(&self.ctx(), ty);
        text.strip_suffix('?').unwrap_or(&text).to_owned()
    }

    fn element(&self, element: ElementId) -> Option<Element> {
        let ctx = self.ctx();
        let library = ctx.element_data(element)?.library?;
        let uri = dump::library_uri(&ctx, library);
        let library = if uri.starts_with("dart:") {
            uri.to_owned()
        } else {
            let fragment = ctx.fragment(ctx.get(library).first_fragment());
            fragment.source.path.to_string()
        };
        let name = name_of(&ctx, element);
        Some(Element { library, name })
    }

    /// `DartType.element`: its name, and where to import it from.
    fn element_of(&self, ty: TypeId) -> Option<(String, Option<Element>)> {
        let ctx = self.ctx();
        match *ctx.ty(ty) {
            TypeKind::Interface { element, .. } => {
                Some((name_of(&ctx, element.raw()), self.element(element.raw())))
            }
            // No library exports these.
            TypeKind::TypeParameter { param, .. } => Some((name_of(&ctx, param.raw()), None)),
            TypeKind::Dynamic => Some(("dynamic".to_owned(), None)),
            TypeKind::Never(_) => Some(("Never".to_owned(), None)),
            _ => None,
        }
    }

    /// `TypeResolver.resolveType`.
    fn ty(&self, ty: TypeId) -> Type<Element> {
        let ctx = self.ctx();
        let alias = ctx.type_alias(ty).map(|a| ctx.alias(a));
        let is_record = alias.is_none() && matches!(ctx.ty(ty), TypeKind::Record { .. });
        let found = match &alias {
            Some(alias) => {
                let element = alias.element.raw();
                Some((name_of(&ctx, element), self.element(element)))
            }
            None => self.element_of(ty),
        };
        let (name, element) = found.unwrap_or_else(|| (self.display(ty), None));
        Type {
            name,
            element,
            is_nullable: has_question(&ctx, ty),
            arguments: match alias {
                Some(alias) => ctx.list(alias.args).iter().map(|&t| self.ty(t)).collect(),
                None => self.arguments(ty),
            },
            is_record,
            name_in_record: None,
        }
    }

    /// `_resolveTypeArguments`. Here, the original does not look at aliases, and
    /// a function is `void`.
    fn arguments(&self, ty: TypeId) -> Vec<Type<Element>> {
        let ctx = self.ctx();
        let argument = |ty: TypeId, name_in_record: Option<String>, is_record: bool| {
            let (name, element) = self.element_of(ty).unwrap_or(("void".to_owned(), None));
            Type {
                name,
                element,
                is_nullable: has_question(&ctx, ty),
                arguments: self.arguments(ty),
                is_record,
                name_in_record,
            }
        };
        match ctx.ty(ty) {
            TypeKind::Record {
                positional, named, ..
            } => {
                let positional = ctx
                    .list(*positional)
                    .iter()
                    .map(|&t| argument(t, None, false));
                let named = ctx.list(*named).iter();
                let named =
                    named.map(|f| argument(f.ty, Some(ctx.name_str(f.name).to_owned()), false));
                positional.chain(named).collect()
            }
            TypeKind::Interface { .. } => { ctx.type_arguments(ty).iter() }
                .map(|&t| match ctx.ty(t) {
                    TypeKind::TypeParameter { .. } => Type {
                        name: "dynamic".to_owned(),
                        element: None,
                        is_nullable: false,
                        arguments: Vec::new(),
                        is_record: false,
                        name_in_record: None,
                    },
                    kind => argument(t, None, matches!(kind, TypeKind::Record { .. })),
                })
                .collect(),
            _ => Vec::new(),
        }
    }

    // ---- AutoRouterConfig ----

    /// `RouterConfigResolver.resolve`, for the first annotation.
    fn router(&self, library: EId<LibraryElement>) -> Result<Option<Router>> {
        let found = self.annotated(library, "AutoRouterConfig")?;
        let Some((_, annotation)) = found.first() else {
            return Ok(None);
        };
        let ctx = self.ctx();
        let data = ctx.get(library);
        let fragment = ctx.fragment(data.first_fragment());
        let file = fragment.source.path.rsplit('/').next().unwrap_or_default();
        let part = file.replace(".dart", ".gr.dart");
        let is_own = |uri: &DirectiveUri| match uri {
            DirectiveUri::Source { source, .. } => source.path.ends_with(&part),
            DirectiveUri::Unit {
                library_fragment, ..
            } => ctx.fragment(*library_fragment).source.path.ends_with(&part),
            _ => false,
        };
        let folders = peek(annotation, "generateForDir").and_then(Value::to_list_value);
        let folders = folders.context("@AutoRouterConfig: `generateForDir` is not a list")?;
        let folder = |v: &Value| v.to_string_value().map(str::to_owned);
        let language = data.language_version.effective();
        Ok(Some(Router {
            replace: peek(annotation, "replaceInRouteName")
                .and_then(Value::to_string_value)
                .map(str::to_owned),
            is_deferred: boolean(annotation, "deferredLoading").unwrap_or(false),
            is_part: fragment.parts.iter().any(|p| is_own(&p.directive.uri)),
            folders: { folders.iter().map(folder) }
                .collect::<Option<_>>()
                .context(
                    "@AutoRouterConfig: `generateForDir` has something that is not a string",
                )?,
            has_equality: boolean(annotation, "argsEquality").unwrap_or(false),
            language: (language.major, language.minor),
        }))
    }
}
