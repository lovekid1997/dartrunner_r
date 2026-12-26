//! `package:analyzer_buffer`: types and constants as code, with the prefixes of
//! the imports of the library. The original first writes `#{{uri|name}}` and
//! looks for the imports later; here a name gets its prefix at once.

use anyhow::{Context, Result, bail};
use dartr_ast::ParameterKind;
use dartr_element::{
    AliasId, DirectiveUri, EId, ElementId, InterfaceElement, LibraryElement, NamespaceCombinator,
    Nullability, Tag, TypeId, TypeKind,
};
use dartr_link::dump;
use dartr_typesystem::TypeExt;
use drr_core::constants::{Constants, Source, Value};
use drr_core::element::exported;
use drr_core::emit;
use drr_core::revive::revive;

pub struct Code<'c, 'a> {
    pub constants: &'c Constants<'a>,
    pub library: EId<LibraryElement>,
    /// Before analyzer_buffer 0.2, an import with another element of the same
    /// name counts too.
    pub only_names: bool,
    /// Before analyzer 10.2, a constant has its named arguments in the order of
    /// the call, then in that of the declaration.
    pub in_order_of_call: bool,
}

/// What starts a name of the templates: of riverpod, of riverpod_annotation and
/// of `dart:async`.
const MARKS: [char; 3] = ['\u{e000}', '\u{e002}', '\u{e003}'];

/// `(constant)` with or without `const`.
fn leading(add_const: bool) -> &'static str {
    if add_const { "const " } else { "" }
}

impl Code<'_, '_> {
    fn name(&self, element: ElementId) -> String {
        let ctx = self.constants.ctx();
        ctx.element_name(element).unwrap_or_default().to_owned()
    }

    fn library_of(&self, element: ElementId) -> Result<EId<LibraryElement>> {
        let ctx = self.constants.ctx();
        let library = ctx.element_data(element).and_then(|d| d.library);
        library.with_context(|| format!("`{}` is in no library", self.name(element)))
    }

    /// The first import with a [symbol] that [matches], as its prefix.
    fn find(&self, symbol: &str, matches: impl Fn(&str) -> bool) -> Option<String> {
        let ctx = &self.constants.ctx();
        let fragment = ctx.fragment(ctx.get(self.library).first_fragment());
        for import in &fragment.library_imports {
            let DirectiveUri::Library { library, .. } = &import.directive.uri else {
                continue;
            };
            let Some(element) = exported(ctx, *library, symbol) else {
                continue;
            };
            let is_visible = import.combinators.iter().all(|c| {
                let (names, is_show) = match c {
                    NamespaceCombinator::Show { shown_names, .. } => (shown_names, true),
                    NamespaceCombinator::Hide { hidden_names, .. } => (hidden_names, false),
                };
                names.iter().any(|&n| ctx.name_str(n) == symbol) == is_show
            });
            let library = ctx.element_data(element).and_then(|d| d.library);
            let uri = library.map(|l| dump::library_uri(ctx, l));
            if !is_visible || !(self.only_names || uri.is_some_and(&matches)) {
                continue;
            }
            let prefix = import.prefix.and_then(|p| ctx.fragment(p).name);
            let prefix = prefix.map(|p| format!("{}.", ctx.name_str(p)));
            return Some(prefix.unwrap_or_default());
        }
        None
    }

    /// `#{{uri|symbol}}` for a symbol that [library] declares.
    fn symbol(&self, library: EId<LibraryElement>, symbol: &str) -> Result<String> {
        let ctx = &self.constants.ctx();
        let uri = dump::library_uri(ctx, library);
        if library == self.library || uri == "dart:core" {
            return Ok(symbol.to_owned());
        }
        let prefix = self.find(symbol, |other| other == uri);
        let prefix = prefix.with_context(|| {
            format!(
                "Cannot find import for {symbol} in {uri}, and could not automatically import it."
            )
        })?;
        Ok(format!("{prefix}{symbol}"))
    }

    /// The names that the templates mark as those of a package:
    /// `#{{riverpod|Ref}}`. With [prefixed], since 4.0.10, each gets the
    /// prefix of the import that has it.
    pub fn names(&self, code: &str, prefixed: bool) -> Result<String> {
        let mut out = String::new();
        let mut rest = code;
        while let Some(at) = rest.find(MARKS) {
            out.push_str(&rest[..at]);
            let mut chars = rest[at..].chars();
            let package = match chars.next() {
                Some('\u{e000}') => "package:riverpod/",
                Some('\u{e002}') => "package:riverpod_annotation/",
                _ => "dart:async",
            };
            let (name, after) = chars
                .as_str()
                .split_once('\u{e001}')
                .context("a name without its end")?;
            if prefixed {
                let prefix = self.find(name, |uri| uri.starts_with(package));
                let prefix = prefix.with_context(|| {
                    format!(
                        "Cannot find import for {name} in {package}, and could not \
                         automatically import it."
                    )
                })?;
                out.push_str(&prefix);
            }
            out.push_str(name);
            rest = after;
        }
        out.push_str(rest);
        Ok(out)
    }

    /// `asyncValueCode`: of any library of package riverpod.
    pub fn async_value(&self) -> Result<String> {
        let prefix = self.find("AsyncValue", |uri| uri.starts_with("package:riverpod/"));
        let prefix = prefix.context(
            "Cannot find import for AsyncValue in package:riverpod/riverpod.dart, and could not \
             automatically import it.",
        )?;
        Ok(format!("{prefix}AsyncValue"))
    }

    fn list(&self, types: &[TypeId]) -> Result<String> {
        if types.is_empty() {
            return Ok(String::new());
        }
        let types: Result<Vec<String>> = types.iter().map(|&t| self.ty(t)).collect();
        Ok(format!("<{}>", types?.join(", ")))
    }

    /// `DartType.toCode`.
    pub fn ty(&self, ty: TypeId) -> Result<String> {
        let ctx = self.constants.ctx();
        let of_alias = |alias: AliasId| {
            let alias = ctx.alias(alias);
            let element = alias.element.raw();
            let name = self.symbol(self.library_of(element)?, &self.name(element))?;
            anyhow::Ok(format!("{name}{}", self.list(ctx.list(alias.args))?))
        };
        let (code, nullability) = match *ctx.ty(ty) {
            TypeKind::Dynamic => return Ok("dynamic".to_owned()),
            TypeKind::Void => return Ok("void".to_owned()),
            TypeKind::Never(nullability) => ("Never".to_owned(), nullability),
            TypeKind::Interface {
                alias: Some(alias),
                nullability,
                ..
            }
            | TypeKind::TypeParameter {
                alias: Some(alias),
                nullability,
                ..
            }
            | TypeKind::Record {
                alias: Some(alias),
                nullability,
                ..
            } => (of_alias(alias)?, nullability),
            TypeKind::Function(f) => match f.alias {
                Some(alias) => (of_alias(alias)?, f.nullability),
                None => (self.function(ty)?, f.nullability),
            },
            TypeKind::Interface {
                element,
                args,
                nullability,
                ..
            } => {
                let element = element.raw();
                let name = self.symbol(self.library_of(element)?, &self.name(element))?;
                (format!("{name}{}", self.list(ctx.list(args))?), nullability)
            }
            TypeKind::TypeParameter {
                param, nullability, ..
            } => {
                let name = self.name(param.raw());
                let library = ctx.element_data(param.raw()).and_then(|d| d.library);
                let name = match library {
                    Some(library) => self.symbol(library, &name)?,
                    None => name,
                };
                (name, nullability)
            }
            TypeKind::Record {
                positional,
                named,
                nullability,
                ..
            } => {
                let mut fields = Vec::new();
                for &field in ctx.list(positional) {
                    fields.push(format!("{},", self.ty(field)?));
                }
                let mut names = Vec::new();
                for field in ctx.list(named) {
                    names.push(format!(
                        "{} {},",
                        self.ty(field.ty)?,
                        ctx.name_str(field.name)
                    ));
                }
                if !names.is_empty() {
                    fields.push(format!("{{{}}}", names.join(" ")));
                }
                (format!("({})", fields.join(" ")), nullability)
            }
            TypeKind::Invalid | TypeKind::Unknown => bail!("Invalid type found"),
        };
        let question = if nullability == Nullability::Question {
            "?"
        } else {
            ""
        };
        Ok(format!("{code}{question}"))
    }

    /// The code of a function type, without `?`.
    fn function(&self, ty: TypeId) -> Result<String> {
        let ctx = self.constants.ctx();
        let TypeKind::Function(function) = *ctx.ty(ty) else {
            bail!("not a function type");
        };
        let mut groups = [Vec::new(), Vec::new(), Vec::new()];
        for parameter in ctx.list(function.params) {
            let mut code = self.ty(parameter.ty)?;
            let name = parameter.name.map(|n| ctx.name_str(n)).unwrap_or_default();
            if !name.is_empty() {
                code = format!("{code} {name}");
            }
            let group = match parameter.kind {
                ParameterKind::Required => 0,
                ParameterKind::Positional => 1,
                ParameterKind::Named => 2,
                ParameterKind::NamedRequired => {
                    code = format!("required {code}");
                    2
                }
            };
            groups[group].push(code);
        }
        let [required, optional, named] = groups.map(|g| g.join(", "));
        let mut parts = Vec::new();
        if !required.is_empty() {
            parts.push(required);
        }
        if !optional.is_empty() {
            parts.push(format!("[{optional}]"));
        }
        if !named.is_empty() {
            parts.push(format!("{{{named}}}"));
        }
        let returned = self.ty(function.ret)?;
        Ok(format!("{returned} Function({})", parts.join(", ")))
    }

    /// [sources]: the code of the [values], when it is known.
    fn values<'v>(
        &self,
        values: impl Iterator<Item = &'v Value>,
        sources: Option<Vec<Source<'_>>>,
    ) -> Result<String> {
        let values: Vec<&Value> = values.collect();
        let sources = sources.filter(|s| s.len() == values.len());
        let code = values.iter().enumerate().map(|(i, value)| {
            let source = sources.as_ref().map(|s| &s[i]);
            self.constant(value, source, false)
        });
        Ok(code.collect::<Result<Vec<String>>>()?.join(", "))
    }

    /// `DartObject.toCode`.
    pub fn constant(
        &self,
        value: &Value,
        source: Option<&Source<'_>>,
        add_const: bool,
    ) -> Result<String> {
        let ctx = self.constants.ctx();
        let start = leading(add_const);
        if let Some(variable) = value.variable {
            let variable = variable.raw();
            let name = self.name(variable);
            let library = self.library_of(variable)?;
            if variable.tag() == Tag::TopLevelVariable {
                return self.symbol(library, &name);
            }
            let class = ctx.element_data(variable).and_then(|d| d.enclosing);
            let class = class.and_then(|c| c.cast::<InterfaceElement>());
            let Some(class) = class.filter(|_| dump::is_static(&ctx, variable)) else {
                bail!("the constant `{name}` cannot be written as code");
            };
            let class = self.symbol(library, &self.name(class.raw()))?;
            return Ok(format!("{class}.{name}"));
        }
        if value.is_null() {
            return Ok("null".to_owned());
        } else if let Some(text) = value.to_string_value() {
            // The original escapes nothing else.
            let text = text.replace('\'', "\\'").replace('\n', "\\n");
            return Ok(format!("'{text}'"));
        } else if let Some(v) = value.to_int_value() {
            return Ok(v.to_string());
        } else if let Some(v) = value.to_double_value() {
            return Ok(emit::double(v));
        } else if let Some(v) = value.to_bool_value() {
            return Ok(v.to_string());
        } else if let Some((positional, named)) = value.to_record_value() {
            let mut out = format!("{start}(");
            for value in positional {
                out.push_str(&format!("{}, ", self.constant(value, None, false)?));
            }
            for (name, value) in named.iter() {
                out.push_str(&format!("{name}: {}, ", self.constant(value, None, false)?));
            }
            return Ok(out + ")");
        } else if let Some(list) = value.to_list_value() {
            return Ok(format!(
                "{start}[{}]",
                self.values(list.iter(), source.and_then(Source::list_values))?
            ));
        } else if let Some(ty) = value.to_type_value() {
            return self.ty(ty);
        } else if let Some(set) = value.to_set_value() {
            return Ok(format!(
                "{start}{{{}}}",
                self.values(set.iter(), source.and_then(Source::set_values))?
            ));
        } else if let Some(map) = value.to_map_value() {
            let mut entries = Vec::new();
            let sources = source.and_then(Source::map_entries);
            let sources = sources.filter(|s| s.len() == map.iter().count());
            for (i, (key, value)) in map.iter().enumerate() {
                let source = sources.as_ref().map(|s| &s[i]);
                let key = self.constant(key, source.map(|s| &s.0), false)?;
                let value = self.constant(value, source.map(|s| &s.1), false)?;
                entries.push(format!("{key}: {value}"));
            }
            return Ok(format!("{start}{{{}}}", entries.join(", ")));
        } else if value.to_symbol_value().is_some() {
            bail!("Symbol literals are not supported.");
        }

        let revived = revive(self.constants, value, true)?;
        let Some(class) = revived.class else {
            let owner = match value.to_function_value() {
                Some(function) => function.raw(),
                None => drr_core::element::interface_of(&ctx, value.ty)
                    .context("a constant without a class")?
                    .raw(),
            };
            return self.symbol(self.library_of(owner)?, &revived.accessor);
        };
        let class = class.raw();
        let mut out = format!(
            "{start}{}",
            self.symbol(self.library_of(class)?, &self.name(class))?
        );
        if !revived.accessor.is_empty() {
            out.push_str(&format!(".{}", revived.accessor));
        }
        let sources = source.and_then(Source::arguments).unwrap_or_default();
        let mut values = revived.arguments;
        let place = |name: &Option<String>| sources.iter().position(|a| a.0 == *name);
        if self.in_order_of_call && values.iter().filter(|a| a.0.is_some()).count() > 1 {
            let is_known = |a: &(Option<String>, Value)| a.0.is_none() || place(&a.0).is_some();
            if !values.iter().all(is_known) {
                bail!("the order of the arguments of a constant is not known");
            }
            values.sort_by_key(|a| a.0.as_ref().map(|_| place(&a.0)));
        }
        let mut positional = sources.iter().filter(|a| a.0.is_none());
        let mut arguments = Vec::new();
        for (name, value) in &values {
            let source = match name {
                None => positional.next(),
                Some(_) => sources.iter().find(|a| a.0 == *name),
            };
            let value = self.constant(value, source.map(|a| &a.1), false)?;
            arguments.push(match name {
                Some(name) => format!("{name}: {value}"),
                None => value,
            });
        }
        Ok(format!("{out}({})", arguments.join(", ")))
    }
}
