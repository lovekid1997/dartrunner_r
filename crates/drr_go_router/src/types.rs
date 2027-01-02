//! `type_helpers.dart`: the code that reads and writes the value of a parameter.

use anyhow::{Context, Result, bail, ensure};
use dartr_element::{
    ConstructorElement, Ctx, EId, ElementId, ExecutableElement, FormalParameterElement,
    InterfaceElement, MethodElement, Tag, TypeId, TypeKind,
};
use dartr_link::dump;
use dartr_typesystem::{TypeExt, TypeSystem};
use drr_core::constants::{Constants, Value, is_instance, peek, peek_string};
use drr_core::element::{
    all_supertypes, annotations, default_value_source, display, has_question, interface_of,
    is_dart_core, metadata,
};
use drr_core::emit::escape;
use drr_core::source::Writes;

use crate::{ROUTE_DATA, Version};

pub const BOOL_CONVERTER: &str = "_$boolConverter";
pub const CONVERT_MAP_VALUE: &str = "_$convertMapValue";
pub const FROM_NAME: &str = "_$fromName";
pub const ITERABLES_EQUAL: &str = "_$iterablesEqual";
const MAP: &str = "Map<String, dynamic>";

/// `_helpers`, in this order.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
enum Helper {
    BigInt,
    Bool,
    DateTime,
    Double,
    Enum,
    ExtensionType,
    Int,
    Num,
    String,
    Uri,
    Iterable,
    Json,
}

const HELPERS: [Helper; 12] = [
    Helper::BigInt,
    Helper::Bool,
    Helper::DateTime,
    Helper::Double,
    Helper::Enum,
    Helper::ExtensionType,
    Helper::Int,
    Helper::Num,
    Helper::String,
    Helper::Uri,
    Helper::Iterable,
    Helper::Json,
];

/// What the generator asks about a parameter of a constructor.
pub struct Parameter {
    pub element: EId<FormalParameterElement>,
    pub name: String,
    pub ty: TypeId,
    pub is_named: bool,
    pub is_required: bool,
    pub default: Option<String>,
}

impl Parameter {
    /// `isExtraField`.
    pub fn is_extra(&self) -> bool {
        self.name == "$extra"
    }
}

#[derive(Clone, Copy)]
pub struct Types<'t, 'a> {
    pub constants: &'t Constants<'a>,
    pub version: Version,
    pub writes: Writes,
}

/// `kebab` of source_helper.
fn kebab(name: &str) -> String {
    let mut out = String::new();
    for (i, c) in name.char_indices() {
        if c.is_ascii_uppercase() && i > 0 {
            out.push('-');
        }
        out.push(c.to_ascii_lowercase());
    }
    out
}

/// `_routeGetterName`.
pub fn getter_name(class: &str) -> String {
    let mut chars = class.chars();
    let first = chars.next().map(char::to_lowercase);
    format!(
        "${}{}",
        first.into_iter().flatten().collect::<String>(),
        chars.as_str()
    )
}

/// `_fieldWithEncoder`.
fn wrapped(code: String, function: Option<&str>) -> String {
    match function {
        Some(function) => format!("{function}({code})"),
        None => code,
    }
}

impl<'t> Types<'t, '_> {
    pub fn ctx(&self) -> Ctx<'t> {
        self.constants.ctx()
    }

    pub fn name(&self, element: ElementId) -> &'t str {
        self.ctx().element_name(element).unwrap_or_default()
    }

    pub fn is_nullable(&self, ty: TypeId) -> bool {
        let ctx = self.ctx();
        matches!(ctx.ty(ty), TypeKind::Dynamic) || has_question(&ctx, ty)
    }

    /// `ensureNotNull`.
    fn bang(&self, ty: TypeId) -> &'static str {
        if self.is_nullable(ty) { "!" } else { "" }
    }

    pub fn is_enum(&self, ty: TypeId) -> bool {
        interface_of(&self.ctx(), ty).is_some_and(|c| c.raw().tag() == Tag::Enum)
    }

    /// Whether the class of [ty] is this one of `dart:core`.
    fn is_core(&self, ty: TypeId, name: &str) -> bool {
        let ctx = self.ctx();
        interface_of(&ctx, ty).is_some_and(|c| is_dart_core(&ctx, c, name))
    }

    /// `TypeChecker.isAssignableFromType`.
    fn extends_core(&self, ty: TypeId, name: &str) -> bool {
        let ctx = self.ctx();
        interface_of(&ctx, ty).is_some_and(|c| {
            is_dart_core(&ctx, c, name)
                || (all_supertypes(&ctx, c).iter()).any(|&s| is_dart_core(&ctx, s, name))
        })
    }

    /// `toStringNonNullable`. Before 4.1.2, without any `?`.
    fn plain(&self, ty: TypeId) -> String {
        let text = display(&self.ctx(), ty);
        if self.version < Version::V4_1_2 {
            return text.replace('?', "");
        }
        text.strip_suffix('?').unwrap_or(&text).to_owned()
    }

    /// `extensionTypeErasure`, when [ty] is an extension type.
    pub fn represented(&self, ty: TypeId) -> Option<TypeId> {
        let ctx = self.ctx();
        let class = interface_of(&ctx, ty)?;
        (class.raw().tag() == Tag::ExtensionType)
            .then(|| TypeSystem::new(ctx).extension_type_erasure(ty))
    }

    pub fn first_argument(&self, ty: TypeId) -> Option<TypeId> {
        let ctx = self.ctx();
        interface_of(&ctx, ty)?;
        ctx.type_arguments(ty).first().copied()
    }

    /// `_matchesType`.
    fn matches(&self, helper: Helper, ty: TypeId) -> Result<bool> {
        Ok(match helper {
            Helper::BigInt => self.extends_core(ty, "BigInt"),
            Helper::Bool => self.is_core(ty, "bool"),
            Helper::DateTime => self.extends_core(ty, "DateTime"),
            Helper::Double => self.is_core(ty, "double"),
            Helper::Enum => self.is_enum(ty),
            Helper::ExtensionType => self.represented(ty).is_some_and(|ty| {
                self.is_enum(ty)
                    || (["String", "int", "double", "num", "bool"].iter())
                        .any(|name| self.is_core(ty, name))
                    || (["BigInt", "DateTime", "Uri"].iter())
                        .any(|name| self.extends_core(ty, name))
            }),
            Helper::Int => self.is_core(ty, "int"),
            Helper::Num => self.is_core(ty, "num"),
            Helper::String => self.is_core(ty, "String"),
            Helper::Uri => self.extends_core(ty, "Uri"),
            Helper::Iterable => self.extends_core(ty, "Iterable"),
            Helper::Json => self.version >= Version::V4_1_0 && self.is_json(ty)?,
        })
    }

    fn helper(&self, ty: TypeId) -> Result<Option<Helper>> {
        for helper in HELPERS {
            if self.matches(helper, ty)? {
                return Ok(Some(helper));
            }
        }
        Ok(None)
    }

    // ---- classes with toJson ----

    /// Whether `lookUpMethod('toJson')` finds a method without parameters.
    fn has_to_json(&self, class: EId<InterfaceElement>) -> Result<bool> {
        let ctx = self.ctx();
        let own = |class: EId<InterfaceElement>| {
            let mut methods = ctx.interface(class).methods.iter();
            let method = methods.find(|m| self.name(m.raw()) == "toJson")?;
            Some(self.parameter_types(method.raw()).is_empty())
        };
        if let Some(own) = own(class) {
            return Ok(own);
        }
        let inherited: Vec<bool> = (all_supertypes(&ctx, class).into_iter())
            .filter_map(own)
            .collect();
        ensure!(
            inherited.windows(2).all(|w| w[0] == w[1]),
            "`{}` inherits different `toJson` methods, which is not supported",
            self.name(class.raw())
        );
        Ok(inherited.first() == Some(&true))
    }

    fn parameter_types(&self, executable: ElementId) -> Vec<TypeId> {
        let ctx = self.ctx();
        let Some(executable) = executable.cast::<ExecutableElement>() else {
            return Vec::new();
        };
        let parameters = ctx.executable(executable).formal_params.iter();
        parameters
            .map(|&p| dump::formal_parameter_type(&ctx, p))
            .collect()
    }

    fn json_constructor(&self, class: EId<InterfaceElement>) -> Option<EId<ConstructorElement>> {
        let ctx = self.ctx();
        let mut all = ctx.interface(class).constructors.iter();
        all.find(|c| self.name(c.raw()) == "fromJson").copied()
    }

    /// `_TypeHelperJson._matchesType`.
    fn is_json(&self, ty: TypeId) -> Result<bool> {
        let Some(class) = interface_of(&self.ctx(), ty) else {
            return Ok(false);
        };
        if !self.has_to_json(class)? {
            return Ok(false);
        }
        if self.is_template(ty)? {
            let argument = self.first_argument(ty).context("a type argument")?;
            return self.is_json(argument);
        }
        let parameters = self
            .json_constructor(class)
            .map(|c| self.parameter_types(c.raw()));
        ensure!(
            parameters.is_some_and(|p| p.len() == 1 && self.plain(p[0]) == MAP),
            self.no_from_json(ty)
        );
        Ok(true)
    }

    fn no_from_json(&self, ty: TypeId) -> String {
        format!(
            "The parameter type `{}` not have a supported fromJson definition.",
            self.plain(ty)
        )
    }

    /// `_isNestedTemplate`: `fromJson(Map<String, dynamic>, T Function(Object?))`.
    fn is_template(&self, ty: TypeId) -> Result<bool> {
        let ctx = self.ctx();
        let class = interface_of(&ctx, ty).context("not a class")?;
        let Some(from_json) = self.json_constructor(class) else {
            return Ok(false);
        };
        let parameters = self.parameter_types(from_json.raw());
        if ctx.type_arguments(ty).len() != 1 || parameters.len() != 2 {
            return Ok(false);
        }
        ensure!(self.plain(parameters[0]) == MAP, self.no_from_json(ty));
        let TypeKind::Function(function) = ctx.ty(parameters[1]) else {
            return Ok(false);
        };
        let of_class = &ctx.interface(class).type_params;
        let parameter = *of_class.first().context("no type parameter")?;
        // 4.1.0 compares `T` with `T extends Bound`.
        let has_bound = self.version < Version::V4_1_1 && ctx.get(parameter).bound.get().is_some();
        let arguments = ctx.list(function.params);
        ensure!(
            arguments.len() == 1
                && !has_bound
                && display(&ctx, function.ret) == self.name(parameter.raw())
                && display(&ctx, arguments[0].ty) == "Object?",
            self.no_from_json(ty)
        );
        Ok(true)
    }

    /// `_helperNameN`.
    fn json_reader(&self, ty: TypeId, index: usize) -> Result<String> {
        let (main, value) = if index == 0 {
            ("String", "jsonDecode(json0)".to_owned())
        } else {
            ("Object?", format!("json{index}"))
        };
        let class = interface_of(&self.ctx(), ty).context("not a class")?;
        let name = self.name(class.raw());
        let inner = if self.is_template(ty)? {
            let argument = self.first_argument(ty).context("a type argument")?;
            format!(",\n    {},\n  ", self.json_reader(argument, index + 1)?)
        } else {
            String::new()
        };
        Ok(format!(
            "({main} json{index}) {{\n  return {name}.fromJson({value} as {MAP}{inner});\n}}"
        ))
    }

    // ---- enums ----

    fn enum_map(&self, ty: TypeId) -> String {
        let class = interface_of(&self.ctx(), ty);
        let name = class.map(|c| self.name(c.raw())).unwrap_or_default();
        format!("_${name}EnumMap")
    }

    /// `_enumMapConst`.
    pub fn enum_constants(&self, ty: TypeId) -> Result<String> {
        let ctx = self.ctx();
        let class = interface_of(&ctx, ty).context("not an enum")?;
        let enum_name = self.name(class.raw());
        let fields = ctx.interface(class).fields.iter().map(|f| f.raw());
        let constants: String = fields
            .filter(|&f| dump::is_enum_constant(&ctx, f))
            .map(|f| {
                let name = self.name(f);
                format!("{enum_name}.{name}: {},\n", escape(&kebab(name)))
            })
            .collect();
        Ok(format!("const {} = {{{constants}}};\n", self.enum_map(ty)))
    }

    // ---- annotations ----

    /// The functions of `CustomParameterCodec`: `encode` and `decode`.
    fn codec(&self, field: ElementId) -> Result<Option<[String; 2]>> {
        if self.version < Version::V4_1_0 {
            return Ok(None);
        }
        let ctx = self.ctx();
        let count = metadata(&ctx, field).len();
        let mut values = (0..count).filter_map(|i| self.constants.annotation(field, i).ok());
        let Some(codec) = values.find(|v| display(&ctx, v.ty) == "CustomParameterCodec") else {
            return Ok(None);
        };
        let function = |name: &str| -> Option<String> {
            let function = codec.get_field(name)?.to_function_value()?;
            let parameters = self.parameter_types(function.raw());
            let returns = dump::return_type(&ctx, function);
            (parameters.len() == 1
                && self.is_core(parameters[0], "String")
                && self.is_core(returns, "String"))
            .then(|| self.name(function.raw()).to_owned())
        };
        match (function("encode"), function("decode")) {
            (Some(encode), Some(decode)) => Ok(Some([encode, decode])),
            _ => bail!("not a well defined CustomParameterCodec decorator"),
        }
    }

    /// The first `@TypedQueryParameter` of a parameter.
    fn query(&self, parameter: EId<FormalParameterElement>) -> Result<Option<Value>> {
        if self.version < Version::V4_2_0 {
            return Ok(None);
        }
        let ctx = self.ctx();
        for (i, annotation) in annotations(&ctx, parameter.raw()).iter().enumerate() {
            let value = annotation.element.context("cannot resolve an annotation");
            let value = value.and_then(|_| self.constants.annotation(parameter.raw(), i))?;
            if is_instance(&ctx, &value, ROUTE_DATA, "TypedQueryParameter") {
                return Ok(Some(value));
            }
        }
        Ok(None)
    }

    /// `uriName`.
    pub fn uri_name(&self, parameter: &Parameter) -> Result<String> {
        let query = self.query(parameter.element)?;
        let name = query.as_ref().map(|q| peek_string(q, "name")).transpose()?;
        let name = name.flatten().unwrap_or_else(|| kebab(&parameter.name));
        Ok(escape(&name))
    }

    /// `decoder`, `encoder` and `compare`, as `qualifiedName`.
    fn function(
        &self,
        parameter: EId<FormalParameterElement>,
        field: &str,
    ) -> Result<Option<String>> {
        if self.version < Version::V4_3_0 {
            return Ok(None);
        }
        let Some(query) = self.query(parameter)? else {
            return Ok(None);
        };
        let Some(function) = peek(&query, field).and_then(Value::to_function_value) else {
            return Ok(None);
        };
        let function = function.raw();
        let name = self.name(function);
        let class = (self.ctx().element_data(function)).and_then(|d| d.enclosing);
        let class = class.map(|c| self.name(c)).unwrap_or_default();
        Ok(Some(match function.tag() {
            Tag::TopLevelFunction => name.to_owned(),
            Tag::Constructor if name.is_empty() || name == "new" => class.to_owned(),
            Tag::Constructor | Tag::Method => format!("{class}.{name}"),
            _ => bail!("`{field}` of @TypedQueryParameter must be a function"),
        }))
    }

    // ---- parameters ----

    pub fn parameter(&self, element: EId<FormalParameterElement>) -> Result<Parameter> {
        let ctx = self.ctx();
        let kind = ctx.get(element).kind;
        Ok(Parameter {
            element,
            name: self.name(element.raw()).to_owned(),
            ty: dump::formal_parameter_type(&ctx, element),
            is_named: !kind.is_positional(),
            is_required: kind.is_required(),
            default: default_value_source(&ctx, element, self.writes)?,
        })
    }

    /// `_stateValueAccess`, after `state.`.
    fn state(&self, parameter: &Parameter, in_path: bool) -> Result<String> {
        let question = self.is_nullable(parameter.ty) || parameter.default.is_some();
        let suffix = if question { "" } else { "!" };
        Ok(if in_path {
            format!("state.pathParameters[{}]{suffix}", escape(&parameter.name))
        } else {
            let name = self.uri_name(parameter)?;
            format!("state.uri.queryParameters[{name}]{suffix}")
        })
    }

    fn with_default(&self, parameter: &Parameter, decoded: String) -> Result<String> {
        let Some(default) = parameter
            .default
            .as_ref()
            .filter(|_| !parameter.is_required)
        else {
            return Ok(decoded);
        };
        self.refuse_nullable_default(parameter)?;
        Ok(format!("{decoded} ?? {default}"))
    }

    pub fn refuse_nullable_default(&self, parameter: &Parameter) -> Result<()> {
        ensure!(
            !self.is_nullable(parameter.ty) || parameter.default.is_none(),
            "Default value used with a nullable type. Only non-nullable type can have a default \
             value."
        );
        Ok(())
    }

    /// `decodeParameter`. [field]: the field with the name of the parameter.
    pub fn decode(
        &self,
        parameter: &Parameter,
        in_path: bool,
        field: Option<ElementId>,
    ) -> Result<String> {
        let ty = parameter.ty;
        if parameter.is_extra() {
            return Ok(format!("state.extra as {}", display(&self.ctx(), ty)));
        }
        let can_be_absent = self.is_nullable(ty) || parameter.default.is_some();
        if let Some(decoder) = self.function(parameter.element, "decoder")? {
            let state = self.state(parameter, in_path)?;
            let decoded = if can_be_absent {
                format!("({state} == null ? null : {decoder}({state}!))")
            } else {
                format!("{decoder}({state})")
            };
            return self.with_default(parameter, decoded);
        }
        let helper = self.helper(ty)?.with_context(|| {
            format!("The parameter type `{}` is not supported.", self.plain(ty))
        })?;
        let codec = field.map(|f| self.codec(f)).transpose()?.flatten();
        let decoder = codec.as_ref().map(|[_, decode]| decode.as_str());
        let decoded = match helper {
            Helper::String => {
                let state = self.state(parameter, in_path)?;
                let decoded = self.with_default(parameter, state)?;
                return Ok(wrapped(decoded, decoder));
            }
            Helper::ExtensionType => self.decode_extension_type(parameter, in_path)?,
            Helper::Iterable => self.decode_iterable(parameter, decoder)?,
            _ if !in_path && can_be_absent => format!(
                "{CONVERT_MAP_VALUE}({}, state.uri.queryParameters, {})",
                self.uri_name(parameter)?,
                self.reader(helper, ty)?
            ),
            _ => {
                let state = self.state(parameter, in_path)?;
                let or_empty = if parameter.is_required { "" } else { " ?? '' " };
                let suffix = if self.is_nullable(ty) || self.is_enum(ty) {
                    "!"
                } else {
                    ""
                };
                let value = wrapped(format!("{state} {or_empty}"), decoder);
                format!("{}({value}){suffix}", self.reader(helper, ty)?)
            }
        };
        self.with_default(parameter, decoded)
    }

    /// `helperName`, for the helpers that have one.
    fn reader(&self, helper: Helper, ty: TypeId) -> Result<String> {
        let parse = |class: &str| {
            let parse = if self.is_nullable(ty) {
                "tryParse"
            } else {
                "parse"
            };
            format!("{class}.{parse}")
        };
        Ok(match helper {
            Helper::BigInt => parse("BigInt"),
            Helper::Bool => BOOL_CONVERTER.to_owned(),
            Helper::DateTime => parse("DateTime"),
            Helper::Double => parse("double"),
            Helper::Enum => format!("{}.{FROM_NAME}", self.enum_map(ty)),
            Helper::Int => parse("int"),
            Helper::Num => parse("num"),
            Helper::Uri => parse("Uri"),
            Helper::Iterable => ITERABLES_EQUAL.to_owned(),
            Helper::Json => self.json_reader(ty, 0)?,
            Helper::ExtensionType | Helper::String => bail!("no function reads this type"),
        })
    }

    fn decode_extension_type(&self, parameter: &Parameter, in_path: bool) -> Result<String> {
        self.refuse_nullable_default(parameter)?;
        let ty = parameter.ty;
        let state = self.state(parameter, in_path)?;
        let question = if parameter.default.is_some() { "?" } else { "" };
        let cast = format!("{}{question}", display(&self.ctx(), ty));
        let represented = self.represented(ty).context("not an extension type")?;
        if self.is_core(represented, "String") {
            return Ok(format!("{state} as {cast}"));
        }
        if self.is_enum(represented) {
            let map = self.enum_map(represented);
            return Ok(format!("{map}.{FROM_NAME}({state}) as {cast}"));
        }
        let name = self.plain(represented);
        Ok(if self.is_nullable(ty) || parameter.default.is_some() {
            format!("{name}.tryParse({state} ?? '') as {cast}")
        } else {
            format!("{name}.parse({state}) as {cast}")
        })
    }

    fn decode_iterable(&self, parameter: &Parameter, decoder: Option<&str>) -> Result<String> {
        let ty = parameter.ty;
        let item = self.first_argument(ty);
        let item = item.context("an iterable without a type argument")?;
        let (mut function, mut cast) = ("(e) => e".to_owned(), String::new());
        // The last one counts.
        for helper in HELPERS {
            if !self.matches(helper, item)?
                || matches!(helper, Helper::ExtensionType | Helper::String)
            {
                continue;
            }
            if !self.is_nullable(item) {
                cast = format!(".cast<{}>()", display(&self.ctx(), item));
            }
            function = self.reader(helper, item)?;
            if let Some(decoder) = decoder {
                function = format!("(e) => {function}({decoder}(e))");
            }
        }
        let can_be_absent = self.is_nullable(ty) || parameter.default.is_some();
        let (convert, or_empty) = if self.extends_core(ty, "List") {
            (".toList()", "?? const []")
        } else if self.extends_core(ty, "Set") {
            (".toSet()", "?? const {}")
        } else {
            ("", "")
        };
        let or_empty = if can_be_absent { "" } else { or_empty };
        Ok(format!(
            "state.uri.queryParametersAll[{}]?.map({function}){cast}{convert}{or_empty}",
            self.uri_name(parameter)?
        ))
    }

    /// `encodeField`, for a getter and the field behind it.
    pub fn encode(
        &self,
        getter: ElementId,
        field: Option<ElementId>,
        constructor: &[Parameter],
    ) -> Result<String> {
        let ctx = self.ctx();
        let name = self.name(getter);
        let executable = getter.cast::<ExecutableElement>();
        let ty = dump::return_type(&ctx, executable.context("a getter")?);
        let access = format!("_self.{name}");
        let parameter = constructor.iter().find(|p| p.name == name);
        let encoder = parameter.map(|p| self.function(p.element, "encoder"));
        if let Some(encoder) = encoder.transpose()?.flatten() {
            return Ok(if self.is_nullable(ty) {
                format!("{access} != null ? {encoder}({access}!) : null")
            } else {
                format!("{encoder}({access})")
            });
        }
        let helper = self.helper(ty)?.with_context(|| {
            format!("The return type `{}` is not supported.", display(&ctx, ty))
        })?;
        let codec = field.map(|f| self.codec(f)).transpose()?.flatten();
        let encoder = codec.as_ref().map(|[encode, _]| encode.as_str());
        self.encode_with(helper, &access, ty, encoder)
    }

    /// `_encode`.
    fn encode_with(
        &self,
        helper: Helper,
        access: &str,
        ty: TypeId,
        encoder: Option<&str>,
    ) -> Result<String> {
        let bang = self.bang(ty);
        Ok(match helper {
            Helper::String => wrapped(access.to_owned(), encoder),
            Helper::Enum => wrapped(format!("{}[{access}{bang}]", self.enum_map(ty)), encoder),
            Helper::Json => wrapped(format!("jsonEncode({access}{bang}.toJson())"), encoder),
            Helper::ExtensionType => {
                let represented = self.represented(ty).context("not an extension type")?;
                if self.is_core(represented, "String") {
                    format!("{access}{bang} as String")
                } else if self.is_enum(represented) {
                    format!(
                        "{}[{access}{bang} as {}]!",
                        self.enum_map(represented),
                        self.plain(represented)
                    )
                } else {
                    format!("{access}{}.toString()", self.bang(represented))
                }
            }
            Helper::Iterable => {
                let item = self.first_argument(ty);
                let item = item.context("an iterable without a type argument")?;
                let question = if self.is_nullable(ty) { "?" } else { "" };
                let mut map = String::new();
                for helper in HELPERS {
                    if self.matches(helper, item)? {
                        let code = self.encode_with(helper, "e", item, encoder)?;
                        map = format!("{question}.map((e) => {code}).toList()");
                    }
                }
                format!("{access}{map}")
            }
            _ => wrapped(format!("{access}{bang}.toString()"), encoder),
        })
    }

    /// `compareField`.
    pub fn compare(&self, parameter: &Parameter, default: &str) -> Result<String> {
        let access = format!("_self.{}", parameter.name);
        if let Some(compare) = self.function(parameter.element, "compare")? {
            return Ok(format!("{compare}({access}, {default})"));
        }
        let helper = self.helper(parameter.ty)?.with_context(|| {
            let ty = display(&self.ctx(), parameter.ty);
            format!("The type `{ty}` is not supported.")
        })?;
        Ok(if helper == Helper::Iterable {
            format!("!{ITERABLES_EQUAL}({access}, {default})")
        } else {
            format!("{access} != {default}")
        })
    }

    /// Whether [class] declares a method with this name.
    pub fn method(&self, class: EId<InterfaceElement>, name: &str) -> Option<EId<MethodElement>> {
        let ctx = self.ctx();
        let mut methods = ctx.interface(class).methods.iter();
        methods.find(|m| self.name(m.raw()) == name).copied()
    }
}
