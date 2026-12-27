//! The mock and fake classes: `_MockLibraryInfo` and `_MockClassInfo` of
//! `lib/src/builder.dart`.

use std::cell::RefCell;
use std::collections::{HashMap, HashSet, VecDeque};

use anyhow::{Context, Result, bail};
use dartr_ast::ParameterKind;
use dartr_element::{
    Ctx, EId, ElemRef, ElementId, ExtensionTypeElement, FunctionTypeData, InterfaceElement,
    LibraryElement, Nullability, Tag, TypeId, TypeKind, TypeParameterElement,
};
use dartr_link::dump;
use dartr_resolver::element_metadata::{element_annotations, flags};
use dartr_typesystem::inheritance_manager3::{InheritanceManager3, Name};
use dartr_typesystem::type_algebra::MapSubstitution;
use dartr_typesystem::type_ext as kind;
use dartr_typesystem::{TypeExt, TypeSystem, member};
use drr_core::constants::Constants;
use drr_core::element::{all_supertypes, display, exported, is_dart_core};
use drr_core::emit;

use crate::Version::{self, *};
use crate::code::{call, reference, sequence, with_types};
use crate::order::Order;
use crate::revive::expression;
use crate::targets::{Missing, Target, has_private_bound, is_private, name_of};
use crate::uris::{Uris, direct_subtypes_of_sealed, to_string_method};

const MOCKITO: &str = "package:mockito/mockito.dart";
const DUMMIES: &str = "package:mockito/src/dummies.dart";
const PROTOBUF: &str = "package:protobuf/src/protobuf/internal.dart";

/// `_MockLibraryInfo`, and the present `_MockClassInfo`.
pub struct Mocks<'c, 'a, 'x> {
    c: &'c Constants<'a>,
    ctx: Ctx<'x>,
    types: TypeSystem<'x>,
    manager: InheritanceManager3<'x>,
    order: RefCell<Order>,
    uris: Uris<'c, 'a>,
    version: Version,
    /// From analyzer 5.13.
    has_invalid_type: bool,
    /// What code_builder writes after a member with `=>`.
    end: &'static str,
    core: Option<EId<LibraryElement>>,
    pub fakes: Vec<String>,
    fake_names: Vec<(ElementId, String)>,
    written: HashSet<ElementId>,
    /// `coreConflicts`.
    pub conflicts: Vec<String>,
    target: Option<Target>,
    /// `_typeVariableScopes` and `_usedTypeVariables`.
    scopes: Vec<HashMap<EId<TypeParameterElement>, String>>,
    used: HashSet<String>,
}

struct Parameter {
    name: String,
    kind: ParameterKind,
    /// The declaration, for a default value.
    element: Option<ElementId>,
}

impl<'c, 'a, 'x> Mocks<'c, 'a, 'x>
where
    'c: 'x,
{
    pub fn new(
        c: &'c Constants<'a>,
        uris: Uris<'c, 'a>,
        version: Version,
        has_invalid_type: bool,
    ) -> Mocks<'c, 'a, 'x> {
        let ctx: Ctx<'x> = c.ctx();
        Mocks {
            c,
            ctx,
            types: TypeSystem::new(ctx),
            manager: InheritanceManager3::new(ctx),
            order: RefCell::new(Order::new(uris.engine.getters_first, uris.engine.is_8)),
            end: uris.style.end_of_lambda(),
            uris,
            version,
            has_invalid_type,
            core: ctx.library_by_uri("dart:core"),
            fakes: Vec::new(),
            fake_names: Vec::new(),
            written: HashSet::new(),
            conflicts: Vec::new(),
            target: None,
            scopes: Vec::new(),
            used: HashSet::new(),
        }
    }

    fn target(&self) -> &Target {
        self.target.as_ref().expect("a target")
    }

    /// The members of the interface of [class], for the type arguments of
    /// [substitution].
    fn members(
        &self,
        class: EId<InterfaceElement>,
        substitution: &MapSubstitution,
    ) -> Vec<ElemRef> {
        let interface = self.manager.get_interface(class);
        let names = self.order.borrow_mut().of(&self.ctx, class);
        let members = names.iter().filter_map(|n| interface.map.get(n));
        members
            .map(|&m| member::substitute(&self.ctx, m, substitution))
            .collect()
    }

    fn name(&self, e: ElemRef) -> &'x str {
        member::name(&self.ctx, e).unwrap_or_default()
    }

    // ---- validation ----

    /// `_checkMethodsToStubAreValid`.
    pub fn check(&self, target: &Target) -> Result<()> {
        let ctx = &self.ctx;
        // The original leaves such a method out.
        for class in std::iter::once(target.class).chain(all_supertypes(ctx, target.class)) {
            let mut names = HashSet::new();
            let methods = ctx.interface(class).methods.iter().map(|m| m.raw());
            for name in methods.filter_map(|m| ctx.element_name(m)) {
                if !names.insert(name) {
                    bail!("`{}` has two methods `{name}`", name_of(ctx, class.raw()));
                }
            }
        }
        let substitution = MapSubstitution::from_interface_type(ctx, target.class_type);
        for member in self.members(target.class, &substitution) {
            let name = self.name(member);
            if is_private(name) || !self.needs_override(member) {
                continue;
            }
            let lookup = member::lookup_name(ctx, member).unwrap_or_default();
            let is_unsupported = target.unsupported.contains(&lookup);
            let has_dummy = target.fallbacks.iter().any(|f| f.0 == lookup);
            let ty = member::type_(ctx, member);
            let TypeKind::Function(function) = *ctx.ty(ty) else {
                bail!("the type of `{name}` is not a function");
            };
            if let Some(what) = self.problem(&function, is_unsupported, has_dummy, false) {
                bail!(
                    "mockito cannot generate a valid mock class which implements '{}': `{name}` \
                     features a private {what}, and cannot be stubbed",
                    name_of(ctx, target.class.raw())
                );
            }
        }
        Ok(())
    }

    /// `_checkFunction`: what is private.
    fn problem(
        &self,
        function: &FunctionTypeData,
        is_unsupported: bool,
        has_dummy: bool,
        is_parameter: bool,
    ) -> Option<&'static str> {
        let ctx = &self.ctx;
        match *ctx.ty(function.ret) {
            TypeKind::Interface { args, .. } => {
                if self.has_private_name(function.ret) && !is_unsupported && !has_dummy {
                    return Some("return type");
                }
                let found = self.argument_problem(ctx.list(args), is_unsupported, is_parameter);
                if found.is_some() {
                    return found;
                }
            }
            TypeKind::Function(inner) => {
                let found = self.problem(&inner, is_unsupported, has_dummy, false);
                if found.is_some() {
                    return found;
                }
            }
            TypeKind::TypeParameter { .. }
                if self.version < V5_4_1
                    && !is_parameter
                    && !is_unsupported
                    && !has_dummy
                    && self.types.is_potentially_non_nullable(function.ret) =>
            {
                return Some("or non-nullable unknown return type");
            }
            _ => {}
        }
        for parameter in ctx.list(function.params) {
            let found = match *ctx.ty(parameter.ty) {
                TypeKind::Interface { element, args, .. } => {
                    if is_private(name_of(ctx, element.raw())) && !is_unsupported {
                        return Some("parameter type");
                    }
                    self.argument_problem(ctx.list(args), is_unsupported, true)
                }
                TypeKind::Function(inner) => self.problem(&inner, false, false, true),
                _ => None,
            };
            if found.is_some() {
                return found;
            }
        }
        let mut parameters = ctx.list(function.type_params).iter();
        if parameters.any(|&p| has_private_bound(ctx, p)) {
            return Some("type parameter bound");
        }
        let alias = function.alias.map(|a| ctx.list(ctx.alias(a).args));
        self.argument_problem(alias.unwrap_or_default(), false, is_parameter)
    }

    /// `_checkTypeArguments`.
    fn argument_problem(
        &self,
        types: &[TypeId],
        is_unsupported: bool,
        is_parameter: bool,
    ) -> Option<&'static str> {
        types.iter().find_map(|&ty| match *self.ctx.ty(ty) {
            TypeKind::Interface { element, .. } => {
                let is_wrong = is_private(name_of(&self.ctx, element.raw())) && !is_unsupported;
                is_wrong.then_some("type argument")
            }
            TypeKind::Function(inner) => self.problem(&inner, is_unsupported, false, is_parameter),
            _ => None,
        })
    }

    /// `containsPrivateName`.
    fn has_private_name(&self, ty: TypeId) -> bool {
        let ctx = &self.ctx;
        let any = |types: &[TypeId]| types.iter().any(|&t| self.has_private_name(t));
        match *ctx.ty(ty) {
            TypeKind::Interface { element, args, .. } => {
                is_private(name_of(ctx, element.raw())) || any(ctx.list(args))
            }
            TypeKind::Function(f) => {
                self.has_private_name(f.ret)
                    || (ctx.list(f.params).iter()).any(|p| self.has_private_name(p.ty))
            }
            TypeKind::Record {
                positional, named, ..
            } => {
                any(ctx.list(positional))
                    || (ctx.list(named).iter()).any(|f| self.has_private_name(f.ty))
            }
            _ => false,
        }
    }

    /// `_methodNeedsOverride`.
    fn needs_override(&self, member: ElemRef) -> bool {
        let ctx = &self.ctx;
        let returned = member::return_type(ctx, member);
        let mut parameters = member::formal_parameters(ctx, member).into_iter();
        self.types.is_potentially_non_nullable(returned)
            || parameters.any(|p| (self.types).is_potentially_non_nullable(member::type_(ctx, p)))
            || matches!(ctx.ty(returned), TypeKind::Void)
            || self.is_future_of_void(returned)
    }

    fn is_future_of_void(&self, ty: TypeId) -> bool {
        self.ctx.is_dart_async_future(ty)
            && matches!(self.ctx.ty(self.ctx.type_arguments(ty)[0]), TypeKind::Void)
    }

    // ---- classes ----

    /// `_buildMockClass`.
    pub fn mock(&mut self, target: &Target) -> Result<String> {
        let ctx = self.ctx;
        self.target = Some(target.clone());
        let alias = ctx
            .type_alias(target.class_type)
            .filter(|_| self.version >= V5_4_0);
        let alias = alias.map(|a| *ctx.alias(a));
        let aliased = alias.and_then(|a| ctx.get(a.element).aliased_type.get());
        let type_to_mock = aliased.unwrap_or(target.class_type);
        let class = target.class;
        let element = alias.map_or(class.raw(), |a| a.element.raw());
        let class_name = name_of(&ctx, element);
        let class_parameters = ctx.interface(class).type_params.clone();
        let parameters = match alias {
            Some(alias) => ctx.get(alias.element).type_params.clone(),
            None => class_parameters.clone(),
        };
        let arguments = match alias {
            Some(alias) => ctx.list(alias.args),
            None => ctx.type_arguments(type_to_mock),
        };

        let annotations = element_annotations(&ctx, class.raw(), None);
        let is_immutable = annotations
            .iter()
            // Not for `@Immutable()`.
            .any(|a| {
                a.kind(&ctx) & flags::IMMUTABLE != 0
                    && a.element.is_some_and(|e| e.tag() == Tag::Getter)
            });
        let mut out = format!(
            "/// A class which mocks [{class_name}].\n///\n/// See the documentation for Mockito's \
             code generation for more information.\n"
        );
        // Only the ignore of the file since 5.8.1.
        if is_immutable && self.version < V5_8_1 {
            out.push_str("// ignore: must_be_immutable\n");
        }
        let own: &[_] = if target.has_explicit_arguments {
            &[]
        } else {
            &parameters
        };
        let (names, bounded, plain) = self.open_scope(own)?;
        let extends = reference("Mock", MOCKITO);
        out.push_str(&with_types(&format!("class {}", target.name), &bounded));
        out.push_str(&format!(" extends {extends}"));
        let mut mixins = Vec::new();
        for &mixin in &target.mixins {
            let element = ctx.interface_element(mixin).context("a mixin")?;
            let name = self.imported(element.raw())?;
            mixins.push(with_types(
                &name,
                &self.type_list(ctx.type_arguments(mixin))?,
            ));
        }
        if !mixins.is_empty() {
            out.push_str(&format!(" with {}", mixins.join(",")));
        }
        let implemented = if target.has_explicit_arguments {
            self.type_list(arguments)?
        } else {
            plain
        };
        let implemented = with_types(&self.imported(element)?, &implemented);
        out.push_str(&format!(" implements {implemented} {{"));
        if target.missing == Missing::ThrowException {
            let function = reference("throwOnMissingStub", MOCKITO);
            out.push_str(&format!("{}() {{ {function}(this); }}\n\n", target.name));
        }

        let mut from = class_parameters;
        let mut to = ctx.type_arguments(type_to_mock).to_vec();
        if let Some(alias) = alias {
            from.extend(&ctx.get(alias.element).type_params);
            to.extend(ctx.list(alias.args));
        }
        let substitution = MapSubstitution::from_pairs(&from, &to);
        let members = self.members(class, &substitution);
        let tag = |m: &ElemRef| member::base_element(&ctx, *m).tag();
        for &accessor in members.iter().filter(|m| tag(m) != Tag::Method) {
            let name = self.name(accessor);
            let is_setter = member::is_setter(&ctx, accessor);
            // The name of a setter ends with `=`, until 5.4.5.
            let is_plain = !is_setter || self.version >= V5_4_6;
            let plain = name.trim_end_matches('=');
            if is_private(name) || is_plain && matches!(plain, "hashCode" | "runtimeType") {
                continue;
            }
            if is_setter {
                out.push_str(&self.setter(accessor)?);
            } else if (self.types).is_potentially_non_nullable(member::return_type(&ctx, accessor))
            {
                out.push_str(&self.getter(accessor)?);
            }
        }
        for &method in members.iter().filter(|m| tag(m) == Tag::Method) {
            let name = self.name(method);
            let has_parameters = !member::formal_parameters(&ctx, method).is_empty();
            if is_private(name)
                || matches!(name, "noSuchMethod" | "==")
                || name == "toString" && !has_parameters
                || !self.needs_override(method)
            {
                continue;
            }
            if self.core.is_some_and(|c| exported(&ctx, c, name).is_some())
                && !self.conflicts.iter().any(|c| c == name)
            {
                self.conflicts.push(name.to_owned());
            }
            out.push_str(&self.method(method)?);
        }
        out.push_str(" }\n");
        self.close_scope(&names);
        Ok(out)
    }

    /// `_addFakeClass`.
    fn add_fake(&mut self, name: &str, class: EId<InterfaceElement>) -> Result<()> {
        let ctx = self.ctx;
        let parameters = ctx.interface(class).type_params.clone();
        let (names, bounded, plain) = self.open_scope(&parameters)?;
        let implemented = with_types(&self.imported(class.raw())?, &plain);
        let mut out = format!(
            "{} extends {} implements {implemented} {{{name}({} parent, {} parentInvocation, ) : \
             super(parent, parentInvocation, );\n\n",
            with_types(&format!("class {name}"), &bounded),
            reference("SmartFake", MOCKITO),
            reference("Object", "dart:core"),
            reference("Invocation", "dart:core"),
        );
        if let Some(method) = to_string_method(&ctx, class) {
            out.push_str(&self.method(method)?);
        }
        out.push_str(" }\n");
        self.close_scope(&names);
        self.fakes.push(out);
        self.written.insert(class.raw());
        Ok(())
    }

    // ---- members ----

    fn override_(&self) -> String {
        format!("@{} ", reference("override", "dart:core"))
    }

    /// `as` the type that is returned.
    fn cast(&mut self, code: String, returned: TypeId) -> Result<String> {
        if matches!(
            self.ctx.ty(returned),
            TypeKind::Void | TypeKind::Dynamic | TypeKind::Invalid
        ) {
            return Ok(code);
        }
        Ok(format!("({code} as {})", self.ty(returned)?))
    }

    fn unsupported(&self, name: &str) -> Result<String> {
        if !self.target().unsupported.iter().any(|u| u == name) {
            bail!(
                "mockito cannot generate a valid override for '{name}', as it has a private type"
            );
        }
        let text = "cannot be used without a mockito fallback generator.";
        let text = if self.version < V5_4_0 {
            emit::string(&format!("'{name}' {text}"))
        } else {
            self.uris.style.raw_string(&format!("\"{name}\" {text}"))?
        };
        Ok(format!("throw UnsupportedError({text})"))
    }

    /// Whether the original finds no value for [returned]: a type variable
    /// before 5.4.1.
    fn is_unknown(&self, returned: TypeId) -> bool {
        self.version < V5_4_1
            && matches!(self.ctx.ty(returned), TypeKind::TypeParameter { .. })
            && self.types.is_potentially_non_nullable(returned)
    }

    fn fallback(&self, name: &str) -> Option<ElementId> {
        let mut fallbacks = self.target().fallbacks.iter();
        // The last one of the same name counts, as in a map.
        fallbacks.rfind(|f| f.0 == name).map(|f| f.1.raw())
    }

    /// `_buildOverridingGetter`.
    fn getter(&mut self, getter: ElemRef) -> Result<String> {
        let ctx = self.ctx;
        let name = self.name(getter);
        let returned = member::return_type(&ctx, getter);
        let mut out = self.override_();
        let is_hidden = self.has_private_name(returned);
        if !is_hidden {
            out.push_str(&format!("{} ", self.ty(returned)?));
        }
        out.push_str(&format!("get {name} => "));
        let fallback = self.fallback(name);
        if fallback.is_none() && (is_hidden || self.is_unknown(returned)) {
            out.push_str(&self.unsupported(name)?);
            return Ok(out + self.end);
        }
        let invocation = format!("{}.getter(#{name})", reference("Invocation", "dart:core"));
        let mut named = Vec::new();
        let value = |this: &mut Self, for_stubbing| match fallback {
            Some(function) => this.fallback_code(getter, function),
            None => this.dummy(returned, &invocation, for_stubbing),
        };
        let is_needed = self.types.is_potentially_non_nullable(returned);
        if fallback.is_some() || is_needed {
            named.push(("returnValue".to_owned(), value(self, true)?));
        }
        if self.target().missing == Missing::ReturnDefault {
            named.push(("returnValueForMissingStub".to_owned(), value(self, false)?));
        }
        let code = call(
            "super.noSuchMethod",
            &[],
            std::slice::from_ref(&invocation),
            &named,
        );
        out.push_str(&self.cast(code, returned)?);
        Ok(out + self.end)
    }

    /// `_buildOverridingSetter`.
    fn setter(&mut self, setter: ElemRef) -> Result<String> {
        let ctx = self.ctx;
        let name = self.name(setter).trim_end_matches('=');
        let parameters = member::formal_parameters(&ctx, setter);
        let &[parameter] = parameters.as_slice() else {
            bail!("the setter `{name}` does not have one parameter");
        };
        let ty = member::type_(&ctx, parameter);
        let base = member::base_element(&ctx, setter);
        let parameter = if dump::is_origin_variable(&ctx, base) {
            if self.uris.engine.is_8 {
                "value".to_owned()
            } else {
                format!("_{name}")
            }
        } else {
            self.name(parameter).to_owned()
        };
        let parameter = match parameter.as_str() {
            "_" if self.version >= V5_4_5 => "_value".to_owned(),
            _ => parameter,
        };
        let mut out = format!("{}set {name}(", self.override_());
        let is_hidden = self.has_private_name(ty);
        if !is_hidden {
            out.push_str(&format!("{} ", self.type_with(ty, true, true)?));
        }
        out.push_str(&format!("{parameter}) => "));
        if is_hidden {
            out.push_str(&self.unsupported(&format!("{name}="))?);
            return Ok(out + self.end);
        }
        let invocation = reference("Invocation", "dart:core");
        out.push_str(&format!(
            "super.noSuchMethod({invocation}.setter(#{name}, {parameter}, ), \
             returnValueForMissingStub: null, )"
        ));
        Ok(out + self.end)
    }

    /// `_buildOverridingMethod`.
    fn method(&mut self, method: ElemRef) -> Result<String> {
        let ctx = self.ctx;
        let base = member::base_element(&ctx, method);
        let symbol = self.name(method);
        let name = if dump::is_operator(&ctx, base) {
            format!("operator{symbol}")
        } else {
            symbol.to_owned()
        };
        if symbol == "-"
            && self.uris.engine.is_8
            && member::formal_parameters(&ctx, method).is_empty()
        {
            // The original writes `operatorunary-`.
            bail!("mockito cannot mock a unary minus with this version of analyzer");
        }
        let returned = member::return_type(&ctx, method);
        let type_parameters = member::type_parameters(&ctx, method);
        let (names, bounded, _) = self.open_scope(&type_parameters)?;
        let mut out = self.override_();
        let returns_private = self.has_private_name(returned);
        if !returns_private {
            out.push_str(&format!("{} ", self.ty(returned)?));
        }
        out.push_str(&with_types(&name, &bounded));

        let mut required = Vec::new();
        let mut optional = Vec::new();
        let mut positional_arguments = Vec::new();
        let mut named_arguments = Vec::new();
        let mut has_private = false;
        let mut is_named = false;
        let parameters = member::formal_parameters(&ctx, method);
        let is_optional = |p: &ElemRef| {
            let element = member::base_element(&ctx, *p);
            let formal = element.cast::<dartr_element::FormalParameterElement>();
            formal.is_some_and(|f| ctx.get(f).kind == ParameterKind::Positional)
        };
        let is_merged = self.uris.engine.merges_as_required
            && parameters.iter().any(is_optional)
            && self.merged_from(method).is_some();
        let kept = (self.uris.engine.merged_keeps_defaults)
            .then(|| self.merged_from(method))
            .flatten();
        let kept = kept.map(|m| member::formal_parameters(&ctx, m));
        for parameter in parameters {
            let element = member::base_element(&ctx, parameter);
            let formal = element.cast::<dartr_element::FormalParameterElement>();
            let mut kind = ctx.get(formal.context("a parameter")?).kind;
            if is_merged && kind == ParameterKind::Positional {
                kind = ParameterKind::Required;
            }
            let mut name = self.name(parameter).to_owned();
            if self.version >= V5_4_5 && kind::is_positional(kind) && matches!(&*name, "" | "_") {
                name = format!("_{}", positional_arguments.len());
            }
            has_private |= self.has_private_name(member::type_(&ctx, parameter));
            let position = kind::is_positional(kind).then_some(positional_arguments.len());
            let ty = self.escape_covariance(method, parameter, position)?;
            // Of the method that the merged one is made from.
            let other = kept.as_ref().and_then(|others| {
                if kind::is_named(kind) {
                    let own = self.name(parameter);
                    others.iter().find(|&&o| self.name(o) == own)
                } else {
                    others.get(positional_arguments.len())
                }
            });
            let default = other.map_or(element, |&o| member::base_element(&ctx, o));
            let parameter = Parameter {
                name: name.clone(),
                kind,
                element: Some(default),
            };
            let code = self.parameter(&parameter, ty, true)?;
            if kind::is_required_positional(kind) {
                required.push(code);
            } else {
                optional.push(code);
            }
            if kind::is_positional(kind) {
                positional_arguments.push(name);
            } else {
                is_named = true;
                named_arguments.push((format!("#{name}"), name));
            }
        }
        let parameters = emit::parameters(&required, &optional, is_named);
        out.push_str(&format!("({parameters}) => "));
        let body = if name == "toString" {
            "super.toString()".to_owned()
        } else if self.fallback(symbol).is_none()
            && (returns_private || has_private || self.is_unknown(returned))
        {
            self.unsupported(&name)?
        } else {
            let mut arguments = vec![
                format!("#{symbol}"),
                sequence('[', &positional_arguments, ']'),
            ];
            if !named_arguments.is_empty() {
                arguments.push(emit::map("", &named_arguments));
            }
            let invocation = format!("{}.method", reference("Invocation", "dart:core"));
            let invocation = call(&invocation, &[], &arguments, &[]);
            self.stub(method, symbol, returned, invocation)?
        };
        self.close_scope(&names);
        Ok(out + &body + self.end)
    }

    /// When the analyzer makes this method of the mocked class from several
    /// inherited ones with other types: the first one that it can stand for.
    fn merged_from(&self, method: ElemRef) -> Option<ElemRef> {
        let ctx = &self.ctx;
        let base = member::base_element(ctx, method);
        let lookup = member::lookup_name(ctx, ElemRef::Base(base)).unwrap_or_default();
        let library = ctx.element_data(base).and_then(|d| d.library);
        let name = Name::for_library(ctx, library, &lookup);
        let mut todo = vec![self.target().class];
        let mut seen = HashSet::new();
        while let Some(class) = todo.pop() {
            let interface = self.manager.get_interface(class);
            if !seen.insert(class) || interface.declared.get(&name).is_some() {
                continue;
            }
            if let Some(candidates) = interface.combined_signatures.get(&name) {
                let types = candidates.iter().map(|&c| member::type_(ctx, c));
                let types: Vec<TypeId> = types.collect();
                let is_valid =
                    |t: &&TypeId| types.iter().all(|&o| self.types.is_subtype_of(**t, o));
                let mut valid = candidates.iter().zip(&types).filter(|c| is_valid(&c.1));
                if let Some((&candidate, first)) = valid.next()
                    && !valid.all(|(_, &t)| ctx.dart_eq(t, *first))
                {
                    return Some(candidate);
                }
            }
            let supertype = ctx.element_supertype(class);
            let parents = (supertype.iter())
                .chain(ctx.element_superclass_constraints(class))
                .chain(ctx.element_mixins(class))
                .chain(ctx.element_interfaces(class));
            todo.extend(parents.filter_map(|&p| ctx.interface_element(p)));
        }
        None
    }

    /// The call of `noSuchMethod` for a method.
    fn stub(
        &mut self,
        method: ElemRef,
        name: &str,
        returned: TypeId,
        invocation: String,
    ) -> Result<String> {
        let fallback = self.fallback(name);
        // In this order: it numbers the fake classes.
        let missing = if matches!(self.ctx.ty(returned), TypeKind::Void) {
            Some("null".to_owned())
        } else if self.is_future_of_void(returned) {
            let future = reference("Future", "dart:async");
            Some(format!("{future}<void>.value()"))
        } else if self.target().missing == Missing::ReturnDefault {
            Some(match fallback {
                Some(function) => self.fallback_code(method, function)?,
                None => self.dummy(returned, &invocation, false)?,
            })
        } else {
            None
        };
        let mut named = Vec::new();
        if let Some(function) = fallback {
            let code = self.fallback_code(method, function)?;
            named.push(("returnValue".to_owned(), code));
        } else if self.types.is_potentially_non_nullable(returned) {
            let code = self.dummy(returned, &invocation, true)?;
            named.push(("returnValue".to_owned(), code));
        }
        named.extend(missing.map(|m| ("returnValueForMissingStub".to_owned(), m)));
        let code = call("super.noSuchMethod", &[], &[invocation], &named);
        self.cast(code, returned)
    }

    /// `_fallbackGeneratorCode`.
    fn fallback_code(&mut self, method: ElemRef, function: ElementId) -> Result<String> {
        let ctx = self.ctx;
        let mut positional = Vec::new();
        let mut named = Vec::new();
        for parameter in member::formal_parameters(&ctx, method) {
            let element = member::base_element(&ctx, parameter);
            let formal = element.cast::<dartr_element::FormalParameterElement>();
            let name = self.name(parameter).to_owned();
            if kind::is_positional(ctx.get(formal.context("a parameter")?).kind) {
                positional.push(name);
            } else {
                named.push((name.clone(), name));
            }
        }
        let target = self.imported(function)?;
        let types = member::type_parameters(&ctx, method).into_iter();
        let types = types
            .map(|p| self.variable(p).map(str::to_owned))
            .collect::<Result<Vec<_>>>()?;
        Ok(call(&target, &types, &positional, &named))
    }

    /// `_matchingParameter`, with the text around it.
    fn parameter(&mut self, p: &Parameter, ty: TypeId, force_nullable: bool) -> Result<String> {
        let mut out = String::new();
        if kind::is_required_named(p.kind) {
            out.push_str("required ");
        }
        if !self.has_private_name(ty) {
            out.push_str(&format!("{} ", self.type_with(ty, force_nullable, true)?));
        }
        out.push_str(&p.name);
        let element = p.element.filter(|_| kind::is_optional(p.kind));
        let element = element.filter(|&e| dump::constant_initializer2(&self.ctx, e).is_some());
        if let Some(element) = element {
            let value = self.c.value_of(element);
            let value =
                value.with_context(|| format!("no value for the default of `{}`", p.name))?;
            let source = self.c.source_of(element);
            let declared = member::type_(&self.ctx, ElemRef::Base(element));
            let class = self.ctx.type_element(declared);
            let code = expression(
                self.c,
                &mut self.uris,
                &value,
                source.as_ref(),
                Some(class),
                false,
            );
            let code = code.with_context(|| format!("parameter `{}` causes a problem", p.name))?;
            out.push_str(&format!(" = {code}"));
        }
        Ok(out)
    }

    /// `_escapeCovariance`: the type that [parameter] has in all overridden
    /// methods.
    fn escape_covariance(
        &self,
        method: ElemRef,
        parameter: ElemRef,
        position: Option<usize>,
    ) -> Result<TypeId> {
        let ctx = &self.ctx;
        let mut ty = member::type_(ctx, parameter);
        if !member::is_covariant(ctx, parameter) {
            return Ok(ty);
        }
        let method = member::base_element(ctx, method);
        let library = ctx.element_data(method).and_then(|d| d.library);
        let class = member::enclosing_interface(ctx, ElemRef::Base(method));
        let class = class.context("a method without a class")?;
        let lookup = member::lookup_name(ctx, ElemRef::Base(method)).unwrap_or_default();
        let name = Name::for_library(ctx, library, &lookup);
        let Some(overridden) = self.manager.get_overridden(class, name) else {
            return Ok(ty);
        };
        let own = self.name(parameter);
        let mut todo = VecDeque::from(overridden);
        while let Some(method) = todo.pop_front() {
            if let Some(class) = member::enclosing_interface(ctx, method) {
                todo.extend(self.manager.get_overridden(class, name).unwrap_or_default());
            }
            let mut parameters = member::formal_parameters(ctx, method).into_iter();
            let other = match position {
                Some(position) => parameters.nth(position),
                None => parameters.find(|&p| self.name(p) == own),
            };
            if let Some(other) = other {
                // `identical` in the original. That keeps an alias. Since
                // analyzer 10.2, inherited types are not identical.
                if !self.uris.engine.is_10_2 && self.origin(other) == self.origin(parameter) {
                    continue;
                }
                ty = (self.types).least_upper_bound(ty, member::type_(ctx, other));
            }
        }
        Ok(ty)
    }

    /// The parameter with the code of the type: an overridden one, when
    /// [parameter] has no type.
    fn origin(&self, parameter: ElemRef) -> ElementId {
        let ctx = &self.ctx;
        let base = member::base_element(ctx, parameter);
        let overridden = || {
            let method = ctx.element_data(base)?.enclosing?;
            let own = member::formal_parameters(ctx, ElemRef::Base(method));
            let data = own
                .iter()
                .find(|&&p| member::base_element(ctx, p) == base)?;
            let position = own.iter().position(|p| p == data)?;
            let kind = ctx
                .get(base.cast::<dartr_element::FormalParameterElement>()?)
                .kind;
            let class = member::enclosing_interface(ctx, ElemRef::Base(method))?;
            let library = ctx.element_data(method)?.library;
            let lookup = member::lookup_name(ctx, ElemRef::Base(method))?;
            let name = Name::for_library(ctx, library, &lookup);
            let first = *self.manager.get_overridden(class, name)?.first()?;
            let mut others = member::formal_parameters(ctx, first).into_iter();
            if kind::is_positional(kind) {
                others.nth(position)
            } else {
                others.find(|&p| self.name(p) == self.name(parameter))
            }
        };
        match dump::has_implicit_type(ctx, base)
            .then(overridden)
            .flatten()
        {
            Some(other) => self.origin(other),
            None => base,
        }
    }

    // ---- dummy values ----

    /// `_dummyValue`. [for_stubbing]: the value is only the `returnValue`,
    /// which may then be a subtype of a sealed class, since 5.9.0.
    fn dummy(&mut self, ty: TypeId, invocation: &str, for_stubbing: bool) -> Result<String> {
        let ctx = self.ctx;
        if self.types.is_nullable(ty) {
            return Ok("null".to_owned());
        }
        let (class, arguments) = match *ctx.ty(ty) {
            TypeKind::Function(function) => {
                return self.dummy_function(&function, invocation, for_stubbing);
            }
            TypeKind::Record { .. } if self.version < V5_4_2 => {
                return self.dummy_at_runtime(ty, invocation);
            }
            TypeKind::Record {
                positional, named, ..
            } => {
                let mut fields = Vec::new();
                for &field in ctx.list(positional) {
                    fields.push(self.dummy(field, invocation, for_stubbing)?);
                }
                let is_single = fields.len() == 1 && named.is_empty();
                for field in ctx.list(named) {
                    let value = self.dummy(field.ty, invocation, for_stubbing)?;
                    fields.push(format!("{}: {value}", ctx.name_str(field.name)));
                }
                let comma = if is_single { "," } else { "" };
                return Ok(format!("({}{comma})", fields.join(", ")));
            }
            TypeKind::Interface { element, args, .. } => (element, ctx.list(args)),
            TypeKind::Invalid | TypeKind::Never(_) => return Ok("null".to_owned()),
            _ if self.version < V5_4_1 => return Ok("null".to_owned()),
            _ => return self.dummy_at_runtime(ty, invocation),
        };
        let types = |this: &mut Self| this.type_list(arguments);
        Ok(if ctx.is_dart_core_bool(ty) {
            "false".to_owned()
        } else if ctx.is_dart_core_double(ty) {
            "0.0".to_owned()
        } else if ctx.is_dart_core_function(ty) {
            "() {}".to_owned()
        } else if ctx.is_dart_async_future(ty) || ctx.is_dart_async_future_or(ty) {
            return self.dummy_future(arguments[0], invocation, for_stubbing);
        } else if ctx.is_dart_core_int(ty) || ctx.is_dart_core_num(ty) {
            "0".to_owned()
        } else if ctx.is_dart_core_iterable(ty) || ctx.is_dart_core_list(ty) {
            with_types("", &types(self)?) + "[]"
        } else if ctx.is_dart_core_map(ty) || ctx.is_dart_core_set(ty) {
            with_types("", &types(self)?) + "{}"
        } else if ctx.is_dart_async_stream(ty) {
            let stream = reference("Stream", "dart:async");
            with_types(&stream, &types(self)?) + ".empty()"
        } else if let Some(code) = self.protobuf(class)? {
            code
        } else if self.version < V5_4_3 && ctx.is_dart_core_string(ty) {
            "''".to_owned()
        } else if self.is_typed_data(class) {
            let name = name_of(&ctx, class.raw());
            format!("{}(0)", reference(name, "dart:typed_data"))
        } else if self.version >= V5_6_1 && is_dart_core(&ctx, class, "RegExp") {
            format!("{}('')", reference("RegExp", "dart:core"))
        } else if self.version >= V5_6_1 && is_dart_core(&ctx, class, "MapEntry") {
            let entry = with_types(&reference("MapEntry", "dart:core"), &types(self)?);
            let key = self.dummy(arguments[0], invocation, for_stubbing)?;
            format!(
                "{entry}({key}, {}, )",
                self.dummy(arguments[1], invocation, for_stubbing)?
            )
        } else if self.version >= V5_7_0 && self.is_js_interop(class) {
            return self.dummy_at_runtime(ty, invocation);
        } else if self.version >= V5_9_0 && self.is_fixnum(class) {
            let element = class.raw();
            let target = if self.uris.knows(element) {
                self.imported(element)?
            } else {
                let library = self.library_uri(element);
                reference(name_of(&ctx, element), library)
            };
            format!("{target}.ZERO")
        } else {
            return self.dummy_implementing(ty, class, invocation, for_stubbing);
        })
    }

    fn library_uri(&self, element: ElementId) -> &'x str {
        let library = self.ctx.element_data(element).and_then(|d| d.library);
        library.map_or("", |l| dump::library_uri(&self.ctx, l))
    }

    /// `isProtobufEnum` and `isProtobufMessage`, since 5.9.0: the value of a
    /// direct subclass of the classes of protobuf.
    fn protobuf(&self, class: EId<InterfaceElement>) -> Result<Option<String>> {
        let ctx = &self.ctx;
        if self.version < V5_9_0 || class.raw().tag() != Tag::Class {
            return Ok(None);
        }
        let supertype = ctx.element_supertype(class);
        let Some(base) = supertype.and_then(|t| ctx.interface_element(t)) else {
            return Ok(None);
        };
        let value = match name_of(ctx, base.raw()) {
            "ProtobufEnum" => ".values.first",
            "GeneratedMessage" => "()",
            _ => return Ok(None),
        };
        if self.library_uri(base.raw()) != PROTOBUF {
            return Ok(None);
        }
        let uri = self.library_uri(class.raw());
        if uri.starts_with("file:") {
            bail!("a protobuf class outside of `lib/` is not supported");
        }
        let target = reference(name_of(ctx, class.raw()), uri);
        Ok(Some(target + value))
    }

    /// `_isFixnumType`.
    fn is_fixnum(&self, class: EId<InterfaceElement>) -> bool {
        matches!(name_of(&self.ctx, class.raw()), "Int32" | "Int64")
            && self.library_uri(class.raw()).starts_with("package:fixnum/")
    }

    /// `isJSInteropType`: an extension type of `dart:js_interop`, or of such a
    /// type.
    fn is_js_interop(&self, class: EId<InterfaceElement>) -> bool {
        let ctx = &self.ctx;
        let mut next = Some(class);
        let mut seen = HashSet::new();
        while let Some(class) = next {
            let Some(ty) = class.raw().cast::<ExtensionTypeElement>() else {
                break;
            };
            if !seen.insert(class) {
                break;
            }
            let uri = self.library_uri(class.raw());
            if matches!(uri, "dart:js_interop" | "dart:js_interop_unsafe") {
                return true;
            }
            next = ctx.interface_element(ctx.extension_type_representation(ty));
        }
        false
    }

    /// `isDartTypedDataSealed`.
    fn is_typed_data(&self, class: EId<InterfaceElement>) -> bool {
        if self.version < V5_4_0 && name_of(&self.ctx, class.raw()) == "ByteData" {
            return false;
        }
        self.ctx.element_library_name(class.raw()) == Some("dart.typed_data")
            && matches!(
                name_of(&self.ctx, class.raw()),
                "Float32List"
                    | "Float64List"
                    | "Int8List"
                    | "Int16List"
                    | "Int32List"
                    | "Int64List"
                    | "Uint8List"
                    | "Uint16List"
                    | "Uint32List"
                    | "Uint64List"
                    | "ByteData"
            )
    }

    fn dummy_future(
        &mut self,
        argument: TypeId,
        invocation: &str,
        for_stubbing: bool,
    ) -> Result<String> {
        let ctx = self.ctx;
        let is_non_nullable = self.types.is_potentially_non_nullable(argument);
        let future = reference("Future", "dart:async");
        let value = format!("{future}<{}>.value", self.ty(argument)?);
        if !is_non_nullable {
            return Ok(format!("{value}()"));
        }
        if self.version < V5_4_0 || !matches!(ctx.ty(argument), TypeKind::TypeParameter { .. }) {
            let value_of = self.dummy(argument, invocation, for_stubbing)?;
            return Ok(format!("{value}({value_of})"));
        }
        let class = exported(
            &ctx,
            ctx.library_by_uri("dart:async").context("no dart:async")?,
            "Future",
        );
        let class = class.and_then(|c| c.cast::<InterfaceElement>());
        let class = class.context("no class Future")?;
        let future_type = ctx.interface_type(class, &[argument], Nullability::None);
        if self.version < V5_4_1 {
            return self.dummy_implementing(future_type, class, invocation, false);
        }
        let ty = self.ty(argument)?;
        let or_null = reference("dummyValueOrNull", DUMMIES);
        let if_not_null = reference("ifNotNull", DUMMIES);
        Ok(format!(
            "{if_not_null}({or_null}<{ty}>(this, {invocation}, ), ({ty} v) => {value}(v), ) ?? {}",
            self.dummy_implementing(future_type, class, invocation, false)?
        ))
    }

    /// `_dummyValueFallbackToRuntime`.
    fn dummy_at_runtime(&mut self, ty: TypeId, invocation: &str) -> Result<String> {
        let function = reference("dummyValue", DUMMIES);
        Ok(format!(
            "{function}<{}>(this, {invocation}, )",
            self.ty(ty)?
        ))
    }

    /// `_dummyFunctionValue`.
    fn dummy_function(
        &mut self,
        f: &FunctionTypeData,
        invocation: &str,
        for_stubbing: bool,
    ) -> Result<String> {
        let ctx = self.ctx;
        let type_parameters = ctx.list(f.type_params);
        let (names, bounded, _) = self.open_scope(type_parameters)?;
        let mut required = Vec::new();
        let mut optional = Vec::new();
        let mut is_named = false;
        for (i, p) in ctx.list(f.params).iter().enumerate() {
            let name = p.name.map(|n| ctx.name_str(n)).filter(|n| !n.is_empty());
            let name = name.filter(|&n| n != "_" || self.version < V5_4_5);
            let element = p.element.map(|e| member::base_element(&ctx, e));
            let parameter = Parameter {
                name: name.map_or_else(|| format!("__p{i}"), str::to_owned),
                kind: p.kind,
                element,
            };
            let code = self.parameter(
                &parameter,
                p.ty,
                self.version >= V5_4_3 && kind::is_optional(p.kind),
            )?;
            is_named |= kind::is_named(p.kind);
            if kind::is_required_positional(p.kind) {
                required.push(code);
            } else {
                optional.push(code);
            }
        }
        let parameters = emit::parameters(&required, &optional, is_named);
        let head = format!("{}({parameters})", with_types("", &bounded));
        let out = if matches!(ctx.ty(f.ret), TypeKind::Void) {
            format!("{head} {{  }} ")
        } else {
            let value = self.dummy(f.ret, invocation, for_stubbing)?;
            format!("{head} => {value}")
        };
        self.close_scope(&names);
        Ok(out)
    }

    /// `_dummyValueImplementing`.
    fn dummy_implementing(
        &mut self,
        ty: TypeId,
        class: EId<InterfaceElement>,
        invocation: &str,
        for_stubbing: bool,
    ) -> Result<String> {
        let ctx = self.ctx;
        let e = class.raw();
        match e.tag() {
            Tag::Enum => {
                let mut fields = ctx.interface(class).fields.iter();
                let first = fields.find(|f| dump::is_enum_constant(&ctx, f.raw()));
                let first = first.context("an enum without values")?;
                Ok(format!("{}.{}", self.ty(ty)?, name_of(&ctx, first.raw())))
            }
            Tag::Class if for_stubbing && self.version >= V5_9_0 && dump::is_sealed(&ctx, e) => {
                let subtype = (self.implementable_subtype(ty, false, &[]))
                    .or_else(|| self.implementable_subtype(ty, true, &[]));
                match subtype {
                    Some(subtype) => {
                        let class = ctx.interface_element(subtype).context("a subtype")?;
                        self.dummy_implementing(subtype, class, invocation, false)
                    }
                    None => self.dummy_at_runtime(ty, invocation),
                }
            }
            Tag::Class
                if self.version >= V5_4_2
                    && (dump::is_base(&ctx, e)
                        || dump::is_final(&ctx, e)
                        || dump::is_sealed(&ctx, e)) =>
            {
                self.dummy_at_runtime(ty, invocation)
            }
            Tag::Class | Tag::Mixin => {
                let known = self.fake_names.iter().find(|f| f.0 == e);
                let name = match known {
                    Some((_, name)) => name.clone(),
                    None => {
                        let count = self.fake_names.len();
                        let name = format!("_Fake{}_{count}", name_of(&ctx, e));
                        self.fake_names.push((e, name.clone()));
                        name
                    }
                };
                if !self.written.contains(&e) {
                    self.add_fake(&name, class)?;
                }
                let types = self.type_list(ctx.type_arguments(ty))?;
                Ok(format!(
                    "{}(this, {invocation}, )",
                    with_types(&name, &types)
                ))
            }
            Tag::ExtensionType if self.version >= V5_4_5 => {
                // Not that of [ty]: the type arguments are lost.
                let erased = (self.types).extension_type_erasure(dump::this_type(&ctx, class));
                if self.has_private_name(erased) {
                    self.dummy_at_runtime(ty, invocation)
                } else {
                    let value = self.dummy(erased, invocation, for_stubbing)?;
                    if self.version < V5_8_1 {
                        return Ok(value);
                    }
                    Ok(format!("({value} as {})", self.ty(ty)?))
                }
            }
            _ => bail!("{} is not an enum, a class or a mixin", display(&ctx, ty)),
        }
    }

    /// `_implementableSubtypeOfSealed`: a subtype that can be faked, or a
    /// value of which exists.
    fn implementable_subtype(
        &self,
        sealed: TypeId,
        allow_enums: bool,
        visited: &[EId<InterfaceElement>],
    ) -> Option<TypeId> {
        let ctx = &self.ctx;
        let element = ctx.interface_element(sealed)?;
        let visited = [visited, &[element]].concat();
        for candidate in direct_subtypes_of_sealed(ctx, element) {
            let e = candidate.raw();
            if visited.contains(&candidate)
                || is_private(name_of(ctx, e))
                || !ctx.interface(candidate).type_params.is_empty()
            {
                continue;
            }
            let ty = dump::this_type(ctx, candidate);
            if !self.types.is_subtype_of(ty, sealed) {
                continue;
            }
            match e.tag() {
                Tag::Enum if allow_enums => return Some(ty),
                Tag::Class if dump::is_sealed(ctx, e) => {
                    let subtype = self.implementable_subtype(ty, allow_enums, &visited);
                    if subtype.is_some() {
                        return subtype;
                    }
                }
                Tag::Class if !dump::is_base(ctx, e) && !dump::is_final(ctx, e) => {
                    return Some(ty);
                }
                _ => {}
            }
        }
        None
    }

    // ---- types ----

    /// `_withTypeParameters`: the names of [parameters], which must be passed
    /// to [Self::close_scope], then with and without their bounds.
    #[allow(clippy::type_complexity)]
    fn open_scope(
        &mut self,
        parameters: &[EId<TypeParameterElement>],
    ) -> Result<(Vec<String>, Vec<String>, Vec<String>)> {
        let ctx = self.ctx;
        let mut names = Vec::new();
        for &parameter in parameters {
            let base = name_of(&ctx, parameter.raw());
            let mut names_ =
                std::iter::once(base.to_owned()).chain((1..).map(|i| format!("{base}{i}")));
            let is_free = |n: &String| self.version < V5_4_1 || !self.used.contains(n);
            let name = names_.find(is_free).expect("a free name");
            self.used.insert(name.clone());
            names.push(name);
        }
        let scope = parameters.iter().copied().zip(names.iter().cloned());
        self.scopes.push(scope.collect());
        let mut bounded = Vec::new();
        for (&parameter, name) in parameters.iter().zip(&names) {
            bounded.push(match ctx.type_parameter_bound(parameter) {
                Some(bound) => format!("{name} extends {}", self.ty(bound)?),
                None => name.clone(),
            });
        }
        Ok((names.clone(), bounded, names))
    }

    fn close_scope(&mut self, names: &[String]) {
        self.scopes.pop();
        for name in names {
            self.used.remove(name);
        }
    }

    /// `_lookupTypeParameter`.
    fn variable(&self, parameter: EId<TypeParameterElement>) -> Result<&str> {
        if self.version < V5_4_1 {
            return Ok(name_of(&self.ctx, parameter.raw()));
        }
        let found = self.scopes.iter().rev().find_map(|s| s.get(&parameter));
        let name = || name_of(&self.ctx, parameter.raw());
        (found.map(String::as_str))
            .with_context(|| format!("the type parameter `{}` is not in scope", name()))
    }

    fn imported(&mut self, element: ElementId) -> Result<String> {
        let name = name_of(&self.ctx, element);
        let uri = self.uris.of(&self.ctx, element)?;
        Ok(uri.map_or_else(|| name.to_owned(), |uri| reference(name, &uri)))
    }

    fn type_list(&mut self, types: &[TypeId]) -> Result<Vec<String>> {
        types.iter().map(|&t| self.ty(t)).collect()
    }

    fn ty(&mut self, ty: TypeId) -> Result<String> {
        self.type_with(ty, false, false)
    }

    /// `_typeReference`.
    fn type_with(
        &mut self,
        ty: TypeId,
        force_nullable: bool,
        override_void: bool,
    ) -> Result<String> {
        let ctx = self.ctx;
        let question = |is_nullable: bool| if is_nullable { "?" } else { "" };
        let is_nullable = |this: &Self| force_nullable || this.types.is_nullable(ty);
        Ok(match *ctx.ty(ty) {
            TypeKind::Void if override_void && self.version >= V5_4_0 => "dynamic".to_owned(),
            TypeKind::Void => "void".to_owned(),
            // Before 5.4.1 this is the name that the analyzer has for it.
            TypeKind::Invalid if self.version < V5_4_1 && self.has_invalid_type => {
                "InvalidType".to_owned()
            }
            TypeKind::Dynamic | TypeKind::Invalid => "dynamic".to_owned(),
            TypeKind::Never(_) => "Never".to_owned(),
            TypeKind::Unknown => bail!("unknown type"),
            TypeKind::Interface {
                element,
                args,
                nullability,
                ..
            } => {
                let is_nullable = (self.version < V5_4_0 || !ctx.is_dart_core_null(ty))
                    && (force_nullable || nullability == Nullability::Question);
                let name = self.imported(element.raw())?;
                let types = self.type_list(ctx.list(args))?;
                with_types(&name, &types) + question(is_nullable)
            }
            TypeKind::Function(function) => {
                let alias = function.alias.map(|a| *ctx.alias(a));
                let alias = alias.filter(|a| !is_private(name_of(&ctx, a.element.raw())));
                if let Some(alias) = alias {
                    let name = self.imported(alias.element.raw())?;
                    let types = self.type_list(ctx.list(alias.args))?;
                    return Ok(with_types(&name, &types) + question(is_nullable(self)));
                }
                let is_nullable = force_nullable || self.types.is_potentially_nullable(ty);
                self.function_type(&function)? + question(is_nullable)
            }
            TypeKind::TypeParameter { param, .. } => {
                let name = self.variable(param)?.to_owned();
                name + question(is_nullable(self))
            }
            TypeKind::Record {
                positional, named, ..
            } => {
                if self.version < V5_4_2 {
                    bail!("record types need mockito 5.4.2 or later");
                }
                let fields = self.type_list(ctx.list(positional))?;
                let mut out = format!("({}", fields.join(", "));
                if !named.is_empty() {
                    if !fields.is_empty() {
                        out.push_str(", ");
                    }
                    let mut all = Vec::new();
                    for field in ctx.list(named) {
                        all.push(format!(
                            "{} {}",
                            self.ty(field.ty)?,
                            ctx.name_str(field.name)
                        ));
                    }
                    out.push_str(&format!("{{{}}}", all.join(", ")));
                } else if fields.len() == 1 {
                    out.push(',');
                }
                out + ")" + question(is_nullable(self))
            }
        })
    }

    /// `FunctionType` of code_builder.
    fn function_type(&mut self, f: &FunctionTypeData) -> Result<String> {
        let ctx = self.ctx;
        let (names, bounded, _) = self.open_scope(ctx.list(f.type_params))?;
        let returned = self.ty(f.ret)?;
        let (mut required, mut optional) = (Vec::new(), Vec::new());
        let (mut required_named, mut named) = (Vec::new(), Vec::new());
        // The original asks for the types in this order.
        for p in ctx.list(f.params) {
            let ty = self.ty(p.ty)?;
            let name = p.name.map_or("", |n| ctx.name_str(n));
            if kind::is_required_positional(p.kind) {
                required.push(ty);
            } else if kind::is_optional_positional(p.kind) {
                optional.push(ty);
            } else if kind::is_required_named(p.kind) {
                required_named.push(format!("required {ty} {name}"));
            } else {
                named.push(format!("{ty} {name}"));
            }
        }
        self.close_scope(&names);
        let count = required.len() + optional.len() + required_named.len() + named.len();
        let comma = if count > 1 { ", " } else { "" };
        let mut out = format!("{returned} Function{}(", with_types("", &bounded));
        out.push_str(&required.join(", "));
        required_named.extend(named);
        if !required.is_empty() && count > 1 {
            out.push_str(", ");
        }
        if !optional.is_empty() {
            out.push_str(&format!("[{}{comma}]", optional.join(", ")));
        } else if !required_named.is_empty() {
            out.push_str(&format!("{{{}{comma}}}", required_named.join(", ")));
        }
        Ok(out + ")")
    }
}
