//! Reads the annotated classes of a library. Ported from freezed 2.5.2:
//! `lib/src/parse_generator.dart`, `lib/src/freezed_generator.dart`,
//! `lib/src/ast.dart` and `parseTypeSource` of
//! `lib/src/templates/concrete_template.dart`.

use std::cell::RefCell;
use std::collections::HashSet;
use std::sync::{Arc, LazyLock};

use anyhow::{Context, Result, anyhow, bail};
use dartr_ast::{
    Ast, BlockClassBody, BlockFunctionBody, ClassDeclaration, ConstructorDeclaration,
    EmptyFunctionBody, ExpressionFunctionBody, FieldDeclaration, FormalParameter, Id,
    MethodDeclaration, ParameterKind, RegularFormalParameter, VariableDeclaration,
};
use dartr_ast_builder::ParsedUnit;
use dartr_element::{
    ClassElement, Ctx, DirectiveUri, EId, ElementId, FormalParameterElement, InterfaceElement,
    LibraryElement, TypeId, TypeKind, type_parameter_display_string,
};
use dartr_link::dump;
use dartr_resolver::element_metadata::{AnnotationRef, flags};
use dartr_typesystem::{TypeExt, TypeSystem};
use drr_core::constants::{Constants, Value, is_instance};
use drr_core::package::to_os;
use drr_core::session::Library;
use drr_core::source::source;
use regex::Regex;

use crate::Version;
use crate::config::{Config, UnionCase};
use crate::model::*;
use crate::semantic::*;

pub struct Parser<'c, 'a, 'e> {
    pub(crate) ctx: &'c Ctx<'a>,
    pub(crate) constants: &'c Constants<'e>,
    pub(crate) library: &'c Library,
    pub(crate) defaults: &'c Config,
    prefixes: Prefixes,
    /// One of all types that are equal in Dart.
    types: RefCell<Vec<TypeId>>,
}

/// The annotations of a parameter.
pub(crate) struct ParameterAnnotations {
    /// `defaultValue`.
    pub default: Option<String>,
    /// All but `@Default` and `@required`.
    pub decorators: Vec<String>,
    pub has_required: bool,
    pub has_json_key: bool,
}

/// A parameter with its element type, which `model::Parameter` lacks.
struct TypedParameter {
    parameter: Parameter,
    property: Property,
    ty: TypeId,
}

/// The text between the last `=` of a constructor and `<` or `;`, unless a `=>`
/// is after it: `_getConstructorRedirectedName`.
fn text_after_equals(ast: &Ast, node: Id<ConstructorDeclaration>) -> Option<String> {
    let tokens = &ast.tokens;
    let end = ast.end_token(node);
    if tokens.lexeme(end) != ";" {
        return None;
    }
    let first = ast[node]
        .type_name
        .map_or(ast.begin_token(node), |t| ast[t].token);
    let first = tokens.offset(first);
    let mut equals = end;
    while tokens.lexeme(equals) != "=" {
        if tokens.lexeme(equals) == "=>" || tokens.offset(equals) <= first {
            return None;
        }
        equals = tokens.previous(equals);
    }
    let mut last = equals;
    while !matches!(tokens.lexeme(last), "<" | ";") {
        last = tokens.next(last);
    }
    let range = tokens.byte_range(equals).end..tokens.byte_range(last).start;
    Some(tokens.source[range].trim().to_owned())
}

impl<'c, 'a, 'e> Parser<'c, 'a, 'e> {
    pub fn new(
        ctx: &'c Ctx<'a>,
        constants: &'c Constants<'e>,
        library: &'c Library,
        defaults: &'c Config,
    ) -> Self {
        Parser {
            ctx,
            constants,
            library,
            defaults,
            prefixes: Prefixes::of(ctx, library.element),
            types: RefCell::default(),
        }
    }

    pub fn global_data(&self) -> GlobalData {
        let available =
            |package: &str, name: &str| is_available(self.ctx, self.library.element, package, name);
        GlobalData {
            has_json: available("json_annotation", "JsonSerializable"),
            has_diagnostics: available("flutter", "DiagnosticableTreeMixin"),
        }
    }

    /// The data of every annotated class, in source order.
    pub fn parse(&self, global: GlobalData) -> Result<Vec<Data>> {
        self.each_class(|unit, class, element, name, annotation| {
            self.parse_class(unit, class, element, name, annotation, global)
        })
    }

    /// Runs [parse] for every annotated class, in source order.
    pub(crate) fn each_class<T>(
        &self,
        parse: impl Fn(&ParsedUnit, Id<ClassDeclaration>, EId<ClassElement>, &str, &Value) -> Result<T>,
    ) -> Result<Vec<T>> {
        let library: EId<LibraryElement> = self.library.element;
        let classes = &self.ctx.get(library).classes;
        self.check_others()?;
        let mut out = Vec::new();
        for unit in self.units() {
            let ast = &unit.ast;
            for &member in ast.list(ast[unit.unit].declarations) {
                let Some(class) = ast.cast::<ClassDeclaration>(member) else {
                    continue;
                };
                let name = class_name(ast, class)?;
                let element = classes
                    .iter()
                    .copied()
                    .find(|c| self.ctx.element_name(c.raw()) == Some(name.as_str()))
                    .with_context(|| format!("class {name} has no element"))?;
                let Some(annotation) = self.freezed_annotation(element.raw())? else {
                    continue;
                };
                let line = unit.line_info.get_location(ast.offset(class)).line_number;
                let data = parse(unit, class, element, &name, &annotation)
                    .with_context(|| format!("class {name} (line {line} of its file)"))?;
                out.push(data);
            }
        }
        Ok(out)
    }

    /// The original only accepts the annotation on classes. From 2.5.0 it does
    /// nothing at all without a class.
    fn check_others(&self) -> Result<()> {
        let library = self.library.element;
        let has_class = !self.ctx.get(library).classes.is_empty();
        if self.defaults.version >= Version::V2_5_0 && !has_class {
            return Ok(());
        }
        if self.defaults.version < Version::V2_4_4 {
            check_annotations(self.constants, library, &["Freezed"])?;
        }
        let data = self.ctx.get(library);
        let accessors = (data.getters.iter().map(|e| e.raw()))
            .chain(data.setters.iter().map(|e| e.raw()))
            .filter(|&e| !dump::is_origin_variable(self.ctx, e));
        let elements = top_level_elements(self.ctx, library).into_iter();
        for element in elements.chain(accessors) {
            // For newer versions, a declaration of variables has no element.
            if self.defaults.version >= Version::V2_4_8
                && element.tag() == dartr_element::Tag::TopLevelVariable
            {
                continue;
            }
            let is_class = element.cast::<ClassElement>().is_some()
                && !dump::is_mixin_application(self.ctx, element);
            if !is_class && self.freezed_annotation(element)?.is_some() {
                let name = self.ctx.element_name(element).unwrap_or_default();
                bail!("@freezed is only for classes, not for `{name}`");
            }
        }
        Ok(())
    }

    /// The units with classes to generate for.
    fn units(&self) -> &'c [Arc<ParsedUnit>] {
        let units = &self.library.units;
        match self.defaults.version {
            // 2.4.8 only reads the defining unit.
            Version::V2_4_8 => &units[..1],
            // 2.5.0 only reads the unit of the first class.
            Version::V2_5_0 => {
                let has_class = |unit: &Arc<ParsedUnit>| {
                    let ast = &unit.ast;
                    let members = ast.list(ast[unit.unit].declarations);
                    members.iter().any(|&m| ast.is::<ClassDeclaration>(m))
                };
                let first = units.iter().position(has_class).unwrap_or(0);
                &units[first..=first]
            }
            _ => units,
        }
    }

    /// `typeChecker.firstAnnotationOf`: the value of the first `@Freezed`.
    fn freezed_annotation(&self, element: ElementId) -> Result<Option<Value>> {
        let ctx = self.ctx;
        for (i, a) in drr_core::element::annotations(ctx, element)
            .iter()
            .enumerate()
        {
            // The type of a constant can be a superclass, which has no name to
            // look for. A type that is not known is not `Freezed`.
            if a.element.is_none() {
                continue;
            }
            let value = match self.constants.annotation(element, i) {
                Ok(value) => value,
                Err(_) if !is_freezed_annotation(ctx, a, "Freezed") => continue,
                Err(error) => return Err(error),
            };
            if is_instance(ctx, &value, FREEZED_ANNOTATION, "Freezed") {
                return Ok(Some(value));
            }
        }
        Ok(None)
    }

    fn parse_class(
        &self,
        unit: &ParsedUnit,
        class: Id<ClassDeclaration>,
        element: EId<ClassElement>,
        name: &str,
        annotation: &Value,
        global: GlobalData,
    ) -> Result<Data> {
        let ast = &unit.ast;
        let config = self.defaults.with_annotation(annotation)?;
        let body = ast
            .cast::<BlockClassBody>(ast[class].body)
            .with_context(|| {
                format!("Marked {name} with @freezed, but freezed has nothing to generate")
            })?;
        let members = ast.list(ast[body].members);
        let constructors: Vec<Id<ConstructorDeclaration>> =
            members.iter().filter_map(|&m| ast.cast(m)).collect();
        let should_use_extends = constructors.iter().any(|&c| {
            ast[c].factory_keyword.is_none()
                && ast[c].name.is_some_and(|n| ast.tokens.lexeme(n) == "_")
        });
        for &member in members {
            check_field_usage(ast, member.raw(), should_use_extends, false)?;
        }

        let mut details = Vec::new();
        let mut types: Vec<Vec<TypedParameter>> = Vec::new();
        for &c in &constructors {
            if let Some((d, t)) = self.parse_constructor(unit, c, element, name, &config)? {
                details.push(d);
                types.push(t);
            }
        }
        if details.is_empty() {
            bail!("Marked {name} with @freezed, but freezed has nothing to generate");
        }
        if details.len() > 1 && details.iter().any(|c| c.name.starts_with('_')) {
            bail!("A freezed union cannot have private constructors");
        }
        if let Some(fallback) = &config.fallback_union
            && !details.iter().any(|c| c.is_fallback)
        {
            bail!("Fallback union was specified but no {fallback} constructor exists.");
        }

        let is_union = details
            .iter()
            .any(|c| !c.name.is_empty() && !c.name.starts_with('_'));
        // `_needsJsonSerializable`: the first `fromJson` factory decides.
        let needs_json = global.has_json
            && constructors
                .iter()
                .find(|&&c| {
                    ast[c].factory_keyword.is_some()
                        && ast[c]
                            .name
                            .is_some_and(|n| ast.tokens.lexeme(n) == "fromJson")
                })
                .is_some_and(|&c| {
                    if config.version >= Version::V2_4_8 {
                        ast.is::<ExpressionFunctionBody>(ast[c].body)
                    } else {
                        // Everything that ends with `;`.
                        !ast.is::<BlockFunctionBody>(ast[c].body)
                    }
                });
        let (readable, cloneable) = self.common_properties(&types);
        Ok(Data {
            version: config.version,
            name: name.to_owned(),
            union_key: config.union_key,
            generate_copy_with: config.copy_with.unwrap_or(true),
            generate_equal: config
                .equal
                .unwrap_or_else(|| !self.has_method(element.upcast(), "==")),
            generate_to_string: config
                .to_string_override
                .unwrap_or_else(|| !self.has_method(element.upcast(), "toString")),
            map: MapConfig {
                map: config.map.base.unwrap_or(is_union),
                map_or_null: config.map.or_null.unwrap_or(is_union),
                maybe_map: config.map.maybe.unwrap_or(is_union),
            },
            when: WhenConfig {
                when: config.when.base.unwrap_or(is_union),
                when_or_null: config.when.or_null.unwrap_or(is_union),
                maybe_when: config.when.maybe.unwrap_or(is_union),
            },
            generate_from_json: config.from_json.unwrap_or(needs_json),
            generate_to_json: config.to_json.unwrap_or(needs_json),
            make_collections_immutable: config.make_collections_unmodifiable,
            constructors: details,
            generics_definition: self.generics_definition(element),
            generics_parameter: self.generics_parameter(element),
            should_use_extends,
            generic_argument_factories: config.generic_argument_factories,
            readable_properties: readable,
            cloneable_properties: cloneable,
        })
    }

    /// The representative of the types that are equal to [ty].
    pub(crate) fn canonical(&self, ty: TypeId) -> TypeId {
        let system = TypeSystem::new(*self.ctx);
        let mut types = self.types.borrow_mut();
        let found = types.iter().copied().find(|&t| system.dart_eq(t, ty));
        found.unwrap_or_else(|| {
            types.push(ty);
            ty
        })
    }

    pub(crate) fn generics_definition(&self, class: EId<ClassElement>) -> GenericsDefinition {
        let parameters = self.ctx.get(class).type_params.iter();
        let text = |&p: &_| self.with_dynamic(type_parameter_display_string(self.ctx, p));
        GenericsDefinition(parameters.map(text).collect())
    }

    pub(crate) fn generics_parameter(&self, class: EId<ClassElement>) -> GenericsParameter {
        let parameters = self.ctx.get(class).type_params.iter();
        let names = parameters.map(|p| self.ctx.element_name(p.raw()).unwrap_or_default());
        GenericsParameter(names.map(str::to_owned).collect())
    }

    pub(crate) fn has_own_method(&self, class: EId<InterfaceElement>, name: &str) -> bool {
        let mut methods = self.ctx.interface(class).methods.iter();
        methods.any(|m| self.ctx.element_name(m.raw()) == Some(name))
    }

    /// `hasCustomToString` and `hasCustomEquals`.
    pub(crate) fn has_method(&self, class: EId<InterfaceElement>, name: &str) -> bool {
        let ctx = self.ctx;
        std::iter::once(class)
            .chain(all_supertypes(ctx, class))
            .filter(|&c| !is_dart_core(ctx, c, "Object"))
            .any(|c| self.has_own_method(c, name))
    }

    fn parse_constructor(
        &self,
        unit: &ParsedUnit,
        node: Id<ConstructorDeclaration>,
        class: EId<ClassElement>,
        class_name: &str,
        config: &Config,
    ) -> Result<Option<(ConstructorDetails, Vec<TypedParameter>)>> {
        let ctx = self.ctx;
        let ast = &unit.ast;
        let c = &ast[node];
        let mut name = c.name.map(|n| ast.tokens.lexeme(n)).unwrap_or_default();
        // From 2.4.8, the original takes the name from the code. It then writes
        // code that does not parse.
        if name == "new" && self.defaults.version < Version::V2_4_8 {
            name = "";
        }
        let parameters = ast.list(ast[c.parameters].parameters);
        // Before 2.4.8, the original takes the text after the last `=`.
        let is_read = c.factory_keyword.is_some() && name != "fromJson";
        let last_equals = (is_read && self.defaults.version < Version::V2_4_8)
            .then(|| text_after_equals(ast, node))
            .flatten();
        if last_equals.is_some() && c.redirected_constructor.is_none() {
            bail!("constructor {class_name}.{name}: freezed takes the last `=` for a redirect");
        }
        if c.factory_keyword.is_none() {
            if name != "_" || !parameters.is_empty() {
                bail!(
                    "Classes decorated with @freezed can only have a single non-factory, without parameters, and named MyClass._()"
                );
            }
            return Ok(None);
        }
        let Some(redirected) = c.redirected_constructor else {
            return Ok(None);
        };
        if name == "fromJson" {
            return Ok(None);
        }
        let redirected_name = last_equals.unwrap_or_else(|| {
            let ty = &ast[ast[redirected].type_];
            ast.tokens.lexeme(ty.name).to_owned()
        });
        let element = ctx
            .get(class)
            .constructors
            .iter()
            .copied()
            .find(|&e| {
                let found = ctx.element_name(e.raw()).unwrap_or_default();
                found == name || (name.is_empty() && found == "new")
            })
            .with_context(|| format!("constructor {class_name}.{name} has no element"))?;

        let elements = &ctx.get(element).formal_params;
        if elements.len() != parameters.len() {
            bail!("constructor {class_name}.{name}: parameters do not match their elements");
        }
        let mut typed = Vec::new();
        let mut cloneable = Vec::new();
        let mut list = Parameters::default();
        for (&p, &e) in parameters.iter().zip(elements) {
            let (parameter, kind) = self.parse_parameter(unit, p, e, config, class_name, name)?;
            let name = &parameter.parameter.name;
            cloneable.extend(self.deep_cloneable_property(name, parameter.ty)?);
            let target = if kind.is_required_positional() {
                &mut list.required_positional
            } else if kind.is_optional_positional() {
                &mut list.optional_positional
            } else {
                &mut list.named
            };
            target.push(parameter.parameter.clone());
            typed.push(parameter);
        }

        let annotations = drr_core::element::annotations(ctx, element.raw());
        // The original also fails when any of them is not valid.
        let values = self.constants.annotations(element.raw())?;
        let freezed = |name: &'static str| {
            values
                .iter()
                .filter(move |v| is_instance(ctx, v, FREEZED_ANNOTATION, name))
        };
        let mut asserts = Vec::new();
        for value in freezed("Assert") {
            asserts.push(Assert {
                eval: value
                    .get_field("eval")
                    .and_then(Value::to_string_value)
                    .context("@Assert has no condition")?
                    .to_owned(),
                message: value
                    .get_field("message")
                    .and_then(Value::to_string_value)
                    .map(str::to_owned),
            });
        }
        let union_value = match freezed("FreezedUnionValue").next() {
            Some(value) => value
                .get_field("value")
                .and_then(Value::to_string_value)
                .context("@FreezedUnionValue has no value")?
                .to_owned(),
            None => union_value(name, config.union_value_case.unwrap_or_default()),
        };
        let generics: Vec<String> = ctx
            .get(class)
            .type_params
            .iter()
            .map(|p| format!("${}", ctx.element_name(p.raw()).unwrap_or_default()))
            .collect();
        let mut escaped_name = class_name.replace('$', "\\$");
        if !generics.is_empty() {
            escaped_name.push_str(&format!("<{}>", generics.join(", ")));
        }
        if !name.is_empty() {
            let name = if config.version >= Version::V2_3_3 {
                name.replace('$', "\\$")
            } else {
                name.to_owned()
            };
            escaped_name.push_str(&format!(".{name}"));
        }
        let json_name = if name.is_empty() { "default" } else { name };
        let details = ConstructorDetails {
            name: name.to_owned(),
            union_value,
            is_const: c.const_keyword.is_some(),
            redirected_name,
            parameters: list,
            implied_properties: typed.iter().map(|t| t.property.clone()).collect(),
            is_default: name.is_empty(),
            is_fallback: config.fallback_union.as_deref() == Some(json_name),
            has_json_serializable: annotations
                .iter()
                .any(|a| is_json_annotation(ctx, a, "json_serializable.dart", "JsonSerializable")),
            escaped_name,
            with_decorators: self.type_decorators(&values, "With")?,
            implements_decorators: self.type_decorators(&values, "Implements")?,
            decorators: self.other_decorators(&annotations),
            cloneable_properties: cloneable,
            asserts,
        };
        Ok(Some((details, typed)))
    }

    /// The annotations that are not of freezed.
    pub(crate) fn other_decorators(&self, annotations: &[AnnotationRef<'_>]) -> Vec<String> {
        let ctx = self.ctx;
        let is_other = |a: &&AnnotationRef<'_>| {
            let library = a.element.and_then(|e| ctx.element_data(e)?.library);
            let uri = library.map(|l| dump::library_uri(ctx, l));
            !uri.is_some_and(|u| u.starts_with("package:freezed_annotation/"))
        };
        let others = annotations.iter().filter(is_other);
        others
            .map(|a| source(a.ast, a.node, self.defaults.writes))
            .collect()
    }

    /// `_withDecorationTypes` and `_implementsDecorationTypes`.
    pub(crate) fn type_decorators(&self, annotations: &[Value], name: &str) -> Result<Vec<String>> {
        let ctx = self.ctx;
        let mut out: Vec<String> = Vec::new();
        for value in annotations {
            // `isExactlyType`: not a subclass.
            let class = interface_of(ctx, value.ty);
            if !class.is_some_and(|c| is_named(ctx, c.raw(), FREEZED_ANNOTATION, name)) {
                continue;
            }
            let text = match value
                .get_field("stringType")
                .and_then(Value::to_string_value)
            {
                Some(text) => text.to_owned(),
                None => {
                    let &TypeKind::Interface { args, .. } = ctx.ty(value.ty) else {
                        bail!("@{name} is not a class");
                    };
                    let &[ty] = ctx.list(args) else {
                        bail!("@{name} needs exactly one type argument");
                    };
                    let code = if self.defaults.version >= Version::V4_0_0 {
                        type_code(ctx, self.library.element, ty)?
                    } else {
                        None
                    };
                    let text = code.unwrap_or_else(|| self.type_string(ty));
                    // Until 2.5.3, written without nullability.
                    if self.defaults.version < Version::V2_5_3 {
                        text.replace('?', "")
                    } else {
                        text
                    }
                }
            };
            // Since 3.0.0, the same type can be there twice.
            if self.defaults.version >= Version::V3_0_0 || !out.contains(&text) {
                out.push(text);
            }
        }
        Ok(out)
    }

    /// `ParametersTemplate.fromParameterList` and
    /// `Property.fromFormalParameter` for one parameter.
    fn parse_parameter(
        &self,
        unit: &ParsedUnit,
        node: Id<FormalParameter>,
        element: EId<FormalParameterElement>,
        config: &Config,
        class_name: &str,
        constructor: &str,
    ) -> Result<(TypedParameter, ParameterKind)> {
        let ctx = self.ctx;
        let ast = &unit.ast;
        let node = ast
            .cast::<RegularFormalParameter>(node)
            .context("`this.` and `super.` parameters are not supported")?;
        let p = &ast[node];
        let name_token = p.name.context("a parameter has no name")?;
        let name = ast.tokens.lexeme(name_token).to_owned();
        let ty = dump::formal_parameter_type(ctx, element);
        let kind = p.kind;

        let ParameterAnnotations {
            default: default_value_source,
            decorators,
            has_required,
            has_json_key,
        } = self.parameter_annotations(element, ty)?;

        let ctor = if constructor.is_empty() {
            String::new()
        } else {
            format!(".{constructor}")
        };
        if kind.is_optional()
            && default_value_source.is_none()
            && !has_question(ctx, ty)
            && !is_dynamic(ctx, ty)
        {
            bail!(
                "The parameter `{name}` of `{class_name}{ctor}` is non-nullable but is neither required nor marked with @Default"
            );
        }
        if default_value_source.is_some() && (has_required || kind.is_required_positional()) {
            bail!("@Default cannot be used on non-optional parameters (`{name}`)");
        }

        // `beginToken.precedingComments`, doc comments or not.
        let begin = ast
            .list(p.metadata)
            .first()
            .map(|&a| ast[a].at_sign)
            .or(p.required_keyword)
            .or(p.covariant_keyword)
            .or(p.const_final_or_var_keyword)
            .or(p.type_.map(|t| ast.begin_token(t)))
            .unwrap_or(name_token);
        let mut doc = String::new();
        for comment in ast.tokens.comments(begin) {
            doc.push_str(ast.tokens.lexeme(comment));
            doc.push('\n');
        }

        let is_final = config.add_implicit_final
            || p.const_final_or_var_keyword
                .is_some_and(|k| ast.tokens.lexeme(k) == "final");
        let before = &ast.tokens.source[..ast.tokens.byte_range(name_token).start];
        let parameter = Parameter {
            ty: self.parse_type_source(ty, before),
            name,
            default_value_source,
            is_required: kind.is_required_named(),
            is_final,
            flags: type_flags(ctx, ty, config.version),
            decorators,
            show_default_value: true,
            doc,
            is_local: false,
        };
        let property = Property {
            has_json_key,
            ..Property::from_parameter(&parameter)
        };
        let typed = TypedParameter {
            parameter,
            property,
            ty,
        };
        Ok((typed, kind))
    }

    pub(crate) fn parameter_annotations(
        &self,
        element: EId<FormalParameterElement>,
        ty: TypeId,
    ) -> Result<ParameterAnnotations> {
        let ctx = self.ctx;
        let mut default_value_source = None;
        let mut decorators = Vec::new();
        let mut has_required = false;
        let mut has_json_key = false;
        for (i, a) in drr_core::element::annotations(ctx, element.raw())
            .into_iter()
            .enumerate()
        {
            // `defaultValue` evaluates them up to `@Default`.
            if default_value_source.is_none() {
                self.constants.annotation(element.raw(), i)?;
            }
            if is_freezed_annotation(ctx, &a, "Default") {
                if default_value_source.is_none() {
                    default_value_source = Some(self.default_value(&a, ty)?);
                }
                continue;
            }
            has_json_key |= is_json_annotation(ctx, &a, "json_key.dart", "JsonKey");
            if a.is(ctx, flags::REQUIRED) {
                has_required = true;
            } else {
                decorators.push(source(a.ast, a.node, self.defaults.writes));
            }
        }
        Ok(ParameterAnnotations {
            default: default_value_source,
            decorators,
            has_required,
            has_json_key,
        })
    }

    /// `DefaultValue.defaultValue`.
    fn default_value(&self, annotation: &AnnotationRef<'_>, ty: TypeId) -> Result<String> {
        let source = source(annotation.ast, annotation.node, self.defaults.writes);
        let value = source
            .strip_prefix("@Default(")
            .and_then(|s| s.strip_suffix(')'))
            .with_context(|| format!("unsupported form of @Default: {source}"))?;
        let is_string =
            interface_of(self.ctx, ty).is_some_and(|c| is_dart_core(self.ctx, c, "String"));
        let needs_const = !is_string
            && !value.trim_start().starts_with("const")
            && value.contains(['(', '[', '{']);
        Ok(if needs_const {
            format!("const {value}")
        } else {
            value.to_owned()
        })
    }

    /// `parseTypeSource`. [before] is the source up to the parameter name.
    /// A type that is not generated yet is unknown, so its name comes from
    /// the source.
    pub(crate) fn parse_type_source(&self, ty: TypeId, before: &str) -> Option<String> {
        static SIMPLE: LazyLock<Regex> =
            LazyLock::new(|| Regex::new(r"([$A-Za-z0-9_]+\??)\s+$").expect("valid regex"));
        static OLD_SIMPLE: LazyLock<Regex> =
            LazyLock::new(|| Regex::new(r"([A-Za-z0-9_]+\??)\s+$").expect("valid regex"));
        static OLD_GENERIC: LazyLock<Regex> = LazyLock::new(|| {
            Regex::new(r"([A-Za-z0-9_]+<[^\n\r\u{2028}\u{2029}]+?>\??)\s+$").expect("valid regex")
        });
        static GENERIC: LazyLock<Regex> = LazyLock::new(|| {
            Regex::new(r"([$A-Za-z0-9_]+<[^\n\r\u{2028}\u{2029}]+?>\??)\s+$").expect("valid regex")
        });
        let ctx = self.ctx;
        let version = self.defaults.version;
        // `\w` does not match `$`.
        let (simple, generic) = if version >= Version::V2_3_4 {
            (&SIMPLE, &GENERIC)
        } else {
            (&OLD_SIMPLE, &OLD_GENERIC)
        };
        let mut text = self.with_dynamic(display(ctx, ty));
        if !self.defaults.knows_extension_types
            && text.contains("InvalidType")
            && self.names_extension_type(before)
        {
            // Older analyzers read something else, of type `dynamic`.
            text = text.replace("InvalidType", "dynamic");
        }
        let looks_invalid = version >= Version::V2_3_5 && text.contains("InvalidType");
        if text.contains("dynamic") || looks_invalid {
            if is_dynamic(ctx, ty) {
                return simple.captures(before).map(|c| c[1].to_owned());
            }
            if matches!(ctx.ty(ty), TypeKind::Interface { .. }) {
                return Some(generic.captures(before).map_or(text, |c| c[1].to_owned()));
            }
        }
        Some(self.type_string(ty))
    }

    /// Whether an import has an extension type that the last line of [before]
    /// names. The code of the import is needed: without the language version,
    /// it is a syntax error.
    fn names_extension_type(&self, before: &str) -> bool {
        static DECLARED: LazyLock<Regex> = LazyLock::new(|| {
            Regex::new(r"(?m)^\s*extension\s+type\s+(?:const\s+)?([\w$]+)").expect("valid regex")
        });
        let ctx = self.ctx;
        let library_of = |uri: &DirectiveUri| match uri {
            DirectiveUri::Library { library, .. } => Some(*library),
            _ => None,
        };
        let fragment =
            |library: EId<LibraryElement>| ctx.fragment(ctx.get(library).first_fragment());
        let line = before.trim_end().lines().last().unwrap_or_default();
        let is_word = |c: char| c.is_alphanumeric() || c == '_' || c == '$';
        let words: Vec<&str> = line.split(|c| !is_word(c)).collect();
        self.constants.reads_more();
        let imports = &fragment(self.library.element).library_imports;
        let mut todo: Vec<_> = (imports.iter())
            .filter_map(|i| library_of(&i.directive.uri))
            .collect();
        let mut seen = HashSet::new();
        while let Some(library) = todo.pop() {
            if !seen.insert(library) || dump::library_uri(ctx, library).starts_with("dart:") {
                continue;
            }
            let fragment = fragment(library);
            let code = std::fs::read_to_string(to_os(&fragment.source.path)).unwrap_or_default();
            if DECLARED
                .captures_iter(&code)
                .any(|c| words.contains(&c.get(1).map_or("", |n| n.as_str())))
            {
                return true;
            }
            let exports = fragment.library_exports.iter();
            todo.extend(exports.filter_map(|e| library_of(&e.directive.uri)));
        }
        false
    }

    pub(crate) fn type_string(&self, ty: TypeId) -> String {
        let fix_invalid = self.defaults.version >= Version::V2_3_5;
        let text = resolve_full_type_string(self.ctx, &self.prefixes, ty, fix_invalid);
        self.with_dynamic(text)
    }

    /// Analyzers before 5.13 have no `InvalidType`.
    pub(crate) fn with_dynamic(&self, text: String) -> String {
        if self.defaults.invalid_is_dynamic {
            text.replace("InvalidType", "dynamic")
        } else {
            text
        }
    }

    /// `_cloneableProperties` for one parameter.
    pub(crate) fn deep_cloneable_property(
        &self,
        name: &str,
        ty: TypeId,
    ) -> Result<Option<DeepCloneableProperty>> {
        let ctx = self.ctx;
        let TypeKind::Interface { element, args, .. } = *ctx.ty(ty) else {
            return Ok(None);
        };
        if element.raw().cast::<ClassElement>().is_none() {
            return Ok(None);
        }
        let Some(annotation) = self.freezed_annotation(element.raw())? else {
            return Ok(None);
        };
        // Releases before 2.3.0 do not look at `copyWith` of the other class.
        if self.defaults.version >= Version::V2_3_0
            && self.defaults.with_annotation(&annotation)?.copy_with == Some(false)
        {
            return Ok(None);
        }
        Ok(Some(DeepCloneableProperty {
            name: name.to_owned(),
            type_name: ctx
                .element_name(element.raw())
                .unwrap_or_default()
                .to_owned(),
            // Only `?` makes an interface type nullable.
            nullable: has_question(ctx, ty),
            generic_parameters: GenericsParameter(
                ctx.list(args)
                    .iter()
                    .map(|&t| self.with_dynamic(display(ctx, t)))
                    .collect(),
            ),
        }))
    }

    /// `_commonParametersBetweenAllConstructors`: the readable and the
    /// cloneable properties.
    fn common_properties(&self, all: &[Vec<TypedParameter>]) -> (Vec<Property>, Vec<Property>) {
        let as_property = |p: &TypedParameter| Property::from_parameter(&p.parameter);
        // Positional parameters come first in the source, as in `allParameters`.
        let first = &all[0];
        if self.defaults.version < Version::V2_3_0 {
            let mut properties = Vec::new();
            for parameter in first {
                // The type must have the same text in every constructor.
                let matching: Vec<&TypedParameter> = all
                    .iter()
                    .filter_map(|c| {
                        c.iter().find(|p| {
                            p.parameter.name == parameter.parameter.name
                                && p.parameter.ty == parameter.parameter.ty
                        })
                    })
                    .collect();
                if matching.len() == all.len() {
                    properties.push(Property {
                        is_final: matching.iter().any(|p| p.parameter.is_final),
                        ..as_property(parameter)
                    });
                }
            }
            return (properties.clone(), properties);
        }
        if all.len() == 1 {
            let properties: Vec<Property> = first.iter().map(as_property).collect();
            return (properties.clone(), properties);
        }
        let system = TypeSystem::new(*self.ctx);
        let version = self.defaults.version;
        let (mut readable, mut cloneable) = (Vec::new(), Vec::new());
        for parameter in first {
            let name = &parameter.parameter.name;
            let matching: Vec<&TypedParameter> = all
                .iter()
                .filter_map(|c| c.iter().find(|p| p.parameter.name == *name))
                .collect();
            if matching.len() != all.len() {
                continue;
            }
            // Whether the common type differs from a type on the way, and
            // whether it does so by more than `?`.
            let (mut downcast, mut non_null_downcast) = (false, false);
            let mut common = parameter.ty;
            for p in &matching {
                let previous = common;
                common = system.least_upper_bound(common, p.ty);
                if version == Version::V2_3_1 {
                    let non_null = system.promote_to_non_null(common);
                    let changed = !system.dart_eq(previous, common);
                    let differs = !system.dart_eq(p.ty, common);
                    downcast |= changed || differs;
                    non_null_downcast |= (changed && !system.dart_eq(previous, non_null))
                        || (differs && !system.dart_eq(p.ty, non_null));
                }
            }
            let non_null = system.promote_to_non_null(common);
            if version >= Version::V2_3_2 {
                let differs = |p: &&TypedParameter| !system.dart_eq(p.ty, common);
                downcast = matching.iter().any(differs);
                non_null_downcast = matching
                    .iter()
                    .any(|p| differs(p) && !system.dart_eq(p.ty, non_null));
            }
            let any_final = matching.iter().any(|p| p.parameter.is_final);
            let property = |ty: TypeId, is_final: bool| Property {
                ty: self.type_string(ty),
                is_final,
                flags: type_flags(self.ctx, ty, version),
                ..as_property(parameter)
            };
            if version == Version::V2_3_0 {
                // The text of the first constructor decides, with its flags.
                let ty = self.type_string(common);
                let first_type = parameter.parameter.ty.as_deref();
                let read = Property {
                    ty: ty.clone(),
                    is_final: any_final || first_type != Some(ty.as_str()),
                    ..as_property(parameter)
                };
                if first_type.is_some_and(|t| t == ty || format!("{t}?") == ty) {
                    cloneable.push(Property {
                        ty: as_property(parameter).ty,
                        ..read.clone()
                    });
                }
                readable.push(read);
                continue;
            }
            let is_final = any_final || downcast;
            readable.push(property(common, is_final));
            // `copyWith` cannot offer a type that one of the cases rejects.
            if non_null_downcast {
                continue;
            }
            cloneable.push(match version {
                // 2.3.1 keeps the text of the first constructor.
                Version::V2_3_1 => Property {
                    ty: match &parameter.parameter.ty {
                        Some(ty) => ty.clone(),
                        None => self.type_string(common),
                    },
                    ..property(common, is_final)
                },
                _ => property(if downcast { non_null } else { common }, is_final),
            });
        }
        (readable, cloneable)
    }
}

pub(crate) fn class_name(ast: &Ast, class: Id<ClassDeclaration>) -> Result<String> {
    let part = ast[class].name_part;
    let part = ast
        .cast::<dartr_ast::NameWithTypeParameters>(part)
        .ok_or_else(|| anyhow!("primary constructors are not supported"))?;
    Ok(ast.tokens.lexeme(ast[part].type_name).to_owned())
}

/// `_assertValidFieldUsage`.
pub(crate) fn check_field_usage(
    ast: &Ast,
    member: dartr_ast::NodeId,
    uses_extends: bool,
    allows_mutable: bool,
) -> Result<()> {
    if let Some(field) = ast.cast::<FieldDeclaration>(member) {
        let f = &ast[field];
        if f.static_keyword.is_some() {
            return Ok(());
        }
        let list = &ast[f.fields];
        let keyword = list.keyword.map(|k| ast.tokens.lexeme(k));
        let variables: &[Id<VariableDeclaration>] = ast.list(list.variables);
        // `late final` without a value can be set once.
        let has_setter =
            list.late_keyword.is_some() && variables.iter().any(|&v| ast[v].initializer.is_none());
        if !allows_mutable && (has_setter || !matches!(keyword, Some("final" | "const"))) {
            bail!("Classes decorated with @freezed cannot have mutable properties");
        }
        let is_final = matches!(keyword, Some("final" | "const"));
        if !uses_extends && is_final && variables.iter().any(|&v| ast[v].initializer.is_some()) {
            bail!("Final variables require a MyClass._() constructor");
        }
    } else if let Some(method) = ast.cast::<MethodDeclaration>(member) {
        let m = &ast[method];
        if m.modifier_keyword
            .is_some_and(|k| ast.tokens.lexeme(k) == "static")
        {
            return Ok(());
        }
        match m.property_keyword.map(|k| ast.tokens.lexeme(k)) {
            Some("set") if !allows_mutable => {
                bail!("Classes decorated with @freezed cannot have mutable properties")
            }
            Some("get")
                if !uses_extends
                    && (m.external_keyword.is_some() || !ast.is::<EmptyFunctionBody>(m.body)) =>
            {
                bail!("Getters require a MyClass._() constructor")
            }
            _ => {}
        }
    }
    Ok(())
}

/// `ConstructorElement.unionValue`.
pub(crate) fn union_value(name: &str, case: UnionCase) -> String {
    let name = if name.is_empty() { "default" } else { name };
    let fix_case = |separator: char| {
        let mut out = String::new();
        for (i, c) in name.char_indices() {
            if c.is_ascii_uppercase() && i > 0 {
                out.push(separator);
            }
            out.push(c.to_ascii_lowercase());
        }
        out
    };
    match case {
        UnionCase::None => name.to_owned(),
        UnionCase::Kebab => fix_case('-'),
        UnionCase::Snake => fix_case('_'),
        UnionCase::ScreamingSnake => fix_case('_').to_uppercase(),
        UnionCase::Pascal => {
            let (first, rest) = name.split_at(name.chars().next().map_or(0, char::len_utf8));
            format!("{}{rest}", first.to_uppercase())
        }
    }
}
