//! `ConvertHelper` (`convert_helper.dart`) and `_ConvertPair` of
//! `type_helper_ctx.dart`: `fromJson` and `toJson` of `@JsonKey`.

use anyhow::{Context, Result, bail};
use dartr_element::{ExecutableElement, TypeId};
use dartr_link::dump;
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
        let Some(annotation) = self.class.json_key_value(self.field)? else {
            return Ok(None);
        };
        let Some(value) = peek(&annotation, option) else {
            return Ok(None);
        };
        let types = self.class.types;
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
        let return_type = dump::return_type(ctx, executable);
        let field_type = self.field.ty;
        if is_from {
            let has_default = peek(&annotation, "defaultValue").is_some();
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
        } else if types.type_parameter(first.ty).is_none()
            && !types.is_assignable(field_type, first.ty)
        {
            bail!(
                "The `{option}` function `{name}` argument type `{}` is not compatible with \
                 field type `{}`.",
                types.display(first.ty),
                types.display(field_type)
            );
        }
        Ok(Some(ConvertData {
            name: self.class.qualified_name(function.raw()),
            param_type: first.ty,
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
