//! `lib/generators/injectable_generator.dart` and `lib/resolvers/`: the
//! dependencies that a library registers.

use anyhow::{Context, Result, bail, ensure};
use dartr_element::ElemRef;
use dartr_element::{
    ClassElement, ConstructorElement, Ctx, EId, ElementId, ExecutableElement,
    FormalParameterElement, InterfaceElement, LibraryElement, Tag, TypeId, TypeKind,
};
use dartr_link::dump;
use dartr_resolver::element_metadata::element_annotations;
use dartr_typesystem::type_algebra::MapSubstitution;
use dartr_typesystem::{TypeExt, member};
use drr_core::constants::{Constants, Value, class_of, is_instance, peek, type_value};
use drr_core::element::{
    accessors, display, has_question, interface_of, is_named, top_level_elements,
};
use drr_core::generator::Input;

use crate::model::*;
use crate::{AutoRegister, Version};

const ANNOTATIONS: &str = "package:injectable/src/injectable_annotations.dart";
const MICRO_PACKAGE_MODULE: &str = "package:injectable/src/micro_package_module.dart";

type Found = Dependency<TypeRef>;

pub struct Resolver<'r, 'a> {
    pub constants: &'r Constants<'a>,
    pub version: Version,
    pub auto_register: &'r AutoRegister,
    pub has_invalid_type: bool,
    /// Since analyzer 10.2: see `type_value`.
    pub types_have_bounds: bool,
    /// Getters and constructors have other names and another order.
    pub is_analyzer_8: bool,
}

fn name_of(ctx: &Ctx<'_>, e: ElementId) -> String {
    ctx.element_name(e).unwrap_or_default().to_owned()
}

fn is_private(name: &str) -> bool {
    name.starts_with('_')
}

/// `listValue` of strings.
fn strings(value: &Value) -> Result<Vec<String>> {
    let list = value.to_list_value().context("not a list")?;
    let text = |v: &Value| v.to_string_value().map(str::to_owned);
    { list.iter().map(text) }
        .collect::<Option<_>>()
        .context("not a list of strings")
}

fn string(value: &Value, field: &str) -> Option<String> {
    value.get_field(field)?.to_string_value().map(str::to_owned)
}

impl Resolver<'_, '_> {
    fn ctx(&self) -> Ctx<'_> {
        self.constants.ctx()
    }

    /// The annotations of the class [name], or of a subclass unless [is_exact].
    /// `TypeChecker` stops at the first one unless [all].
    fn annotations(
        &self,
        element: ElementId,
        name: &str,
        is_exact: bool,
        all: bool,
        throws: bool,
    ) -> Result<Vec<Value>> {
        let ctx = self.ctx();
        let mut out = Vec::new();
        if matches!(element.tag(), Tag::Getter | Tag::Setter)
            && dump::is_origin_variable(&ctx, element)
        {
            return Ok(out);
        }
        for (i, annotation) in element_annotations(&ctx, element, None).iter().enumerate() {
            let value = match annotation.element {
                Some(_) => self.constants.annotation(element, i).ok(),
                None => None,
            };
            let Some(value) = value else {
                if throws {
                    let name = name_of(&ctx, element);
                    bail!("cannot resolve an annotation of `{name}`");
                }
                continue;
            };
            let is_wanted = if is_exact {
                class_of(&ctx, &value).is_some_and(|c| is_named(&ctx, c.raw(), ANNOTATIONS, name))
            } else {
                is_instance(&ctx, &value, ANNOTATIONS, name)
            };
            if is_wanted {
                out.push(value);
                if !all {
                    break;
                }
            }
        }
        Ok(out)
    }

    /// `firstAnnotationOf`.
    fn first(&self, element: ElementId, name: &str) -> Result<Option<Value>> {
        let found = self.annotations(element, name, false, false, true)?;
        Ok(found.into_iter().next())
    }

    /// The same. [throws]: for an annotation that cannot be resolved.
    fn first_if(&self, element: ElementId, name: &str, throws: bool) -> Result<Option<Value>> {
        let found = self.annotations(element, name, false, false, throws)?;
        Ok(found.into_iter().next())
    }

    /// `firstAnnotationOfExact`.
    fn first_exact(&self, element: ElementId, name: &str) -> Result<Option<Value>> {
        self.first_exact_if(element, name, true)
    }

    fn first_exact_if(
        &self,
        element: ElementId,
        name: &str,
        throws: bool,
    ) -> Result<Option<Value>> {
        let found = self.annotations(element, name, true, false, throws)?;
        Ok(found.into_iter().next())
    }

    /// Everything that the library has for the config files.
    pub fn summary(&self, input: &Input<'_, '_>) -> Result<Summary> {
        let ctx = self.ctx();
        let library = input.library.element;
        let mut dependencies = Vec::new();
        for &class in &ctx.get(library).classes {
            self.class(class, &mut dependencies)?;
        }
        Ok(Summary {
            dependencies,
            inits: self.inits(library)?,
        })
    }

    fn class(&self, class: EId<ClassElement>, out: &mut Vec<Found>) -> Result<()> {
        let ctx = self.ctx();
        let element = class.raw();
        let class = element.cast::<InterfaceElement>().context("a class")?;
        let name = name_of(&ctx, element);
        if self.first_exact(element, "Module")?.is_some() {
            ensure!(
                dump::is_abstract(&ctx, element),
                "[{name}] must be an abstract class!"
            );
            let data = ctx.interface(class);
            let methods = data.methods.iter().map(|e| e.raw());
            let accessors = if self.version < Version::V2_8_0 {
                accessors(&ctx, class)
            } else if self.is_analyzer_8 {
                data.getters.iter().map(|e| e.raw()).collect()
            } else {
                let mut getters = accessors(&ctx, class);
                getters.retain(|e| e.tag() == Tag::Getter);
                getters
            };
            for member in accessors.into_iter().chain(methods) {
                if !is_private(&name_of(&ctx, member)) {
                    let resolved = self.module_member(class, member);
                    let place = || format!("`{name}.{}`", name_of(&ctx, member));
                    out.push(resolved.with_context(place)?);
                }
            }
            return Ok(());
        }
        let is_injectable = self.first(element, "Injectable")?.is_some();
        let matches = || {
            // The name of the part, for a class in one.
            let unit = dump::fragment_library_fragment(&ctx, dump::first_fragment(&ctx, element));
            let path = unit.map(|u| ctx.fragment(u).source.path.to_string());
            let path = path.unwrap_or_default();
            let file = path.rsplit('/').next().unwrap_or_default();
            !dump::is_abstract(&ctx, element)
                && self
                    .auto_register
                    .matches(&name, &file.replacen(".dart", "", 1))
        };
        if is_injectable || matches() {
            let ty = self.type_ref(dump::this_type(&ctx, class));
            let resolved = self.resolve(ty, class, None, None);
            out.push(resolved.with_context(|| format!("class `{name}`"))?);
        }
        Ok(())
    }

    /// `resolveModuleMember`.
    fn module_member(&self, module: EId<InterfaceElement>, member: ElementId) -> Result<Found> {
        let ctx = self.ctx();
        let executable = member.cast::<ExecutableElement>().context("a member")?;
        let returned = dump::return_type(&ctx, executable);
        let is_class = |ty| interface_of(&ctx, ty).is_some_and(|c| c.raw().tag() == Tag::Class);
        ensure!(
            is_class(returned),
            "{} is not a class element",
            display(&ctx, returned)
        );
        let is_abstract = dump::is_abstract(&ctx, member);
        let mut ty = returned;
        if is_abstract {
            ensure!(
                ctx.executable(executable).formal_params.is_empty(),
                "abstract methods can not have injectable or factory parameters"
            );
        } else if ctx.is_dart_async_future(returned) {
            ty = ctx.type_arguments(returned)[0];
            ensure!(is_class(ty), "{} is not a class element", display(&ctx, ty));
        }
        let config = Module {
            is_abstract,
            is_method: member.tag() == Tag::Method,
            ty: self.type_ref(dump::this_type(&ctx, module)),
            initializer: name_of(&ctx, member),
        };
        let class = interface_of(&ctx, ty).context("not a class")?;
        self.resolve(self.type_ref(ty), class, Some(executable), Some(config))
    }

    /// `_resolveActualType`.
    fn resolve(
        &self,
        implementation: TypeRef,
        class: EId<InterfaceElement>,
        member: Option<EId<ExecutableElement>>,
        module: Option<Module<TypeRef>>,
    ) -> Result<Found> {
        let ctx = self.ctx();
        let class_name = name_of(&ctx, class.raw());
        let annotated = member.map_or(class.raw(), |m| m.raw());
        let injectable = self.annotations(annotated, "Injectable", false, false, false)?;
        let mut ty = implementation.clone();
        let mut kind = Kind::Factory;
        let mut is_cached = false;
        let mut signals_ready = None;
        let mut depends_on = Vec::new();
        let mut dispose_function = None;
        let mut environments = None;
        let mut scope = None;
        let mut order = None;
        if let Some(injectable) = injectable.first() {
            if self.version >= Version::V2_11_0 {
                let cache = peek(injectable, "cache").and_then(Value::to_bool_value);
                is_cached = cache == Some(true);
            }
            let is = |name| is_instance(&ctx, injectable, ANNOTATIONS, name);
            if is("LazySingleton") {
                kind = Kind::LazySingleton;
            } else if is("Singleton") {
                kind = Kind::Singleton;
                signals_ready = peek(injectable, "signalsReady").and_then(Value::to_bool_value);
                let types = peek(injectable, "dependsOn").and_then(Value::to_list_value);
                let types = types
                    .into_iter()
                    .flatten()
                    .filter_map(|t| type_value(&ctx, t, self.types_have_bounds));
                depends_on = types.map(|t| self.type_ref(t)).collect();
            }
            if kind != Kind::Factory {
                dispose_function = peek(injectable, "dispose").and_then(Value::to_function_value);
            }
            if let Some(r#as) =
                peek(injectable, "as").and_then(|t| type_value(&ctx, t, self.types_have_bounds))
            {
                let wanted = interface_of(&ctx, r#as);
                let supertypes = ctx.element_all_supertypes(class).iter();
                let mut supertypes = supertypes.filter(|&&t| interface_of(&ctx, t) == wanted);
                let supertype = supertypes.next().filter(|_| wanted.is_some());
                let supertype = supertype.with_context(|| {
                    let name = display(&ctx, r#as);
                    format!("[{class_name}] is not a subtype of [{name}]")
                })?;
                ty = self.type_ref(*supertype);
            }
            environments = peek(injectable, "env").map(strings).transpose()?;
            scope = peek(injectable, "scope")
                .and_then(Value::to_string_value)
                .map(str::to_owned);
            order = peek(injectable, "order").and_then(Value::to_int_value);
        }
        ensure!(
            !is_cached || kind == Kind::Factory,
            "only factory types can be cached"
        );
        // Until 2.7.0, an annotation that cannot be resolved is an error.
        let throws = self.version < Version::V2_8_0;
        let environments = match environments {
            Some(environments) => environments,
            None => {
                let found = self.annotations(annotated, "Environment", false, true, throws)?;
                let name = |v: &Value| string(v, "name");
                { found.iter().map(name) }
                    .collect::<Option<_>>()
                    .context("an environment without a name of its own")?
            }
        };
        if scope.is_none() {
            let annotation = self.first_exact_if(annotated, "Scope", throws)?;
            scope = annotation.and_then(|a| string(&a, "name"));
        }
        let mut pre_resolve = self
            .first_exact_if(annotated, "PreResolve", throws)?
            .is_some();
        if order.is_none() {
            let annotation = self.first_exact_if(annotated, "Order", throws)?;
            order = annotation.and_then(|a| a.get_field("position")?.to_int_value());
        }
        let name = self.first_exact_if(annotated, "Named", throws)?;
        let name = name.and_then(|a| string(&a, "name"));
        let instance_name = name.map(|n| if n.is_empty() { class_name.clone() } else { n });

        let methods: Vec<ElementId> = (ctx.interface(class).methods.iter())
            .map(|m| m.raw())
            .collect();
        let parameters = |e: ElementId| {
            let executable = e.cast::<ExecutableElement>();
            executable.map_or(Vec::new(), |e| ctx.executable(e).formal_params.clone())
        };
        let has_required = |e: ElementId| {
            let is_required = |p: &EId<FormalParameterElement>| ctx.get(*p).kind.is_required();
            parameters(e).iter().any(is_required)
        };
        let mut dispose = None;
        for &method in &methods {
            if self.first_exact(method, "DisposeMethod")?.is_some() {
                ensure!(
                    kind != Kind::Factory,
                    "factory types can not have a dispose method"
                );
                ensure!(
                    !has_required(method),
                    "the dispose method must not take any required arguments"
                );
                dispose = Some(Dispose::Method(name_of(&ctx, method)));
                break;
            }
        }
        if let (None, Some(function)) = (&dispose, dispose_function) {
            let parameters = parameters(function.raw());
            let [parameter] = parameters.as_slice() else {
                bail!("the dispose function must have one parameter: the instance");
            };
            let mut element = function.raw();
            let mut name = name_of(&ctx, element);
            let enclosing = ctx.element_data(element).and_then(|d| d.enclosing);
            if let Some(class) = enclosing.filter(|e| e.tag() == Tag::Class) {
                name = format!("{}.{name}", name_of(&ctx, class));
                element = class;
            }
            // No library exports a method of anything else.
            let is_known = matches!(element.tag(), Tag::Class | Tag::TopLevelFunction);
            dispose = Some(Dispose::Function {
                function: TypeRef {
                    name,
                    element: self.element(element).filter(|_| is_known),
                    ..TypeRef::default()
                },
                parameter: self.type_ref(dump::formal_parameter_type(&ctx, *parameter)),
            });
        }

        let initializer = match member.filter(|m| !dump::is_abstract(&ctx, m.raw())) {
            Some(member) => member,
            None => {
                let constructors = &ctx.interface(class).constructors;
                let methods = methods.iter().copied();
                let factories = methods
                    .filter(|&m| dump::is_static(&ctx, m))
                    .chain(constructors.iter().map(|c| c.raw()));
                let mut found = None;
                for factory in factories {
                    if let Some(annotation) = self.first(factory, "FactoryMethod")? {
                        let value = annotation.get_field("preResolve");
                        let value =
                            value.context("a factory method annotation of its own class")?;
                        pre_resolve |= value.to_bool_value().unwrap_or(false);
                        found = Some(factory);
                        break;
                    }
                }
                let found = match found {
                    Some(found) => found,
                    None => {
                        ensure!(
                            !dump::is_abstract(&ctx, class.raw()),
                            "[{class_name}] is abstract and can not be registered directly! If it \
                             has a factory or a create method annotate it with @factoryMethod"
                        );
                        let is_unnamed = |c: &ElementId| constructor_name(&ctx, *c).is_empty();
                        let is_public = |c: &ElementId| {
                            self.version >= Version::V2_9_0 && !is_private(&name_of(&ctx, *c))
                        };
                        let constructors = constructors.iter().map(|c| c.raw());
                        { constructors.clone().find(is_unnamed) }
                            .or_else(|| constructors.clone().find(is_public))
                            .with_context(|| format!("[{class_name}] has no unnamed constructor"))?
                    }
                };
                found.cast::<ExecutableElement>().context("a constructor")?
            }
        };
        pre_resolve |= self.first(initializer.raw(), "PreResolve")?.is_some();
        let is_constructor = initializer.raw().tag() == Tag::Constructor;
        let is_future = |e| ctx.is_dart_async_future(dump::return_type(&ctx, e));
        let mut is_async = !is_constructor && is_future(initializer);
        let mut dependencies = Vec::new();
        for parameter in parameters(initializer.raw()) {
            let element = parameter.raw();
            let param_kind = ctx.get(parameter).kind;
            if self.version >= Version::V2_6_0
                && self.first_if(element, "IgnoreParam", throws)?.is_some()
            {
                ensure!(
                    !param_kind.is_required(),
                    "parameters annotated with @ignoreParam must be optional"
                );
                continue;
            }
            let named = self.first_if(element, "Named", throws)?;
            let instance_name = named.and_then(|a| {
                let ty = a
                    .get_field("type")
                    .and_then(|t| type_value(&ctx, t, self.types_have_bounds));
                let ty = ty.map(|t| self.display(t));
                ty.or_else(|| string(&a, "name"))
            });
            let mut declared = dump::formal_parameter_type(&ctx, parameter);
            // Since 3.1.0, for a private named super parameter without a type.
            if self.version >= Version::V3_1_0
                && matches!(ctx.ty(declared), TypeKind::Dynamic)
                && element.tag() == Tag::SuperFormalParameter
            {
                declared = self.super_formal_type(element).unwrap_or(declared);
            }
            let param_name = name_of(&ctx, element);
            let ty = self
                .parameter_type(declared)
                .with_context(|| format!("parameter `{param_name}`"))?;
            let is_factory_param = self
                .first_exact_if(element, "FactoryParam", throws)?
                .is_some();
            ensure!(
                !is_factory_param || ty.is_nullable || !is_async,
                "async factory params must be nullable"
            );
            // Since 3.1.0, the public name of a private named parameter.
            let param_name = match param_name.strip_prefix('_') {
                Some(public)
                    if self.version >= Version::V3_1_0
                        && !param_kind.is_positional()
                        && !public.is_empty() =>
                {
                    public.to_owned()
                }
                _ => param_name,
            };
            dependencies.push(Injected {
                ty,
                instance_name,
                param_name,
                is_factory_param,
                is_positional: param_kind.is_positional(),
                is_required: self.version >= Version::V2_11_1 && param_kind.is_required(),
            });
        }
        let can_be_const =
            is_constructor && dump::is_const(&ctx, initializer.raw()) && dependencies.is_empty();
        let factory_params = dependencies.iter().filter(|d| d.is_factory_param).count();
        if factory_params != 0 {
            ensure!(
                !pre_resolve,
                "factories with params can not be pre-resolved"
            );
            ensure!(
                !module.as_ref().is_some_and(|m| m.is_abstract),
                "module dependencies with factory params must have custom initializers"
            );
            ensure!(kind == Kind::Factory, "only factories can have parameters");
        }
        ensure!(
            factory_params <= 2,
            "the max number of factory params supported by get_it is 2"
        );

        let mut post_construct = None;
        for &method in &methods {
            let Some(annotation) = self.first(method, "PostConstruct")? else {
                continue;
            };
            let name = name_of(&ctx, method);
            ensure!(
                !dump::is_static(&ctx, method) && !is_private(&name) && !has_required(method),
                "the PostConstruct method can not be static or private, and can not have required \
                 parameters"
            );
            let executable = method.cast::<ExecutableElement>().context("a method")?;
            is_async = is_future(executable);
            let value = peek(&annotation, "preResolve").and_then(Value::to_bool_value);
            pre_resolve = value.context("`preResolve` is not set")?;
            let mut returns = dump::return_type(&ctx, executable);
            if is_async {
                returns = ctx.type_arguments(returns)[0];
            }
            post_construct = Some(PostConstruct {
                method: name,
                returns: self.type_ref(returns),
            });
            break;
        }
        let constructor = self.constructor(initializer.raw(), &class_name, &implementation.name);
        Ok(Dependency {
            ty,
            implementation,
            kind,
            dependencies,
            instance_name,
            signals_ready,
            environments,
            constructor,
            post_construct,
            is_async,
            depends_on,
            pre_resolve,
            can_be_const,
            module,
            dispose,
            order: order.unwrap_or(0),
            scope,
            is_cached,
        })
    }

    /// `constructorName`: 2.8 writes other code than its author wanted.
    fn constructor(&self, e: ElementId, class: &str, implementation: &str) -> String {
        let ctx = self.ctx();
        let name = constructor_name(&ctx, e);
        if e.tag() != Tag::Constructor {
            let is_empty = self.version == Version::V2_8_0 && name == implementation;
            return if is_empty { String::new() } else { name };
        }
        match self.version {
            Version::V2_8_0 => {
                let name = match name.as_str() {
                    "" => class.to_owned(),
                    name => format!("{class}.{name}"),
                };
                if name == implementation {
                    String::new()
                } else {
                    name
                }
            }
            Version::V2_8_1 if !dump::is_factory(&ctx, e) => String::new(),
            Version::V2_8_1 if name.is_empty() => "new".to_owned(),
            _ => name,
        }
    }

    // ---- types ----

    /// `getDisplayString(withNullability: false)`.
    fn display(&self, ty: TypeId) -> String {
        let text = display(&self.ctx(), ty);
        let text = if self.version >= Version::V2_7_0 {
            text.strip_suffix('?').unwrap_or(&text).to_owned()
        } else {
            text.replace('?', "")
        };
        match self.has_invalid_type {
            true => text,
            // Analyzers before 5.13 have no such type.
            false => text.replace("InvalidType", "dynamic"),
        }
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

    /// `DartType.alias?.element`.
    fn alias_of(&self, ty: TypeId) -> Option<(String, Option<Element>)> {
        let ctx = self.ctx();
        let alias = ctx.alias(ctx.type_alias(ty)?).element.raw();
        Some((name_of(&ctx, alias), self.element(alias)))
    }

    /// `resolveType`.
    pub fn type_ref(&self, ty: TypeId) -> TypeRef {
        let ctx = self.ctx();
        let alias = (self.version >= Version::V2_5_0).then(|| self.alias_of(ty));
        let alias = alias.flatten();
        let is_record = self.version >= Version::V2_5_0
            && alias.is_none()
            && matches!(ctx.ty(ty), TypeKind::Record { .. });
        let (name, element) = match alias.or_else(|| self.element_of(ty)) {
            Some(found) => found,
            None if is_record => (String::new(), None),
            None => (self.display(ty), None),
        };
        TypeRef {
            name,
            element,
            is_nullable: has_question(&ctx, ty),
            arguments: self.arguments(ty),
            is_record,
            name_in_record: None,
        }
    }

    /// `resolveFunctionType` for the type of a parameter that is a function.
    /// `_resolveSuperFormalType`: the first type that is not `dynamic` of the
    /// parameter with this public name in the constructors above.
    fn super_formal_type(&self, parameter: ElementId) -> Option<TypeId> {
        let ctx = self.ctx();
        let constructor = ctx.element_data(parameter)?.enclosing?;
        let public = |e: ElementId| {
            let name = name_of(&ctx, e);
            name.strip_prefix('_').map_or(name.clone(), str::to_owned)
        };
        let wanted = public(parameter);
        let mut invoked = constructor
            .cast::<ConstructorElement>()
            .and_then(|c| ctx.get(c).super_constructor.get())
            .map(|c| constructor_name(&ctx, member::base_element(&ctx, c)))
            .unwrap_or_default();
        let class = ctx.element_data(constructor)?.enclosing?;
        let mut supertype = ctx.element_supertype(class.cast::<InterfaceElement>()?);
        while let Some(ty) = supertype {
            let element = ctx.interface_element(ty)?;
            let constructors = &ctx.interface(element).constructors;
            let found =
                { constructors.iter() }.find(|c| constructor_name(&ctx, c.raw()) == invoked)?;
            let found = member::formal_parameters(&ctx, ElemRef::Base(found.raw()));
            let other = (found.into_iter())
                .map(|p| member::base_element(&ctx, p))
                .find(|&p| public(p) == wanted)?
                .cast::<FormalParameterElement>()?;
            let substitution = MapSubstitution::from_interface_type(&ctx, ty);
            let declared = dump::formal_parameter_type(&ctx, other);
            if !matches!(ctx.ty(declared), TypeKind::Dynamic) {
                return Some(substitution.substitute_type(&ctx, declared));
            }
            let next = ctx.element_supertype(element);
            supertype = next.map(|t| substitution.substitute_type(&ctx, t));
            invoked = String::new();
        }
        None
    }

    fn parameter_type(&self, ty: TypeId) -> Result<TypeRef> {
        let ctx = self.ctx();
        if !matches!(ctx.ty(ty), TypeKind::Function(_)) {
            return Ok(self.type_ref(ty));
        }
        let (name, element) = self.alias_of(ty).with_context(|| {
            let name = self.display(ty);
            format!("can not resolve the function type. Try an alias: typedef MyFunction = {name};")
        })?;
        Ok(TypeRef {
            name,
            element,
            is_nullable: has_question(&ctx, ty),
            ..TypeRef::default()
        })
    }

    /// `_resolveTypeArguments`.
    fn arguments(&self, ty: TypeId) -> Vec<TypeRef> {
        let ctx = self.ctx();
        let alias = ctx.type_alias(ty).map(|a| ctx.list(ctx.alias(a).args));
        let has_records = self.version >= Version::V2_5_0;
        if let TypeKind::Record {
            positional, named, ..
        } = ctx.ty(ty)
            && has_records
            && alias.is_none()
        {
            let positional = ctx.list(*positional).iter().map(|&t| (None, t));
            let named = ctx.list(*named).iter();
            let named = named.map(|f| (Some(ctx.name_str(f.name).to_owned()), f.ty));
            let field = |(name_in_record, ty): (Option<String>, TypeId)| {
                let (name, element) = self.element_of(ty).unwrap_or(("void".to_owned(), None));
                TypeRef {
                    name,
                    element,
                    is_nullable: has_question(&ctx, ty),
                    arguments: self.arguments(ty),
                    is_record: false,
                    name_in_record,
                }
            };
            return positional.chain(named).map(field).collect();
        }
        let is_interface = matches!(ctx.ty(ty), TypeKind::Interface { .. });
        let arguments = match alias {
            Some(arguments) if self.version >= Version::V2_5_1 => arguments,
            _ if is_interface => ctx.type_arguments(ty),
            _ => return Vec::new(),
        };
        let argument = |&ty: &TypeId| {
            if matches!(ctx.ty(ty), TypeKind::TypeParameter { .. }) {
                return TypeRef {
                    name: "dynamic".to_owned(),
                    ..TypeRef::default()
                };
            }
            let is_record = has_records && matches!(ctx.ty(ty), TypeKind::Record { .. });
            let alias = || {
                let alias = (self.version >= Version::V2_9_0).then(|| self.alias_of(ty));
                alias.flatten().unwrap_or_default().0
            };
            let (name, element) = match self.element_of(ty) {
                Some(found) => found,
                None if is_record => (alias(), None),
                None => (self.display(ty), None),
            };
            TypeRef {
                name,
                element,
                is_nullable: has_question(&ctx, ty),
                arguments: self.arguments(ty),
                is_record,
                name_in_record: None,
            }
        };
        arguments.iter().map(argument).collect()
    }

    // ---- InjectableInit ----

    fn inits(&self, library: EId<LibraryElement>) -> Result<Vec<Init>> {
        let ctx = self.ctx();
        let data = ctx.get(library);
        let is_declared = |e: &ElementId| !dump::is_origin_variable(&ctx, *e);
        let accessors = (data.getters.iter().map(|e| e.raw()))
            .chain(data.setters.iter().map(|e| e.raw()))
            .filter(is_declared);
        let elements = std::iter::once(library.raw())
            .chain(top_level_elements(&ctx, library))
            .chain(accessors);
        let mut out = Vec::new();
        for element in elements {
            // Most files have no such annotation. An annotation without a value
            // only matters next to one.
            let found = self.annotations(element, "InjectableInit", false, false, false)?;
            if let Some(annotation) = found.first() {
                let init = self.init(library, element, annotation);
                out.push(init.context("@InjectableInit")?);
            }
        }
        if !out.is_empty() {
            drr_core::element::check_annotations(self.constants, library, &["InjectableInit"])?;
        }
        Ok(out)
    }

    fn init(
        &self,
        library: EId<LibraryElement>,
        element: ElementId,
        annotation: &Value,
    ) -> Result<Init> {
        let ctx = self.ctx();
        let get = |name: &str| {
            peek(annotation, name).with_context(|| {
                format!(
                    "cannot read `{name}`: something in it is unknown, or injectable is too old"
                )
            })
        };
        let flag = |name: &str| get(name)?.to_bool_value().context("not a bool");
        let folders = strings(get("generateForDir")?)?;
        ensure!(!folders.is_empty(), "`generateForDir` is empty");
        let types = get("ignoreUnregisteredTypes")?.to_list_value();
        let types = types.context("not a list")?.iter();
        let ignored_types = types
            .map(|t| type_value(&ctx, t, self.types_have_bounds).map(|t| self.type_ref(t)))
            .collect::<Option<_>>()
            .context("`ignoreUnregisteredTypes` has something that is not a type")?;
        let mut before = self.externals(peek(annotation, "externalPackageModulesBefore"))?;
        if before.is_empty()
            && let Some(old) = peek(annotation, "externalPackageModules")
        {
            for value in old.to_list_value().unwrap_or_default() {
                let module =
                    self.external(type_value(&self.ctx(), value, self.types_have_bounds))?;
                let scope = None;
                before.push(External { module, scope });
            }
        }
        let fragment = dump::first_fragment(&ctx, element);
        let unit = dump::fragment_library_fragment(&ctx, fragment);
        let unit = unit.unwrap_or(ctx.get(library).first_fragment());
        let data = ctx.get(library);
        let is_3 = self.version >= Version::V3_0_0;
        let environments = if self.version >= Version::V2_8_0 {
            let set = get("generateForEnvironments")?.to_set_value();
            { set.context("not a set")?.iter() }
                .map(|e| string(e, "name"))
                .collect()
        } else {
            Vec::new()
        };
        let has_root = self.version >= Version::V2_4_0;
        let root_folder = peek(annotation, "rootDir").filter(|_| has_root);
        Ok(Init {
            folders,
            uses_null_safety: is_3 || flag("usesNullSafety")?,
            is_micro_package: flag("_isMicroPackage")?,
            uses_constructor_callback: self.version >= Version::V2_4_1
                && flag("usesConstructorCallback")?,
            throws_on_missing: flag("throwOnMissingDependencies")?,
            prefers_relative_imports: flag("preferRelativeImports")?,
            includes_micro_packages: !is_3 && flag("includeMicroPackages")?,
            root_folder: root_folder
                .and_then(Value::to_string_value)
                .map(str::to_owned),
            name: get("initializerName")?
                .to_string_value()
                .context("not a string")?
                .to_owned(),
            is_extension: flag("asExtension")?,
            ignored_types,
            ignored_packages: strings(get("ignoreUnregisteredTypesInPackages")?)?,
            before,
            after: self.externals(peek(annotation, "externalPackageModulesAfter"))?,
            file: ctx.fragment(unit).source.path.to_string(),
            language: {
                let language = data.language_version.effective();
                (language.major, language.minor)
            },
            environments,
            has_accessors: self.version >= Version::V2_11_1 && flag("generateAccessors")?,
            allows_multiple: is_3 && flag("allowMultipleRegistrations")?,
        })
    }

    /// `_getMicroPackageModules`.
    fn externals(&self, list: Option<&Value>) -> Result<Vec<External<TypeRef>>> {
        let list = list.and_then(Value::to_list_value).unwrap_or_default();
        let ctx = self.ctx();
        let external = |value: &Value| {
            let module =
                peek(value, "module").and_then(|t| type_value(&ctx, t, self.types_have_bounds));
            let scope = peek(value, "scope").and_then(Value::to_string_value);
            Ok(External {
                module: self.external(module)?,
                scope: scope.map(str::to_owned),
            })
        };
        list.iter().map(external).collect()
    }

    fn external(&self, ty: Option<TypeId>) -> Result<TypeRef> {
        let ctx = self.ctx();
        let ty = ty.context("an external module is not a type")?;
        let is_module = |&t: &TypeId| {
            interface_of(&ctx, t).is_some_and(|c| {
                is_named(&ctx, c.raw(), MICRO_PACKAGE_MODULE, "MicroPackageModule")
            })
        };
        let class = interface_of(&ctx, ty).filter(|c| c.raw().tag() == Tag::Class);
        // Only by `extends`.
        let mut parents =
            std::iter::successors(class.and(ctx.superclass(ty)), |&t| ctx.superclass(t));
        ensure!(
            parents.any(|t| is_module(&t)),
            "an ExternalPackageModule must be a class that extends MicroPackageModule"
        );
        Ok(self.type_ref(ty))
    }
}

/// `ExecutableElement.name`: empty for an unnamed constructor.
fn constructor_name(ctx: &Ctx<'_>, e: ElementId) -> String {
    let name = name_of(ctx, e);
    if e.tag() == Tag::Constructor && name == "new" {
        return String::new();
    }
    name
}
