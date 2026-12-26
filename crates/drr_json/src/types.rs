//! Questions about types (`utils.dart`, `shared_checkers.dart`, source_helper)
//! and the values of type helpers (`lambda_result.dart`,
//! `default_container.dart`).

use anyhow::{Result, bail};
use dartr_element::{Ctx, EId, ElementId, Tag, TypeId, TypeKind, TypeParameterElement};
use dartr_typesystem::{TypeExt, TypeSystem};
use drr_core::element::{display, has_question, interface_of, is_named};

use crate::Version;

pub const CLOSURE_ARG: &str = "e";

#[derive(Clone, Copy)]
pub struct Types<'c, 'a> {
    pub ctx: &'c Ctx<'a>,
    pub version: Version,
}

impl Types<'_, '_> {
    pub fn name(&self, element: ElementId) -> &str {
        self.ctx.element_name(element).unwrap_or_default()
    }

    pub fn is_dynamic(&self, t: TypeId) -> bool {
        matches!(self.ctx.ty(t), TypeKind::Dynamic)
    }

    /// `isNullableType`.
    pub fn is_nullable(&self, t: TypeId) -> bool {
        self.is_dynamic(t) || has_question(self.ctx, t)
    }

    pub fn type_parameter(&self, t: TypeId) -> Option<EId<TypeParameterElement>> {
        match *self.ctx.ty(t) {
            TypeKind::TypeParameter { param, .. } => Some(param),
            _ => None,
        }
    }

    pub fn args(&self, t: TypeId) -> Vec<TypeId> {
        match *self.ctx.ty(t) {
            TypeKind::Interface { args, .. } => self.ctx.list(args).to_vec(),
            _ => Vec::new(),
        }
    }

    /// `TypeChecker.isExactlyType` for a class of `dart:core`.
    pub fn is_core(&self, t: TypeId, name: &str) -> bool {
        interface_of(self.ctx, t).is_some_and(|c| is_named(self.ctx, c.raw(), "dart:core", name))
    }

    pub fn is_object(&self, t: TypeId) -> bool {
        self.is_core(t, "Object")
    }

    /// `isLikeDynamic`.
    pub fn is_like_dynamic(&self, t: TypeId) -> bool {
        self.is_dynamic(t) || self.is_object(t) && self.is_nullable(t)
    }

    pub fn is_enum(&self, t: TypeId) -> bool {
        interface_of(self.ctx, t).is_some_and(|c| c.raw().tag() == Tag::Enum)
    }

    /// `typeImplementations`.
    pub fn implementations(&self, t: TypeId, out: &mut Vec<TypeId>) {
        out.push(t);
        if interface_of(self.ctx, t).is_none() {
            return;
        }
        let mut parents = self.ctx.interfaces(t);
        parents.extend(self.ctx.mixins(t));
        parents.extend(self.ctx.superclass(t));
        for parent in parents {
            self.implementations(parent, out);
        }
    }

    /// `typeArgumentsOf` for a class of `dart:core`: of [t] or of a
    /// supertype. `None` when [t] is not assignable to it.
    pub fn args_of(&self, t: TypeId, name: &str) -> Option<Vec<TypeId>> {
        let mut types = Vec::new();
        self.implementations(t, &mut types);
        let found = types.into_iter().find(|&t| self.is_core(t, name))?;
        Some(self.args(found))
    }

    /// `simpleJsonTypeChecker.isAssignableFromType`.
    pub fn is_simple(&self, t: TypeId) -> bool {
        ["String", "bool", "num"]
            .iter()
            .any(|name| self.args_of(t, name).is_some())
    }

    /// `promoteNonNullable`: only of a type that has an element.
    pub fn non_null(&self, t: TypeId) -> TypeId {
        let has_element = matches!(
            self.ctx.ty(t),
            TypeKind::Interface { .. } | TypeKind::TypeParameter { .. }
        );
        if !has_element {
            return t;
        }
        TypeSystem::new(*self.ctx).promote_to_non_null(t)
    }

    /// `isAssignableTo`.
    pub fn is_assignable(&self, from: TypeId, to: TypeId) -> bool {
        interface_of(self.ctx, from).is_none()
            || TypeSystem::new(*self.ctx).is_assignable_to(from, to, false)
    }

    pub fn display(&self, t: TypeId) -> String {
        display(self.ctx, t)
    }

    /// `toStringNonNullable`.
    pub fn plain(&self, t: TypeId) -> String {
        let mut text = self.display(t);
        if text.ends_with('?') {
            text.pop();
        }
        text
    }

    /// `typeToCode`.
    pub fn code(&self, t: TypeId) -> Result<String> {
        self.code_with(t, false)
    }

    fn code_with(&self, t: TypeId, force_nullable: bool) -> Result<String> {
        if self.is_dynamic(t) {
            return Ok("dynamic".to_owned());
        }
        if let Some(class) = interface_of(self.ctx, t) {
            let mut out = self.name(class.raw()).to_owned();
            let args = self.args(t);
            if !args.is_empty() {
                let args = args
                    .into_iter()
                    .map(|a| self.code(a))
                    .collect::<Result<Vec<_>>>()?;
                out.push_str(&format!("<{}>", args.join(", ")));
            }
            if self.is_nullable(t) || force_nullable {
                out.push('?');
            }
            return Ok(out);
        }
        if self.type_parameter(t).is_some() {
            return Ok(self.plain(t));
        }
        if self.version < Version::V6_13_1 {
            bail!("the type `{}` is not supported here", self.display(t));
        }
        let TypeKind::Record {
            positional, named, ..
        } = *self.ctx.ty(t)
        else {
            return Ok(self.display(t));
        };
        // `_recordTypeToCode`.
        let positional = self.ctx.list(positional);
        let mut fields = Vec::new();
        for &ty in positional {
            fields.push(self.code(ty)?);
        }
        let mut names = Vec::new();
        for field in self.ctx.list(named) {
            let name = self.ctx.name_str(field.name);
            names.push(format!("{} {name}", self.code(field.ty)?));
        }
        if !names.is_empty() {
            fields.push(format!("{{{}}}", names.join(", ")));
        }
        let comma = if fields.len() == 1 && names.is_empty() {
            ","
        } else {
            ""
        };
        let question = if self.is_nullable(t) || force_nullable {
            "?"
        } else {
            ""
        };
        Ok(format!("({}{comma}){question}", fields.join(", ")))
    }

    /// `defaultDecodeLogic`.
    pub fn default_decode(
        &self,
        t: TypeId,
        expression: &str,
        default_provided: bool,
    ) -> Result<Option<String>> {
        let question = |nullable: bool| if nullable { "?" } else { "" };
        let nullable = default_provided || self.is_nullable(t);
        Ok(Some(if self.is_object(t) && !self.is_nullable(t) {
            format!("{expression} as Object{}", question(default_provided))
        } else if self.is_object(t) || self.is_dynamic(t) {
            expression.to_owned()
        } else if self.is_core(t, "double") {
            let q = question(nullable);
            format!("({expression} as num{q}){q}.toDouble()")
        } else if self.is_core(t, "int") && self.version >= Version::V6_8_0 {
            let q = question(nullable);
            format!("({expression} as num{q}){q}.toInt()")
        } else if self.is_simple(t) {
            format!("{expression} as {}", self.code_with(t, default_provided)?)
        } else {
            return Ok(None);
        }))
    }

    /// `_cast` of `lambda_result.dart`; `asStatement` before 6.8.0.
    pub fn cast(&self, expression: &str, t: TypeId) -> Result<String> {
        if self.is_like_dynamic(t) {
            return Ok(expression.to_owned());
        }
        let question = if self.is_nullable(t) { "?" } else { "" };
        if let Some(args) = self.args_of(t, "Iterable")
            && args.first().is_some_and(|&a| self.is_like_dynamic(a))
        {
            return Ok(format!("{expression} as List{question}"));
        }
        if let Some(args) = self.args_of(t, "Map")
            && args.iter().all(|&a| self.is_like_dynamic(a))
        {
            return Ok(format!("{expression} as Map{question}"));
        }
        if self.version >= Version::V6_8_0
            && let Some(value) = self.default_decode(t, expression, false)?
        {
            return Ok(value);
        }
        Ok(format!("{expression} as {}", self.code(t)?))
    }
}

/// `test == null ? if_null : if_not_null`.
pub fn if_null(test: &str, if_null: &str, if_not_null: &str) -> String {
    format!("{test} == null ? {if_null} : {if_not_null}")
}

/// What a type helper returns.
#[derive(Debug)]
pub enum Code {
    Text(String),
    /// `LambdaResult`: a call that may become a tear-off.
    Lambda {
        /// With its cast.
        argument: String,
        expression: String,
        lambda: String,
    },
    /// `DefaultContainer`: what replaces a value that is not null.
    Default {
        expression: String,
        output: Box<Code>,
    },
}

impl Code {
    pub fn lambda(expression: &str, lambda: &str) -> Code {
        Code::Lambda {
            argument: expression.to_owned(),
            expression: expression.to_owned(),
            lambda: lambda.to_owned(),
        }
    }

    pub fn is(&self, text: &str) -> bool {
        matches!(self, Code::Text(t) if t == text)
    }

    /// `LambdaResult.process`.
    pub fn closure(&self) -> String {
        match self {
            Code::Lambda {
                argument, lambda, ..
            } if argument == CLOSURE_ARG => lambda.clone(),
            _ => format!("({CLOSURE_ARG}) => {self}"),
        }
    }

    /// `DefaultContainer.deserialize`.
    pub fn with_default(self, nullable: bool, default: Option<&str>) -> Code {
        let value = match self {
            Code::Default { expression, output } => {
                if default.is_some() || nullable {
                    let default = default.unwrap_or("null");
                    return Code::Text(if_null(&expression, default, &output.to_string()));
                }
                *output
            }
            value => value,
        };
        let Some(default) = default else {
            return value;
        };
        Code::Text(match &value {
            Code::Lambda { expression, .. } => if_null(expression, default, &value.to_string()),
            _ => format!("{value} ?? {default}"),
        })
    }
}

impl std::fmt::Display for Code {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        match self {
            Code::Text(text) => f.write_str(text),
            Code::Lambda {
                argument, lambda, ..
            } => write!(f, "{lambda}({argument})"),
            Code::Default { output, .. } => output.fmt(f),
        }
    }
}
