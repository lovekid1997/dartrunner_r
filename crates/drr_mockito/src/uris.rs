//! Where the types of a mock are imported from: `_TypeVisitor`,
//! `_resolveAssetUris` and `_findExportOf` of `lib/src/builder.dart`.

use std::collections::{HashMap, HashSet};

use anyhow::{Context, Result, bail};
use dartr_element::{
    AliasId, Ctx, DirectiveUri, EId, ElemRef, ElementId, FormalParameterElement, FunctionTypeData,
    InterfaceElement, LibraryElement, Tag, TypeAliasElement, TypeId, TypeKind,
    TypeParameterElement,
};
use dartr_link::dump;
use dartr_typesystem::{TypeExt, lookup, member};
use drr_core::constants::{Constants, Value, class_of};
use drr_core::element::exported;
use drr_core::emit::CodeBuilder;
use drr_core::package::decode_uri;
use drr_core::revive::revive;

use crate::Engine;
use crate::Version::{self, *};
use crate::targets::{Target, name_of};

/// The URIs of all types that a mock can use.
pub struct Uris<'c, 'a> {
    constants: &'c Constants<'a>,
    pub version: Version,
    pub engine: Engine,
    pub style: CodeBuilder,
    /// The elements that the original has seen. It fails for others.
    elements: HashSet<ElementId>,
    /// In order: the first one with an import that has the type counts.
    libraries: Vec<EId<LibraryElement>>,
    imported: Vec<EId<LibraryElement>>,
    seen: HashMap<EId<InterfaceElement>, Vec<TypeId>>,
    /// The same, since 5.4.5.
    seen_types: Vec<TypeId>,
    /// A default value for which the original fails.
    pub problem: Option<&'static str>,
    known: HashMap<ElementId, String>,
    /// The package folder, and the folder of the output in it.
    root: String,
    folder: String,
}

impl<'c, 'a> Uris<'c, 'a> {
    pub fn new(
        constants: &'c Constants<'a>,
        targets: &[Target],
        root: String,
        output: &str,
        version: Version,
        engine: Engine,
        style: CodeBuilder,
    ) -> Uris<'c, 'a> {
        let ctx = constants.ctx();
        let mut out = Uris {
            constants,
            version,
            engine,
            style,
            elements: HashSet::new(),
            libraries: Vec::new(),
            imported: Vec::new(),
            seen: HashMap::new(),
            seen_types: Vec::new(),
            problem: None,
            known: HashMap::new(),
            root,
            folder: output.rsplit_once('/').map_or("", |f| f.0).to_owned(),
        };
        for target in targets {
            out.add_types_from(&ctx, target.class_type);
            for &mixin in &target.mixins {
                out.add_types_from(&ctx, mixin);
            }
        }
        let functions = targets.iter().flat_map(|t| &t.fallbacks);
        out.elements.extend(functions.map(|f| f.1.raw()));
        for &library in &out.libraries {
            let fragment = ctx.fragment(ctx.get(library).first_fragment());
            for import in &fragment.library_imports {
                if let DirectiveUri::Library { library, .. } = &import.directive.uri
                    && !out.imported.contains(library)
                {
                    out.imported.push(*library);
                }
            }
        }
        out
    }

    /// The library of a type or of an alias.
    fn add_library(&mut self, ctx: &Ctx<'_>, element: ElementId) {
        let library = ctx.element_data(element).and_then(|d| d.library);
        if let Some(library) = library
            && !self.libraries.contains(&library)
        {
            self.libraries.push(library);
        }
    }

    /// `addTypesFrom` since 5.4.5: also of records, and with the aliases.
    fn add_all_types_from(&mut self, ctx: &Ctx<'_>, ty: TypeId) {
        let alias = ctx.type_alias(ty).map(|a| ctx.alias(a).element);
        if self.seen_types.iter().any(|&t| ctx.dart_eq(t, ty)) {
            if let Some(alias) = alias {
                self.visit_alias(ctx, alias);
            }
            return;
        }
        self.seen_types.push(ty);
        let class = match *ctx.ty(ty) {
            TypeKind::Interface { element, .. } => Some(element),
            _ => None,
        };
        if let Some(class) = class {
            self.add_library(ctx, class.raw());
        }
        if let TypeKind::TypeParameter { param, .. } = *ctx.ty(ty) {
            self.add_library(ctx, param.raw());
            self.visit_type_parameter(ctx, param);
        }
        if let Some(alias) = alias {
            self.add_library(ctx, alias.raw());
        }
        if let Some(class) = class {
            self.visit_class(ctx, class);
        }
        if let Some(alias) = alias {
            self.visit_alias(ctx, alias);
        }
        match *ctx.ty(ty) {
            TypeKind::Interface { .. } => {
                for &argument in ctx.type_arguments(ty) {
                    self.add_all_types_from(ctx, argument);
                }
                for supertype in ctx.all_supertypes(ty) {
                    self.add_all_types_from(ctx, supertype);
                }
            }
            TypeKind::Record {
                positional, named, ..
            } => {
                for &field in ctx.list(positional) {
                    self.add_all_types_from(ctx, field);
                }
                for field in ctx.list(named) {
                    self.add_all_types_from(ctx, field.ty);
                }
            }
            _ => {}
        }
    }

    /// `visitTypeAliasElement` since 5.4.5.
    fn visit_alias(&mut self, ctx: &Ctx<'_>, alias: EId<TypeAliasElement>) {
        if let Some(ty) = ctx.get(alias).aliased_type.get() {
            self.add_type(ctx, ty);
        }
        self.elements.insert(alias.raw());
        for &parameter in &ctx.get(alias).type_params {
            self.visit_type_parameter(ctx, parameter);
        }
    }

    fn add_types_from(&mut self, ctx: &Ctx<'_>, ty: TypeId) {
        if self.version >= V5_4_5 {
            return self.add_all_types_from(ctx, ty);
        }
        let TypeKind::Interface { element, alias, .. } = *ctx.ty(ty) else {
            return;
        };
        // An alias is equal to its type, and so does not count then.
        let seen = self.seen.entry(element).or_default();
        if seen.iter().any(|&t| ctx.dart_eq(t, ty)) {
            return;
        }
        seen.push(ty);
        let library = ctx.element_data(element.raw()).and_then(|d| d.library);
        if let Some(library) = library
            && !self.libraries.contains(&library)
        {
            self.libraries.push(library);
        }
        self.visit_class(ctx, element);
        if let Some(alias) = alias.filter(|_| self.version >= V5_4_0) {
            // Only the name: not the bounds of its type parameters.
            self.elements.insert(ctx.alias(alias).element.raw());
        }
        for &argument in ctx.type_arguments(ty) {
            self.add_types_from(ctx, argument);
        }
        for supertype in ctx.all_supertypes(ty) {
            self.add_types_from(ctx, supertype);
        }
    }

    fn visit_class(&mut self, ctx: &Ctx<'_>, class: EId<InterfaceElement>) {
        if class.raw().tag() != Tag::ExtensionType {
            self.elements.insert(class.raw());
        }
        let data = ctx.interface(class);
        for setter in &data.setters {
            self.visit_parameters(ctx, setter.raw());
        }
        for &field in &data.fields {
            self.add_type(ctx, member::type_(ctx, ElemRef::Base(field.raw())));
        }
        for constructor in &data.constructors {
            self.visit_parameters(ctx, constructor.raw());
        }
        for method in &data.methods {
            let method = method.raw();
            self.add_type(ctx, member::return_type(ctx, ElemRef::Base(method)));
            for parameter in member::type_parameters(ctx, ElemRef::Base(method)) {
                self.visit_type_parameter(ctx, parameter);
            }
            self.visit_parameters(ctx, method);
        }
        for &parameter in &data.type_params {
            self.visit_type_parameter(ctx, parameter);
        }
    }

    fn visit_type_parameter(&mut self, ctx: &Ctx<'_>, parameter: EId<TypeParameterElement>) {
        if let Some(bound) = ctx.type_parameter_bound(parameter) {
            self.add_type(ctx, bound);
        }
    }

    fn visit_parameters(&mut self, ctx: &Ctx<'_>, executable: ElementId) {
        for parameter in member::formal_parameters(ctx, ElemRef::Base(executable)) {
            let ty = member::type_(ctx, parameter);
            let element = member::base_element(ctx, parameter);
            if matches!(
                element.tag(),
                Tag::FieldFormalParameter | Tag::SuperFormalParameter
            ) {
                // Only the parameters of `this.f(int x)` count.
                if let TypeKind::Function(function) = *ctx.ty(ty) {
                    self.visit_function(ctx, &function);
                }
                continue;
            }
            self.add_type(ctx, ty);
            self.visit_default(ctx, element);
        }
    }

    fn visit_default(&mut self, ctx: &Ctx<'_>, parameter: ElementId) {
        let parameter = parameter.cast::<FormalParameterElement>();
        if let Some(parameter) = parameter
            && dump::constant_initializer2(ctx, parameter.raw()).is_some()
        {
            match self.constants.value_of(parameter.raw()) {
                Some(value) => self.add_types_of(ctx, &value),
                None => self.problem = Some("an error"),
            }
        }
    }

    fn visit_function(&mut self, ctx: &Ctx<'_>, function: &FunctionTypeData) {
        for &parameter in ctx.list(function.type_params) {
            self.visit_type_parameter(ctx, parameter);
        }
        for parameter in ctx.list(function.params) {
            self.add_type(ctx, parameter.ty);
        }
    }

    fn add_type(&mut self, ctx: &Ctx<'_>, ty: TypeId) {
        let alias = ctx.type_alias(ty).map(|a: AliasId| *ctx.alias(a));
        let has_arguments = self.version >= V5_4_2;
        for &argument in (alias.iter())
            .filter(|_| has_arguments)
            .flat_map(|a| ctx.list(a.args))
        {
            self.add_type(ctx, argument);
        }
        match *ctx.ty(ty) {
            TypeKind::Interface { element, args, .. } => {
                let is_new = self.elements.insert(element.raw());
                for &argument in ctx.list(args) {
                    self.add_type(ctx, argument);
                }
                if is_new {
                    for &parameter in &ctx.interface(element).type_params {
                        self.visit_type_parameter(ctx, parameter);
                    }
                    if let Some(method) = to_string_method(ctx, element) {
                        for parameter in member::formal_parameters(ctx, method) {
                            let ty = member::type_(ctx, parameter);
                            if let TypeKind::Interface { element, .. } = *ctx.ty(ty) {
                                self.visit_class(ctx, element);
                            }
                        }
                    }
                }
                if self.version >= V5_4_0
                    && ctx.is_dart_async_future_or(ty)
                    && let Some(future) = ctx.library_by_uri("dart:async")
                {
                    self.elements.extend(exported(ctx, future, "Future"));
                }
            }
            TypeKind::Function(function) => {
                self.add_type(ctx, function.ret);
                self.visit_function(ctx, &function);
                self.elements.extend(alias.map(|a| a.element.raw()));
            }
            TypeKind::Record {
                positional, named, ..
            } => {
                for &field in ctx.list(positional) {
                    self.add_type(ctx, field);
                }
                for field in ctx.list(named) {
                    self.add_type(ctx, field.ty);
                }
            }
            _ => {}
        }
    }

    /// `_addTypesFromConstant`.
    fn add_types_of(&mut self, ctx: &Ctx<'_>, value: &Value) {
        if value.is_null()
            || value.to_bool_value().is_some()
            || value.to_int_value().is_some()
            || value.to_double_value().is_some()
            || value.to_string_value().is_some()
            || value.to_type_value().is_some()
        {
            return;
        }
        if let Some(list) = value.to_list_value() {
            list.iter().for_each(|v| self.add_types_of(ctx, v));
        } else if let Some(set) = value.to_set_value() {
            set.iter().for_each(|v| self.add_types_of(ctx, v));
        } else if let Some(map) = value.to_map_value() {
            for (key, value) in map.iter() {
                self.add_types_of(ctx, key);
                self.add_types_of(ctx, value);
            }
        } else if value.to_symbol_value().is_some() {
            self.problem = Some("a symbol");
        } else if value.to_record_value().is_some() {
            self.problem = Some("a record");
        } else if let Some(function) = value.to_function_value() {
            self.elements.insert(function.raw());
        } else if class_of(ctx, value).is_some() {
            // An error is only one when the value is written.
            if let Ok(revived) = revive(self.constants, value, self.engine.reads_parts) {
                for (_, argument) in &revived.arguments {
                    self.add_types_of(ctx, argument);
                }
            }
            self.add_type(ctx, value.ty);
        }
    }

    /// `_typeImport`: `None` for an element without a library.
    pub fn of(&mut self, ctx: &Ctx<'_>, element: ElementId) -> Result<Option<String>> {
        let Some(library) = ctx.element_data(element).and_then(|d| d.library) else {
            return Ok(None);
        };
        if element.tag() == Tag::TypeParameter {
            return Ok(None);
        }
        if let Some(uri) = self.known.get(&element) {
            return Ok(Some(uri.clone()));
        }
        let name = name_of(ctx, element);
        if !self.elements.contains(&element) {
            bail!("mockito does not know where `{name}` is from");
        }
        let library_name = name_of(ctx, library.raw());
        let own = dump::library_uri(ctx, library);
        let uri = if own.starts_with("dart:") && !library_name.starts_with("dart._") {
            own.to_owned()
        } else {
            let mut imported = self.imported.iter();
            let exporting = imported.find(|&&l| exported(ctx, l, name) == Some(element));
            self.path_of(dump::library_uri(ctx, *exporting.unwrap_or(&library)))?
        };
        self.known.insert(element, uri.clone());
        Ok(Some(uri))
    }

    /// The URI in the output: relative for a file that is not in `lib/`.
    fn path_of(&self, uri: &str) -> Result<String> {
        let Some(path) = uri.strip_prefix("file://").map(decode_uri) else {
            return Ok(uri.to_owned());
        };
        let path = path.strip_prefix(&format!("{}/", self.root));
        let path = path.with_context(|| format!("{uri} is not in this package"))?;
        let mut from: Vec<&str> = self.folder.split('/').filter(|s| !s.is_empty()).collect();
        let mut to: Vec<&str> = path.split('/').collect();
        while !from.is_empty() && from.first() == to.first() && to.len() > 1 {
            from.remove(0);
            to.remove(0);
        }
        Ok(format!("{}{}", "../".repeat(from.len()), to.join("/")))
    }
}

/// `lookUpMethod('toString')`, when it has parameters.
pub fn to_string_method(ctx: &Ctx<'_>, class: EId<InterfaceElement>) -> Option<ElemRef> {
    let library = ctx.element_data(class.raw())?.library?;
    let method = lookup::look_up_method(ctx, class.upcast(), "toString", library)?;
    let method = ElemRef::Base(method.raw());
    (!member::formal_parameters(ctx, method).is_empty()).then_some(method)
}
