//! Questions about types (`utils.dart`, `shared_checkers.dart`, source_helper)
//! and the values of type helpers (`lambda_result.dart`,
//! `default_container.dart`).

use std::sync::LazyLock;

use anyhow::{Result, bail};
use dartr_element::{
    Ctx, DirectiveUri, EId, ElementId, LibraryElement, NamespaceCombinator, Nullability, Tag,
    TypeId, TypeKind, TypeParameterElement,
};
use dartr_link::dump;
use dartr_typesystem::{TypeExt, TypeSystem};
use drr_core::element::{display, has_question, interface_of, is_named};

use regex::Regex;

use crate::Version;

pub const CLOSURE_ARG: &str = "e";

#[derive(Clone, Copy)]
pub struct Types<'c, 'a> {
    pub ctx: &'c Ctx<'a>,
    pub version: Version,
    /// The library of the class, for type aliases since 6.15.0.
    pub library: Option<EId<LibraryElement>>,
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

    /// Whether the behavior is that of 6.15.0 or later.
    pub fn is_6_15(&self) -> bool {
        self.version >= Version::V6_15_0
    }

    /// `promoteNonNullable`: only of a type that has an element.
    pub fn non_null(&self, t: TypeId) -> TypeId {
        // Since 6.15.0 only the `?` of a type parameter or record goes.
        if self.is_6_15()
            && matches!(
                self.ctx.ty(t),
                TypeKind::TypeParameter { .. } | TypeKind::Record { .. }
            )
        {
            return self.ctx.with_nullability(t, Nullability::None);
        }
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

    /// `_isAliasInScope`: the plain name in the library is this alias.
    fn is_alias_in_scope(&self, alias: ElementId) -> bool {
        let ctx = self.ctx;
        let name = self.name(alias);
        if name.starts_with('_') {
            return false;
        }
        let Some(library) = self.library else {
            return true;
        };
        let data = ctx.get(library);
        let declared = (data.type_aliases.iter().map(|e| e.raw()))
            .chain(data.classes.iter().map(|e| e.raw()))
            .chain(data.enums.iter().map(|e| e.raw()))
            .chain(data.mixins.iter().map(|e| e.raw()))
            .chain(data.extension_types.iter().map(|e| e.raw()))
            .chain(data.top_level_functions.iter().map(|e| e.raw()))
            .chain(data.getters.iter().map(|e| e.raw()))
            .find(|&e| self.name(e) == name);
        if let Some(declared) = declared {
            return declared == alias;
        }
        dump::library_fragments(ctx, library).into_iter().any(|f| {
            ctx.fragment(f).library_imports.iter().any(|import| {
                let DirectiveUri::Library { library, .. } = import.directive.uri else {
                    return false;
                };
                let is_shown = import.combinators.iter().all(|c| match c {
                    NamespaceCombinator::Show { shown_names, .. } => {
                        shown_names.iter().any(|&n| ctx.name_str(n) == name)
                    }
                    NamespaceCombinator::Hide { hidden_names, .. } => {
                        !hidden_names.iter().any(|&n| ctx.name_str(n) == name)
                    }
                });
                import.prefix.is_none()
                    && is_shown
                    && drr_core::element::exported(ctx, library, name) == Some(alias)
            })
        })
    }

    /// The part of `typeToCode` for a type with an alias, since 6.15.0.
    fn alias_code(&self, t: TypeId, force_nullable: bool) -> Result<Option<String>> {
        let ctx = self.ctx;
        let Some(id) = ctx.type_alias(t) else {
            return Ok(None);
        };
        let alias = *ctx.alias(id);
        let element = ctx.get(alias.element);
        let args = ctx.list(alias.args).to_vec();
        let Some(aliased) = element.aliased_type.get() else {
            return Ok(None);
        };
        let nullable = self.is_nullable(t) || force_nullable;
        if let Some(parameter) = self.type_parameter(aliased)
            && let Some(index) = element.type_params.iter().position(|&p| p == parameter)
            && let Some(&arg) = args.get(index)
        {
            return Ok(Some(if nullable {
                self.code_with(arg, true)?
            } else {
                self.code(self.non_null(arg))?
            }));
        }
        if !self.is_alias_in_scope(alias.element.raw()) {
            return Ok(None);
        }
        let mut out = self.name(alias.element.raw()).to_owned();
        if !args.is_empty() {
            let args = args
                .into_iter()
                .map(|a| self.code(a))
                .collect::<Result<Vec<_>>>()?;
            out.push_str(&format!("<{}>", args.join(", ")));
        }
        if !self.is_nullable(aliased) && nullable {
            out.push('?');
        }
        Ok(Some(out))
    }

    fn code_with(&self, t: TypeId, force_nullable: bool) -> Result<String> {
        if self.is_6_15()
            && let Some(code) = self.alias_code(t, force_nullable)?
        {
            return Ok(code);
        }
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
        if let Some(parameter) = self.type_parameter(t) {
            if !self.is_6_15() {
                return Ok(self.plain(t));
            }
            // Not `plain`: an alias or a promoted bound does not show.
            let question =
                if self.ctx.nullability_suffix(t) == Nullability::Question || force_nullable {
                    "?"
                } else {
                    ""
                };
            return Ok(format!("{}{question}", self.name(parameter.raw())));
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
            let code = self.code_with(t, default_provided)?;
            let q = question(nullable);
            // Since 6.15.0, also of a type that only implements a number.
            if self.is_6_15() && self.args_of(t, "double").is_some() {
                format!("({expression} as num{q}){q}.toDouble() as {code}")
            } else if self.is_6_15() && self.args_of(t, "int").is_some() {
                format!("({expression} as num{q}){q}.toInt() as {code}")
            } else {
                format!("{expression} as {code}")
            }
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

/// `wrapDefaultValue`: a conditional outside of strings and brackets.
pub fn wrap_default(default: &str) -> String {
    static STRINGS: LazyLock<Regex> = LazyLock::new(|| {
        let pattern = r#"r?('''[\s\S]*?'''|"""[\s\S]*?"""|'[^'\\]*(?:\\.[^'\\]*)*'|"[^"\\]*(?:\\.[^"\\]*)*")"#;
        Regex::new(pattern).expect("a valid pattern")
    });
    static BRACKETS: LazyLock<Regex> = LazyLock::new(|| {
        Regex::new(r"\([^()]*\)|\[[^\[\]]*\]|\{[^{}]*\}").expect("a valid pattern")
    });
    let mut top = STRINGS.replace_all(default, "").into_owned();
    loop {
        let next = BRACKETS.replace_all(&top, "").into_owned();
        if next == top {
            break;
        }
        top = next;
    }
    if top.contains('?') && top.contains(':') {
        format!("({default})")
    } else {
        default.to_owned()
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
        /// A default value is for a missing key, not for `null`.
        checks_key: bool,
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

    pub fn default_of(expression: &str, output: Code) -> Code {
        Code::Default {
            expression: expression.to_owned(),
            output: Box::new(output),
            checks_key: false,
        }
    }

    /// `DefaultContainer.deserialize`; [wraps] puts a conditional default
    /// in parentheses, since 6.15.0.
    pub fn with_default(self, nullable: bool, default: Option<&str>, wraps: bool) -> Code {
        let value = match self {
            Code::Default {
                expression,
                output,
                checks_key,
            } => {
                if checks_key
                    && let Some(default) = default
                    && let Some(key) = expression
                        .strip_prefix("json[")
                        .and_then(|e| e.strip_suffix(']'))
                {
                    return Code::Text(format!("json.containsKey({key}) ? ({output}) : {default}"));
                }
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
            _ if wraps => format!("{value} ?? {}", wrap_default(default)),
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
