//! Ported from `lib/src/type_helpers/json_helper.dart`.

use anyhow::{Context, Result, bail};
use dartr_ast::ParameterKind;
use dartr_element::{
    ConstructorElement, EId, ElementId, InterfaceElement, Nullability, Tag, TypeId, TypeKind,
};
use dartr_link::dump;
use dartr_typesystem::inheritance_manager3::{GetMemberOptions, InheritanceManager3, Name};
use dartr_typesystem::type_algebra::MapSubstitution;
use dartr_typesystem::{TypeExt, member};
use drr_core::element::{has_question, interface_of};

use crate::class::{Parameter, merge_config, parameters};
use crate::helpers::Helper;
use crate::types::Code;
use crate::{Version, meta};

/// The argument of the helper functions.
const PARAM: &str = "value";

impl Helper<'_, '_, '_> {
    /// The merged config of the class [t]: `createToJson` and
    /// `createFactory`.
    fn annotated(&self, t: TypeId) -> Result<Option<(bool, bool)>> {
        let types = self.class.types;
        let Some(class) = interface_of(types.ctx, t).filter(|_| !types.is_enum(t)) else {
            return Ok(None);
        };
        let exact = meta::classes_of(types.ctx, class.raw())
            .into_iter()
            .filter(|c| {
                types.name(c.raw()) == "JsonSerializable"
                    && meta::is_json_class(types.ctx, *c, "json_serializable", "JsonSerializable")
            });
        match exact.count() {
            0 => return Ok(None),
            1 => {}
            _ => bail!("`{}` has two `@JsonSerializable`", types.name(class.raw())),
        }
        let value = meta::first(
            self.class.constants,
            class.raw(),
            "json_serializable",
            "JsonSerializable",
        )?
        .context("@JsonSerializable has no value")?;
        let config = merge_config(types.version, self.class.config, &value)?;
        Ok(Some((config.create_to_json, config.create_factory)))
    }

    /// The type of the first parameter of `fromJson` of [t].
    pub(super) fn json_input_of(&self, t: TypeId) -> Option<TypeId> {
        let ctx = self.class.types.ctx;
        let constructors = &ctx.interface(interface_of(ctx, t)?).constructors;
        let mut found = constructors.iter().map(|c| c.raw());
        let found = found.find(|&c| self.class.types.name(c) == "fromJson")?;
        let mut parameters = parameters(ctx, found).into_iter();
        let input = parameters.find(|p| p.kind.is_positional())?.ty;
        if !self.class.types.is_6_15() {
            return Some(input);
        }
        let substitution = MapSubstitution::from_interface_type(ctx, t);
        Some(substitution.substitute_type(ctx, input))
    }

    /// `_toJsonMethod`.
    fn find_to_json(&self, t: TypeId) -> Option<ElementId> {
        let types = self.class.types;
        // Since 6.15.0 as `lookUpMethod`, a concrete one first.
        if types.is_6_15() {
            let ctx = types.ctx;
            let class = interface_of(ctx, t)?;
            let library = ctx.element_data(class.raw()).and_then(|d| d.library);
            let name = Name::for_library(ctx, library, "toJson");
            let manager = InheritanceManager3::new(*ctx);
            let found = [true, false].into_iter().find_map(|concrete| {
                let options = GetMemberOptions {
                    concrete,
                    ..Default::default()
                };
                manager.get_member_with(class, name, options)
            })?;
            let element = member::base_element(ctx, found);
            return (element.tag() == Tag::Method).then_some(element);
        }
        let mut implementations = Vec::new();
        types.implementations(t, &mut implementations);
        implementations.into_iter().find_map(|t| {
            let class = interface_of(types.ctx, t)?;
            let methods = &types.ctx.interface(class).methods;
            methods
                .iter()
                .map(|m| m.raw())
                .find(|&m| types.name(m) == "toJson")
        })
    }

    pub(super) fn json_serialize(&self, t: TypeId, expression: &str) -> Result<Option<Code>> {
        let types = self.class.types;
        if interface_of(types.ctx, t).is_none() {
            return Ok(None);
        }
        let method = self.find_to_json(t);
        if method.is_none() && !self.annotated(t)?.is_some_and(|a| a.0) {
            return Ok(None);
        }
        let mut arguments = Vec::new();
        if let Some(method) = method {
            let (of_class, declaring) = self.declaring(t, method);
            for parameter in parameters(types.ctx, method) {
                if parameter.kind == ParameterKind::Required {
                    let index = self.check_to_argument(&parameter, of_class, declaring)?;
                    arguments.push(self.helper_argument(of_class, index, true)?);
                }
            }
        }
        // Since 6.15.0 an extension type is never written as it is.
        let is_wrapper = types.is_6_15()
            && interface_of(types.ctx, t).is_some_and(|c| c.raw().tag() == Tag::ExtensionType);
        if !self.class.config.explicit_to_json && arguments.is_empty() && !is_wrapper {
            return Ok(Some(Code::Text(expression.to_owned())));
        }
        let question = if types.is_nullable(t) { "?" } else { "" };
        let arguments: String = arguments.iter().map(|a| format!("{a}, ")).collect();
        Ok(Some(Code::Text(format!(
            "{expression}{question}.toJson({arguments} )"
        ))))
    }

    /// `(value) => ...` for the type argument [index] of [t].
    fn helper_argument(&self, t: TypeId, index: usize, to_json: bool) -> Result<String> {
        let argument = *self
            .class
            .types
            .args(t)
            .get(index)
            .context("no type argument for a helper function")?;
        let body = if to_json {
            self.serialize(argument, PARAM)?
        } else {
            self.deserialize(argument, PARAM, None)?
        };
        Ok(format!("({PARAM}) => {body}"))
    }

    /// The function type of a helper parameter: its parameter and result.
    fn function_type(&self, t: TypeId) -> Option<(TypeId, TypeId)> {
        let ctx = self.class.types.ctx;
        let TypeKind::Function(function) = *ctx.ty(t) else {
            return None;
        };
        // `normalParameterTypes`: optional parameters do not count.
        let mut required =
            (ctx.list(function.params).iter()).filter(|p| p.kind == ParameterKind::Required);
        let only = required.next()?;
        required.next().is_none().then_some((only.ty, function.ret))
    }

    /// The index in the class of [t] of the type parameter [parameter].
    fn index_of(&self, t: TypeId, parameter: TypeId) -> Option<usize> {
        let types = self.class.types;
        let element = types.type_parameter(parameter)?;
        let class = interface_of(types.ctx, t)?;
        let parameters = &types.ctx.interface(class).type_params;
        parameters.iter().position(|&p| p == element)
    }

    /// `asInstanceOf` for the class of [member], since 6.15.0: [t] seen as
    /// it, and the class when the type parameters of a helper must be its.
    fn declaring(&self, t: TypeId, member: ElementId) -> (TypeId, Option<EId<InterfaceElement>>) {
        let types = self.class.types;
        let ctx = types.ctx;
        let class = (types.is_6_15())
            .then(|| ctx.element_data(member).and_then(|d| d.enclosing?.cast()))
            .flatten();
        let of_class = class.and_then(|c| ctx.as_instance_of(t, c));
        (of_class.unwrap_or(t), class)
    }

    fn is_parameter_of(&self, class: Option<EId<InterfaceElement>>, t: TypeId) -> bool {
        let types = self.class.types;
        class.is_none_or(|class| {
            (types.type_parameter(t))
                .is_some_and(|p| types.ctx.interface(class).type_params.contains(&p))
        })
    }

    /// `_encodeHelper`.
    fn check_to_argument(
        &self,
        parameter: &Parameter,
        t: TypeId,
        class: Option<EId<InterfaceElement>>,
    ) -> Result<usize> {
        let types = self.class.types;
        self.function_type(parameter.ty)
            .filter(|&(_, result)| types.is_object(result) || types.is_dynamic(result))
            .filter(|&(argument, _)| {
                types.type_parameter(argument).is_some()
                    && parameter.name == format!("toJson{}", types.plain(argument))
                    && self.is_parameter_of(class, argument)
            })
            .and_then(|(argument, _)| self.index_of(t, argument))
            .context(
                "Expecting a `toJson` function with no required parameters. The only extra \
                 parameters allowed are functions of the form `Object Function(T) toJsonT` where \
                 `T` is a type parameter of the target type.",
            )
    }

    /// `_decodeHelper`.
    fn check_from_argument(
        &self,
        parameter: &Parameter,
        t: TypeId,
        class: Option<EId<InterfaceElement>>,
    ) -> Result<usize> {
        let types = self.class.types;
        self.function_type(parameter.ty)
            .filter(|&(argument, result)| {
                types.type_parameter(result).is_some()
                    && parameter.name == format!("fromJson{}", types.plain(result))
                    && (types.is_dynamic(argument)
                        || types.is_object(argument) && types.is_nullable(argument))
                    && self.is_parameter_of(class, result)
            })
            .and_then(|(_, result)| self.index_of(t, result))
            .context(
                "Expecting a `fromJson` constructor with exactly one positional parameter. The \
                 only extra parameters allowed are functions of the form \
                 `T Function(Object?) fromJsonT` where `T` is a type parameter of the target type.",
            )
    }

    /// `_instantiate`: the parameter type with the arguments of [class_type].
    fn instantiate(&self, parameter: TypeId, class_type: TypeId) -> Option<TypeId> {
        let types = self.class.types;
        let element: EId<InterfaceElement> = interface_of(types.ctx, parameter)?;
        let arguments = types.args(class_type);
        let new_arguments = types
            .args(parameter)
            .into_iter()
            .map(|a| {
                self.index_of(class_type, a)
                    .and_then(|i| arguments.get(i).copied())
            })
            .collect::<Option<Vec<_>>>()?;
        // Before 6.6.2, the type loses its `?`.
        let nullability = if types.version >= Version::V6_6_2 && has_question(types.ctx, parameter)
        {
            Nullability::Question
        } else {
            Nullability::None
        };
        Some(
            types
                .ctx
                .interface_type(element, &new_arguments, nullability),
        )
    }

    pub(super) fn json_deserialize(&self, t: TypeId, expression: &str) -> Result<Option<Code>> {
        let types = self.class.types;
        let ctx = types.ctx;
        let Some(class) = interface_of(ctx, t) else {
            return Ok(None);
        };
        let constructor = ctx
            .interface(class)
            .constructors
            .iter()
            .find(|c| types.name(c.raw()) == "fromJson");
        let output = if let Some(constructor) = constructor {
            let mut constructor = constructor.raw();
            // Since 6.15.0, past the constructors of mixin applications.
            while types.is_6_15()
                && ctx
                    .element_data(constructor)
                    .and_then(|d| d.enclosing)
                    .is_some_and(|c| dump::is_mixin_application(ctx, c))
                && let Some(parent) = (constructor.cast::<ConstructorElement>())
                    .and_then(|c| ctx.get(c).super_constructor.get())
            {
                constructor = member::base_element(ctx, parent);
            }
            let positional: Vec<Parameter> = parameters(ctx, constructor)
                .into_iter()
                .filter(|p| matches!(p.kind, ParameterKind::Required | ParameterKind::Positional))
                .collect();
            let Some((first, rest)) = positional.split_first() else {
                bail!(
                    "Expecting a `fromJson` constructor with exactly one positional parameter. \
                     Found a constructor with 0 parameters."
                );
            };
            let (of_class, declaring) = self.declaring(t, constructor);
            // Since 6.15.0 all of the type is substituted.
            let cast = if types.is_6_15() {
                let substitution = MapSubstitution::from_interface_type(ctx, of_class);
                substitution.substitute_type(ctx, first.ty)
            } else {
                self.instantiate(first.ty, t).unwrap_or(first.ty)
            };
            let mut arguments = vec![self.deserialize(cast, expression, None)?.to_string()];
            let rest = rest
                .iter()
                .filter(|p| !types.is_6_15() || p.kind == ParameterKind::Required);
            for parameter in rest {
                let index = self.check_from_argument(parameter, of_class, declaring)?;
                arguments.push(self.helper_argument(of_class, index, false)?);
            }
            arguments.join(", ")
        } else if self.annotated(t)?.is_some_and(|a| a.1) {
            let map = if self.class.config.any_map {
                "Map"
            } else {
                "Map<String, dynamic>"
            };
            format!("{expression} as {map}")
        } else {
            return Ok(None);
        };
        let function = format!("{}.fromJson", types.code(types.non_null(t))?);
        // Before 6.6.2, the call never becomes a tear-off.
        let call = if types.version >= Version::V6_6_2 {
            Code::lambda(&output, &function)
        } else {
            Code::Text(format!("{function}({output})"))
        };
        Ok(Some(Code::default_of(expression, call)))
    }
}
