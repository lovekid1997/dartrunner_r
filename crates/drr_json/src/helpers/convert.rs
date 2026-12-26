//! `ConvertHelper` (`convert_helper.dart`) and `_ConvertPair` of
//! `type_helper_ctx.dart`: `fromJson` and `toJson` of `@JsonKey`.

use anyhow::{Context, Result, bail};
use dartr_element::{ExecutableElement, TypeId, TypeKind};
use dartr_link::dump;
use dartr_typesystem::TypeExt;
use drr_core::constants::peek;

use crate::class::parameters;
use crate::helpers::Helper;
use crate::types::Code;

/// `ConvertData`.
pub struct ConvertData {
    pub name: String,
    pub param_type: TypeId,
    pub return_type: TypeId,
}

impl Helper<'_, '_, '_> {
    /// The data of `fromJson` or of `toJson`.
    /// `_ConvertPair`: both functions are checked, also when one is not used.
    pub fn convert_data(&self, is_from: bool) -> Result<Option<ConvertData>> {
        self.convert_function(!is_from)?;
        self.convert_function(is_from)
    }

    fn convert_function(&self, is_from: bool) -> Result<Option<ConvertData>> {
        let option = if is_from { "fromJson" } else { "toJson" };
        let types = self.class.types;
        let of_field = self.class.json_key_value(self.field)?;
        // Since 6.15.0 also of the parameter of the constructor, which wins.
        let of_param = if types.is_6_15() {
            self.class.param_json_key(&self.field.name)?
        } else {
            None
        };
        let read = |name: &str| {
            let mut values = of_param.iter().chain(&of_field);
            values.find_map(|v| peek(v, name))
        };
        let Some(value) = read(option) else {
            return Ok(None);
        };
        let ctx = types.ctx;
        let function = value
            .to_function_value()
            .with_context(|| format!("`{option}` is not a function"))?;
        let parameters = parameters(ctx, function.raw());
        let required = |p: &&crate::class::Parameter| {
            matches!(
                p.kind,
                dartr_ast::ParameterKind::Required | dartr_ast::ParameterKind::NamedRequired
            )
        };
        let name = types.name(function.raw());
        let is_named = |p: &crate::class::Parameter| {
            matches!(
                p.kind,
                dartr_ast::ParameterKind::Named | dartr_ast::ParameterKind::NamedRequired
            )
        };
        let Some(first) = parameters
            .first()
            .filter(|p| !is_named(p) && parameters.iter().filter(required).count() <= 1)
        else {
            bail!("The `{option}` function `{name}` must have one positional parameter.");
        };
        let executable = function
            .raw()
            .cast::<ExecutableElement>()
            .context("not a function")?;
        let mut return_type = dump::return_type(ctx, executable);
        let mut argument = first.ty;
        let field_type = self.field.ty;
        // Since 6.15.0 from the type of the constant, and a generic function
        // gets the type of the field.
        if types.is_6_15()
            && let TypeKind::Function(data) = *ctx.ty(value.ty)
        {
            return_type = data.ret;
            argument = ctx.list(data.params).first().context("no parameter")?.ty;
            let generics = ctx.list(data.type_params);
            if let Some(parameter) = types.type_parameter(argument)
                && generics.contains(&parameter)
            {
                let is_same = types.type_parameter(return_type) == Some(parameter);
                if is_same {
                    return_type = field_type;
                }
                argument = if !is_from || is_same {
                    field_type
                } else {
                    ctx.type_parameter_bound(parameter)
                        .context("a generic `fromJson` without a bound is not supported")?
                };
            }
        }
        if is_from {
            let has_default = read("defaultValue").is_some()
                || types.is_6_15() && self.class.param_default(&self.field.name).is_some();
            if types.type_parameter(return_type).is_none()
                && !types.is_assignable(return_type, field_type)
                && !(has_default && types.is_assignable(types.non_null(return_type), field_type))
            {
                bail!(
                    "The `{option}` function `{name}` return type `{}` is not compatible with \
                     field type `{}`.",
                    types.display(return_type),
                    types.display(field_type)
                );
            }
        } else if types.type_parameter(argument).is_none()
            && !types.is_assignable(field_type, argument)
        {
            bail!(
                "The `{option}` function `{name}` argument type `{}` is not compatible with \
                 field type `{}`.",
                types.display(argument),
                types.display(field_type)
            );
        }
        Ok(Some(ConvertData {
            name: self.class.qualified_name(function.raw()),
            param_type: argument,
            return_type,
        }))
    }

    pub(super) fn convert_serialize(&self, expression: &str) -> Result<Option<Code>> {
        let data = self.convert_data(false)?;
        Ok(data.map(|d| Code::lambda(expression, &d.name)))
    }

    pub(super) fn convert_deserialize(&self, expression: &str) -> Result<Option<Code>> {
        let Some(data) = self.convert_data(true)? else {
            return Ok(None);
        };
        Ok(Some(Code::Lambda {
            argument: self.class.types.cast(expression, data.param_type)?,
            expression: expression.to_owned(),
            lambda: data.name,
        }))
    }
}
