//! Questions about types. Ported from the helpers at the end of
//! `retrofit_generator/lib/src/generator.dart`.

use crate::Version::{self, *};
use anyhow::{Context, Result, bail};
use dartr_element::{Ctx, EId, ElementId, InterfaceElement, Tag, TypeId, TypeKind};
use dartr_link::dump;
use dartr_typesystem::{TypeExt, lookup};
use drr_core::constants::{Constants, peek};
use drr_core::element::{all_supertypes, display, has_question, interface_of, is_named};
use drr_core::emit::CodeBuilder;
use drr_core::source::Writes;

const BUILT_LIST: &str = "package:built_collection/src/list.dart";
const BUILT_MAP: &str = "package:built_collection/src/map.dart";
const PROTOBUF: &str = "package:protobuf/protobuf.dart";

#[derive(Clone, Copy)]
pub struct Types<'c, 'a, 'k> {
    pub ctx: &'c Ctx<'a>,
    pub constants: &'c Constants<'k>,
    pub version: Version,
    pub old_analyzer: bool,
    /// Before source_gen 1.3.0, a function or a record is an error.
    pub old_source_gen: bool,
    /// Before analyzer 10.2, a constant has its named arguments in the order of
    /// the call, then in that of the declaration.
    pub in_order_of_call: bool,
    pub writes: Writes,
    pub style: CodeBuilder,
}

impl Types<'_, '_, '_> {
    /// Fails for types that are not resolved.
    pub fn check(&self, ty: TypeId) -> Result<()> {
        let text = display(self.ctx, ty);
        if text.contains("InvalidType") {
            bail!("`{text}` contains a type that is not resolved");
        }
        Ok(())
    }

    /// Fails for the type of a parameter for which the original fails.
    pub fn check_sent(&self, ty: TypeId, is_field: bool) -> Result<()> {
        let is_wrong = match self.ctx.ty(ty) {
            TypeKind::Never(_) => is_field && self.version < V10_0_4,
            TypeKind::Function(_) | TypeKind::Record { .. } => self.old_source_gen,
            _ => false,
        };
        if is_wrong {
            bail!("the type `{}` is not supported here", display(self.ctx, ty));
        }
        Ok(())
    }

    /// `_displayString` without nullability: no `?` at all, from 9.0.0 only
    /// without the outer one.
    pub fn plain(&self, ty: TypeId) -> String {
        if let Some(name) = self.record_name(ty) {
            return name;
        }
        let text = display(self.ctx, ty);
        if self.version < V9_0_0 {
            text.replace('?', "")
        } else {
            text.strip_suffix('?').unwrap_or(&text).to_owned()
        }
    }

    /// `_displayString` with nullability.
    pub fn full(&self, ty: TypeId) -> String {
        match self.record_name(ty) {
            Some(name) if self.nullable(ty) => format!("{name}?"),
            Some(name) => name,
            None => display(self.ctx, ty),
        }
    }

    /// The name of the `typedef` of a record, since 10.2.11.
    fn record_name(&self, ty: TypeId) -> Option<String> {
        let TypeKind::Record { alias, .. } = *self.ctx.ty(ty) else {
            return None;
        };
        let alias = alias.filter(|_| self.version >= V10_2_11)?;
        let alias = self.ctx.alias(alias).element.raw();
        self.ctx.element_name(alias).map(str::to_owned)
    }

    pub fn is_record(&self, ty: TypeId) -> bool {
        matches!(self.ctx.ty(ty), TypeKind::Record { .. })
    }

    pub fn is_type_parameter(&self, ty: TypeId) -> bool {
        matches!(self.ctx.ty(ty), TypeKind::TypeParameter { .. })
    }

    pub fn args(&self, ty: TypeId) -> Vec<TypeId> {
        match *self.ctx.ty(ty) {
            TypeKind::Interface { args, .. } => self.ctx.list(args).to_vec(),
            _ => Vec::new(),
        }
    }

    /// `_genericOf`.
    pub fn first_arg(&self, ty: TypeId) -> Option<TypeId> {
        self.args(ty).first().copied()
    }

    /// Whether [class] is the class [name] of [library]. Since 10.0.4, any
    /// library of the package is right. protobuf 4.2.0 moved its classes.
    fn is_class_named(&self, class: EId<InterfaceElement>, library: &str, name: &str) -> bool {
        let package = match library.split_once('/') {
            Some((package, _)) if self.version >= V10_0_4 || library == PROTOBUF => package,
            _ => return is_named(self.ctx, class.raw(), library, name),
        };
        let found = self.ctx.element_data(class.raw()).and_then(|d| d.library);
        self.ctx.element_name(class.raw()) == Some(name)
            && found.is_some_and(|l| {
                let uri = dump::library_uri(self.ctx, l);
                uri.split_once('/')
                    .is_some_and(|(found, _)| found == package)
            })
    }

    /// `TypeChecker.isExactlyType`.
    pub fn is(&self, ty: TypeId, library: &str, name: &str) -> bool {
        interface_of(self.ctx, ty).is_some_and(|c| self.is_class_named(c, library, name))
    }

    /// `TypeChecker.isSuperTypeOf`: a subclass through `extends` only, not
    /// the class itself.
    pub fn is_below(&self, ty: TypeId, library: &str, name: &str) -> bool {
        let mut current = interface_of(self.ctx, ty);
        let mut seen = Vec::new();
        while let Some(class) = current {
            let parent = self.ctx.interface(class).supertype.get();
            current = parent
                .and_then(|p| interface_of(self.ctx, p))
                .filter(|c| !seen.contains(c));
            let Some(parent) = current else {
                return false;
            };
            if self.is_class_named(parent, library, name) {
                return true;
            }
            seen.push(parent);
        }
        false
    }

    /// `TypeChecker.isAssignableFromType`.
    pub fn is_a(&self, ty: TypeId, library: &str, name: &str) -> bool {
        self.is(ty, library, name)
            || interface_of(self.ctx, ty).is_some_and(|c| {
                all_supertypes(self.ctx, c)
                    .iter()
                    .any(|s| self.is_class_named(*s, library, name))
            })
    }

    /// `isSuperTypeOf` crashes for a type without an element, such as a
    /// record, and for a class without a superclass: `Object` or a mixin.
    pub fn require_superclass(&self, ty: TypeId) -> Result<()> {
        let is_safe = match *self.ctx.ty(ty) {
            TypeKind::TypeParameter { .. } | TypeKind::Dynamic => true,
            TypeKind::Interface { element, .. } => {
                self.ctx.interface(element).supertype.get().is_some()
            }
            // Only classes are asked.
            _ => self.version >= V10_0_4,
        };
        let is_safe = is_safe || self.version >= V10_1_0 && self.is(ty, "dart:core", "Object");
        if self.version >= V8_0_0 && !is_safe {
            bail!(
                "retrofit_generator fails for the type `{}`",
                display(self.ctx, ty)
            );
        }
        Ok(())
    }

    /// `DartType.isDartCoreList`.
    pub fn is_core_list(&self, ty: TypeId) -> bool {
        self.is(ty, "dart:core", "List")
    }

    pub fn is_core_map(&self, ty: TypeId) -> bool {
        self.is(ty, "dart:core", "Map")
    }

    /// Exactly `List` or `BuiltList`.
    pub fn is_list(&self, ty: TypeId) -> bool {
        self.is_core_list(ty) || self.is(ty, BUILT_LIST, "BuiltList")
    }

    /// Exactly `Map` or `BuiltMap`.
    pub fn is_map(&self, ty: TypeId) -> bool {
        self.is_core_map(ty) || self.is(ty, BUILT_MAP, "BuiltMap")
    }

    /// `_isBasicType`.
    pub fn is_basic(&self, ty: TypeId) -> bool {
        ["String", "bool", "int", "double", "num"]
            .iter()
            .any(|n| self.is(ty, "dart:core", n))
            || ["Double", "Float"]
                .iter()
                .any(|n| self.is(ty, "dart:ffi", n))
            || self.version >= V8_2_1
                && (self.is(ty, "dart:core", "BigInt") || self.is(ty, "dart:ffi", "Long"))
            || self.version >= V10_0_0 && self.is(ty, "dart:core", "Object")
    }

    pub fn is_message(&self, ty: TypeId) -> bool {
        self.version >= V8_0_0 && self.is_below(ty, PROTOBUF, "GeneratedMessage")
    }

    /// [Self::is_message] where the original can crash.
    pub fn is_message_type(&self, ty: TypeId) -> Result<bool> {
        self.require_superclass(ty)?;
        Ok(self.is_message(ty))
    }

    pub fn is_message_or_base(&self, ty: TypeId) -> bool {
        self.version >= V8_0_0 && self.is_a(ty, PROTOBUF, "GeneratedMessage")
    }

    pub fn is_proto_enum(&self, ty: TypeId) -> bool {
        self.version >= V8_0_0 && self.is_below(ty, PROTOBUF, "ProtobufEnum")
    }

    pub fn is_dynamic(&self, ty: TypeId) -> bool {
        matches!(self.ctx.ty(ty), TypeKind::Dynamic)
    }

    pub fn is_void(&self, ty: TypeId) -> bool {
        matches!(self.ctx.ty(ty), TypeKind::Void)
    }

    pub fn nullable(&self, ty: TypeId) -> bool {
        has_question(self.ctx, ty)
    }

    fn has_tag(&self, ty: TypeId, tag: Tag) -> bool {
        interface_of(self.ctx, ty).is_some_and(|c| c.raw().tag() == tag)
    }

    pub fn is_enum(&self, ty: TypeId) -> bool {
        self.has_tag(ty, Tag::Enum)
    }

    /// `_getExtensionTypeRepresentation`, since 10.1.1.
    pub fn representation(&self, ty: TypeId) -> Option<TypeId> {
        let class = interface_of(self.ctx, ty)
            .filter(|c| self.version >= V10_1_1 && c.raw().tag() == Tag::ExtensionType)?;
        let field = *self.ctx.interface(class).fields.first()?;
        Some(dump::variable_type(self.ctx, field.upcast()))
    }

    /// `_isMultipartFile`.
    pub fn is_multipart_file(&self, ty: TypeId) -> bool {
        const FILE: &str = "package:dio/src/multipart_file.dart";
        if self.version >= V10_0_1 {
            self.is_a(ty, FILE, "MultipartFile")
        } else {
            self.is(ty, FILE, "MultipartFile")
        }
    }

    pub fn is_uint8_list(&self, ty: TypeId) -> bool {
        self.is(ty, "dart:typed_data", "Uint8List")
    }

    /// `type.element is ClassElement`.
    pub fn is_class(&self, ty: TypeId) -> bool {
        self.has_tag(ty, Tag::Class)
            || self.old_analyzer && (self.has_tag(ty, Tag::Enum) || self.has_tag(ty, Tag::Mixin))
    }

    fn constructors(&self, ty: TypeId) -> Vec<ElementId> {
        interface_of(self.ctx, ty).map_or_else(Vec::new, |c| {
            let constructors = &self.ctx.interface(c).constructors;
            constructors.iter().map(|c| c.raw()).collect()
        })
    }

    /// `_hasFromJson`.
    pub fn has_from_json(&self, ty: TypeId) -> bool {
        self.constructors(ty)
            .iter()
            .any(|&c| self.ctx.element_name(c) == Some("fromJson"))
    }

    /// The type of the first parameter of `fromJson`.
    pub fn json_input(&self, ty: TypeId) -> Option<TypeId> {
        let mut constructors = self.constructors(ty).into_iter();
        let is_it = |&c: &ElementId| self.ctx.element_name(c) == Some("fromJson");
        let constructor = constructors.find(is_it)?;
        let constructor = constructor.cast::<dartr_element::ConstructorElement>()?;
        let parameter = *self.ctx.get(constructor).formal_params.first()?;
        Some(dump::formal_parameter_type(self.ctx, parameter))
    }

    /// `_declaresToJson`, since 10.2.9: also a class with `fromJson`, or one
    /// that a constructor redirects to.
    fn can_have_to_json(&self, ty: TypeId) -> bool {
        if self.has_method(ty, "toJson") {
            return true;
        }
        if !self.has_tag(ty, Tag::Class) {
            return false;
        }
        self.has_from_json(ty)
            || self.constructors(ty).into_iter().any(|c| {
                let c = c.cast::<dartr_element::ConstructorElement>();
                let target = c.and_then(|c| self.ctx.get(c).redirected_constructor.get());
                let target = target.map(|t| dartr_typesystem::member::base_element(self.ctx, t));
                let class = target.and_then(|t| self.ctx.element_data(t)?.enclosing);
                class.is_some_and(|c| self.class_has_method(c, "toJson"))
            })
    }

    /// `_missingToJson` for a class.
    pub fn lacks_to_json(&self, ty: TypeId) -> bool {
        if self.version >= V10_2_9 {
            !self.can_have_to_json(ty)
        } else {
            !self.has_method(ty, "toJson")
        }
    }

    /// `_hasToJson`: before 10.2.1 only a method that the type itself declares.
    pub fn declares_to_json(&self, ty: TypeId) -> bool {
        if self.version >= V10_2_9 {
            return self.can_have_to_json(ty);
        }
        if self.version >= V10_2_1 {
            return self.has_method(ty, "toJson");
        }
        interface_of(self.ctx, ty).is_some_and(|c| {
            let methods = &self.ctx.interface(c).methods;
            methods
                .iter()
                .any(|m| self.ctx.element_name(m.raw()) == Some("toJson"))
        })
    }

    /// `ClassElement.lookUpMethod`: also an inherited method.
    pub fn has_method(&self, ty: TypeId, name: &str) -> bool {
        interface_of(self.ctx, ty).is_some_and(|c| self.class_has_method(c.raw(), name))
    }

    fn class_has_method(&self, class: ElementId, name: &str) -> bool {
        let library = self.ctx.element_data(class).and_then(|d| d.library);
        let class = class.cast::<dartr_element::InstanceElement>();
        library.zip(class).is_some_and(|(library, class)| {
            lookup::look_up_method(self.ctx, class, name, library).is_some()
        })
    }

    /// Whether the library file of the class of [ty] has a function [name]
    /// with one parameter of that type. [method]: the method with that type.
    pub fn has_serializer(&self, ty: TypeId, name: &str, method: ElementId) -> bool {
        let Some(class) = interface_of(self.ctx, ty) else {
            return false;
        };
        let unit = |e: ElementId| {
            dump::fragment_library_fragment(self.ctx, dump::first_fragment(self.ctx, e))
        };
        let library_of = |e: ElementId| self.ctx.element_data(e).and_then(|d| d.library);
        let mut libraries = vec![library_of(class.raw())];
        if self.version >= V10_2_9 {
            libraries.push(library_of(method));
        }
        libraries.into_iter().flatten().any(|library| {
            let functions = &self.ctx.get(library).top_level_functions;
            functions.iter().any(|&f| {
                // Since 10.0.0, the first file of the library.
                let is_in_unit = if self.version >= V10_0_0 {
                    drr_core::element::unit_of(self.ctx, library, f.raw()) == 0
                } else {
                    unit(f.raw()) == unit(class.raw())
                };
                let parameters = &self.ctx.get(f).formal_params;
                self.ctx.element_name(f.raw()) == Some(name)
                    && is_in_unit
                    && parameters.len() == 1
                    && self.plain(dump::formal_parameter_type(self.ctx, parameters[0]))
                        == self.plain(ty)
            })
        })
    }

    /// `isGenericArgumentFactories`: only the first annotation counts.
    pub fn has_argument_factories(&self, ty: TypeId) -> Result<bool> {
        let Some(class) = interface_of(self.ctx, ty).filter(|_| !self.is_list(ty)) else {
            return Ok(false);
        };
        if self.version >= V10_0_0 && class.raw().tag() != Tag::Class {
            return Ok(false);
        }
        let element: ElementId = class.raw();
        let value = self
            .constants
            .first_annotation(element)
            .with_context(|| format!("type `{}`", self.plain(ty)))?;
        let annotated = value
            .as_ref()
            .and_then(|v| peek(v, "genericArgumentFactories"))
            .and_then(|v| v.to_bool_value())
            .unwrap_or(false);
        Ok(annotated || self.version >= V8_0_5 && self.has_factory_signature(ty, class))
    }

    /// `hasGenericArgumentFactoriesCompatibleSignature`: `fromJson` has one
    /// parameter more than the class has type parameters.
    fn has_factory_signature(
        &self,
        ty: TypeId,
        class: dartr_element::EId<dartr_element::InterfaceElement>,
    ) -> bool {
        let type_parameters = self.ctx.interface(class).type_params.len();
        type_parameters > 0
            && self.constructors(ty).into_iter().any(|c| {
                self.ctx.element_name(c) == Some("fromJson")
                    && c.cast::<dartr_element::ConstructorElement>()
                        .is_some_and(|c| {
                            let parameters = self.ctx.get(c).formal_params.len();
                            parameters != 1 && parameters == type_parameters + 1
                        })
            })
    }
}
