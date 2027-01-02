//! Reads the annotated classes of a library. Ported from freezed 3.0.0:
//! `lib/src/models.dart`, `lib/src/ast.dart` and `parseTypeSource` of
//! `lib/src/templates/concrete_template.dart`.

use std::sync::LazyLock;

use anyhow::{Context, Result, bail, ensure};
use dartr_ast::{
    Ast, BlockClassBody, ClassDeclaration, Comment, ConstructorDeclaration, Expression,
    ExpressionFunctionBody, FieldDeclaration, FieldFormalParameter, FormalParameter,
    FormalParameterList, Id, ListLiteral, MapLiteralEntry, NamedType, NodeId, ParameterKind,
    PrimaryConstructorDeclaration, RegularFormalParameter, SetOrMapLiteral, SuperFormalParameter,
    TypeAnnotation,
};
use dartr_ast_builder::ParsedUnit;
use dartr_element::{
    ClassElement, ConstructorElement, DirectiveUri, EId, FormalParameterElement, TypeAliasElement,
    TypeId,
};
use dartr_link::dump;
use dartr_syntax::TokenId;
use dartr_typesystem::inheritance_manager3::InheritanceManager3;
use dartr_typesystem::lookup::look_up_getter;
use dartr_typesystem::{TypeExt, TypeSystem, member};
use drr_core::constants::{Value, is_instance};
use regex::Regex;

use super::model::*;
use crate::Version;
use crate::config::Config;
use crate::parse::{Parser, check_field_usage, class_name, union_value};
use crate::semantic::*;

/// What the three kinds of formal parameters have in common.
struct Node<'a> {
    ast: &'a Ast,
    type_: Option<Id<TypeAnnotation>>,
    name: TokenId,
    kind: ParameterKind,
    is_final: bool,
    /// `documentation`.
    doc: String,
    is_field_formal: bool,
    is_super_formal: bool,
    /// Whether it has `final` or `var`.
    has_keyword: bool,
    default: Option<Id<Expression>>,
}

impl<'a> Node<'a> {
    fn new(ast: &'a Ast, node: Id<FormalParameter>, version: Version) -> Result<Node<'a>> {
        macro_rules! read {
            ($p:expr, $name:expr, $keyword:expr, $this:expr, $super:expr) => {{
                let p = $p;
                let name = $name;
                ensure!(
                    p.function_typed_suffix.is_none(),
                    "Parameters of format `T name()` are not supported. Use `T Function()` name."
                );
                let begin = (ast.list(p.metadata).first().map(|&a| ast[a].at_sign))
                    .or(p.required_keyword)
                    .or(p.covariant_keyword)
                    .or(p.const_final_or_var_keyword)
                    .or(p.type_.map(|t| ast.begin_token(t)))
                    .or($keyword)
                    .unwrap_or(name);
                Node {
                    ast,
                    type_: p.type_,
                    name,
                    kind: p.kind,
                    is_final: (p.const_final_or_var_keyword)
                        .is_some_and(|k| ast.tokens.lexeme(k) == "final"),
                    doc: if version < Version::V4_0_0 {
                        comments_before(ast, begin)
                    } else if p.default_clause.is_some() {
                        // `documentation` of the default clause: none.
                        String::new()
                    } else {
                        doc_comment(ast, p.documentation_comment)
                    },
                    is_field_formal: $this,
                    is_super_formal: $super,
                    has_keyword: (p.const_final_or_var_keyword)
                        .is_some_and(|k| matches!(ast.tokens.lexeme(k), "final" | "var")),
                    default: p.default_clause.map(|d| ast[d].value),
                }
            }};
        }
        if let Some(node) = ast.cast::<RegularFormalParameter>(node) {
            let p = &ast[node];
            let name = p.name.context("a parameter has no name")?;
            Ok(read!(p, name, None, false, false))
        } else if let Some(node) = ast.cast::<FieldFormalParameter>(node) {
            let p = &ast[node];
            Ok(read!(p, p.name, Some(p.this_keyword), true, false))
        } else {
            let node = ast.cast::<SuperFormalParameter>(node);
            let p = &ast[node.context("unknown kind of parameter")?];
            Ok(read!(p, p.name, Some(p.super_keyword), false, true))
        }
    }

    fn name(&self) -> &'a str {
        self.ast.tokens.lexeme(self.name)
    }

    /// `hasExplicitFieldDeclaration`, new in 4.0.1: whether there is a field for it.
    fn declares_field(&self, version: Version) -> bool {
        self.has_keyword
            || self.is_field_formal
            || (self.is_super_formal && version >= Version::V4_0_2)
    }

    fn type_source(&self) -> Option<String> {
        self.type_.map(|t| source_of(self.ast, t))
    }
}

/// `documentation`: doc comments or not.
fn comments_before(ast: &Ast, token: TokenId) -> String {
    let mut doc = String::new();
    for comment in ast.tokens.comments(token) {
        doc.push_str(ast.tokens.lexeme(comment));
        doc.push('\n');
    }
    doc
}

/// `AstNode.documentation` since 4.0.0: only the doc comment.
fn doc_comment(ast: &Ast, comment: Option<Id<Comment>>) -> String {
    let Some(comment) = comment else {
        return String::new();
    };
    let tokens = ast[comment].tokens;
    let mut doc = String::new();
    for &token in ast.token_list(tokens) {
        doc.push_str(ast.tokens.lexeme(token));
        doc.push('\n');
    }
    doc
}

/// A number that Dart writes in the same way.
static NUMBER: LazyLock<Regex> = LazyLock::new(|| {
    Regex::new(r"^(0|-?[1-9][0-9]{0,14}|-?(0|[1-9][0-9]{0,9})\.([0-9]{0,4}[1-9]|0))$")
        .expect("valid regex")
});

/// Whether [source] is a number, a text or the like that Dart writes in the same way.
fn is_simple(source: &str) -> bool {
    static TEXT: LazyLock<Regex> =
        LazyLock::new(|| Regex::new(r#"^('[^'"\\$\n]*'|"[^'"\\$\n]*")$"#).expect("valid regex"));
    matches!(source, "null" | "true" | "false") || NUMBER.is_match(source) || TEXT.is_match(source)
}

/// Whether a default value only consists of simple literals.
fn is_literal(ast: &Ast, node: NodeId) -> bool {
    if let Some(list) = ast.cast::<ListLiteral>(node) {
        let mut elements = ast.list(ast[list].elements).iter();
        elements.all(|e| is_literal(ast, e.raw()))
    } else if let Some(literal) = ast.cast::<SetOrMapLiteral>(node) {
        let mut elements = ast.list(ast[literal].elements).iter();
        elements.all(|e| is_literal(ast, e.raw()))
    } else if let Some(entry) = ast.cast::<MapLiteralEntry>(node) {
        let entry = &ast[entry];
        is_literal(ast, entry.key.raw()) && is_literal(ast, entry.value.raw())
    } else {
        is_simple(&source_of(ast, node))
    }
}

/// `value.toCode()` of a value from simple literals.
fn value_code(value: &Value) -> Option<String> {
    let all = |values: Vec<&Value>| -> Option<String> {
        let codes: Option<Vec<String>> = values.into_iter().map(value_code).collect();
        Some(codes?.join(", "))
    };
    Some(if value.is_null() {
        "null".to_owned()
    } else if let Some(text) = value.to_string_value() {
        format!("'{text}'")
    } else if let Some(number) = value.to_int_value() {
        number.to_string()
    } else if let Some(number) = value.to_double_value() {
        let text = number.to_string();
        let end = if text.contains('.') { "" } else { ".0" };
        format!("{text}{end}")
    } else if let Some(value) = value.to_bool_value() {
        value.to_string()
    } else if let Some(list) = value.to_list_value() {
        format!("[{}]", all(list.iter().collect())?)
    } else if let Some(set) = value.to_set_value() {
        format!("{{{}}}", all(set.iter().collect())?)
    } else {
        let entries = value.to_map_value()?.iter().map(|(key, value)| {
            let (key, value) = (value_code(key)?, value_code(value)?);
            Some(format!("{key}: {value}"))
        });
        let entries: Option<Vec<String>> = entries.collect();
        format!("{{{}}}", entries?.join(", "))
    })
}

/// One constructor of the class.
struct Constructor<'a> {
    /// `None` for a primary constructor.
    node: Option<Id<ConstructorDeclaration>>,
    /// The name in the code.
    name: Option<&'a str>,
    is_factory: bool,
    is_const: bool,
    /// The name of the class behind `=`.
    redirected: Option<String>,
    parameters: Vec<Node<'a>>,
    element: EId<ConstructorElement>,
}

impl Constructor<'_> {
    /// `isManualCtor`.
    fn is_manual(&self) -> bool {
        self.name == Some("_") && !self.is_factory
    }

    fn is_primary(&self) -> bool {
        self.node.is_none()
    }

    /// Whether the original looks at [parameter]. Since 4.0.1, one of a primary
    /// constructor must have a field.
    fn is_property(&self, parameter: &Node<'_>, version: Version) -> bool {
        !self.is_primary() || version < Version::V4_0_1 || parameter.declares_field(version)
    }
}

/// What one source of a property says about it.
#[derive(Clone)]
struct Source {
    ty: TypeId,
    /// The type as declared.
    raw_ty: TypeId,
    text: Option<String>,
    doc: Option<String>,
    is_final: bool,
    is_synthetic: bool,
    decorators: Vec<String>,
}

impl Parser<'_, '_, '_> {
    /// `Class.parseAll`.
    pub fn parse_v3(&self, global: GlobalData) -> Result<Vec<Class>> {
        let mut classes = self.each_class(|unit, class, element, name, annotation| {
            self.parse_class_v3(unit, class, element, name, annotation, global)
        })?;
        for i in 0..classes.len() {
            let name = classes[i].name.clone();
            let redirects: Vec<String> = (classes[i].constructors.iter())
                .filter(|c| !c.is_synthetic)
                .map(|c| c.redirected_name.clone())
                .collect();
            for redirect in redirects {
                if let Some(target) = classes.iter_mut().find(|c| c.name == redirect) {
                    add_parent(target, &name);
                }
            }
            if self.defaults.version >= Version::V3_0_2 {
                for super_type in classes[i].super_types.clone() {
                    if classes.iter().any(|c| c.name == super_type) {
                        add_parent(&mut classes[i], &super_type);
                    }
                }
            }
        }
        Ok(classes)
    }

    fn constructors<'a>(
        &self,
        ast: &'a Ast,
        primary: Option<Id<PrimaryConstructorDeclaration>>,
        nodes: &[Id<ConstructorDeclaration>],
        class: EId<ClassElement>,
    ) -> Result<Vec<Constructor<'a>>> {
        let elements = &self.ctx.get(class).constructors;
        let parse = |name: Option<TokenId>, parameters: Id<FormalParameterList>| {
            let name = name.map(|n| ast.tokens.lexeme(n));
            let element_name = name.filter(|n| *n != "new").unwrap_or_default();
            let element = elements.iter().copied().find(|&e| {
                let found = self.ctx.element_name(e.raw()).unwrap_or_default();
                found == element_name || (element_name.is_empty() && found == "new")
            });
            let element =
                element.with_context(|| format!("constructor {element_name} has no element"))?;
            let nodes = ast.list(ast[parameters].parameters);
            let version = self.defaults.version;
            let parameters: Result<Vec<_>> =
                (nodes.iter().map(|&p| Node::new(ast, p, version))).collect();
            let parameters = parameters?;
            ensure!(
                parameters.len() == self.ctx.get(element).formal_params.len(),
                "constructor {element_name}: parameters do not match their elements"
            );
            Ok(Constructor {
                node: None,
                name,
                is_factory: false,
                is_const: false,
                redirected: None,
                parameters,
                element,
            })
        };
        let primary = primary.map(|node| {
            let c = &ast[node];
            let name = c.constructor_name.map(|n| ast[n].name);
            Ok(Constructor {
                is_const: c.const_keyword.is_some(),
                ..parse(name, c.formal_parameters)?
            })
        });
        let others = nodes.iter().map(|&node| {
            let c = &ast[node];
            let redirected = c.redirected_constructor.map(|r| {
                let ty = &ast[ast[r].type_];
                ast.tokens.lexeme(ty.name).to_owned()
            });
            Ok(Constructor {
                node: Some(node),
                is_factory: c.factory_keyword.is_some(),
                is_const: c.const_keyword.is_some(),
                redirected,
                ..parse(c.name, c.parameters)?
            })
        });
        primary.into_iter().chain(others).collect()
    }

    fn parse_class_v3(
        &self,
        unit: &ParsedUnit,
        class: Id<ClassDeclaration>,
        element: EId<ClassElement>,
        name: &str,
        annotation: &Value,
        global: GlobalData,
    ) -> Result<Class> {
        let ctx = self.ctx;
        let ast = &unit.ast;
        let config = self.defaults.with_annotation(annotation)?;
        let version = config.version;
        let members = match ast.cast::<BlockClassBody>(ast[class].body) {
            Some(body) => ast.list(ast[body].members),
            None => &[],
        };
        let nodes: Vec<Id<ConstructorDeclaration>> =
            members.iter().filter_map(|&m| ast.cast(m)).collect();
        let primary = ast.cast::<PrimaryConstructorDeclaration>(ast[class].name_part);
        let all = self.constructors(ast, primary, &nodes, element)?;
        let primary = all.first().filter(|c| c.is_primary());
        let manual = all.iter().find(|c| c.is_manual());
        let allows_mutable = version >= Version::V4_0_1 && !config.make_collections_unmodifiable;
        let check_fields = || {
            let mut parameters = primary.iter().flat_map(|c| &c.parameters);
            let has_mutable = parameters.any(|p| p.has_keyword && !p.is_final);
            ensure!(
                allows_mutable || !has_mutable,
                "Classes decorated with @freezed cannot have mutable properties"
            );
            (members.iter()).try_for_each(|&m| {
                check_field_usage(ast, m.raw(), manual.is_some(), allows_mutable)
            })
        };
        if version < Version::V3_0_2 {
            check_fields()?;
        }
        let own = manual.map(|m| m.parameters.as_slice()).unwrap_or_default();
        // The fields with a type, for `this.x`.
        let mut fields: Vec<(&str, String)> = Vec::new();
        for field in members
            .iter()
            .filter_map(|&m| ast.cast::<FieldDeclaration>(m))
        {
            let list = &ast[ast[field].fields];
            if let Some(ty) = list.type_ {
                let names = ast.list(list.variables).iter();
                fields.extend(names.map(|&v| (ast.tokens.lexeme(ast[v].name), source_of(ast, ty))));
            }
        }
        // The parameters for which freezed writes no field.
        let mut not_synthetic: Vec<&str> = Vec::new();
        for p in own {
            if version < Version::V4_0_1 || p.declares_field(version) {
                not_synthetic.push(p.name());
            }
        }
        if version >= Version::V4_0_1 {
            for field in members
                .iter()
                .filter_map(|&m| ast.cast::<FieldDeclaration>(m))
            {
                if ast[field].static_keyword.is_none() {
                    let variables = ast.list(ast[ast[field].fields].variables);
                    let names = variables.iter();
                    not_synthetic.extend(names.map(|&v| ast.tokens.lexeme(ast[v].name)));
                }
            }
        }
        let mut details = Vec::new();
        let mut parsed: Vec<&Constructor<'_>> = Vec::new();
        for c in &all {
            // Before 4.0.2, freezed writes a class also for a primary constructor.
            let own = (c.is_primary() && !c.is_manual() && version < Version::V4_0_2)
                .then(|| format!("_{name}"));
            let redirected = c.redirected.as_ref().filter(|_| c.is_factory);
            match redirected
                .or(own.as_ref())
                .filter(|_| c.name != Some("fromJson"))
            {
                None => check_normal_constructor(&all, c)?,
                Some(redirected) => {
                    details.push(
                        self.parse_constructor_v3(
                            ast,
                            c,
                            redirected,
                            (&not_synthetic, &fields),
                            (name, element),
                            &config,
                        )
                        .with_context(|| {
                            format!("constructor {name}.{}", c.name.unwrap_or_default())
                        })?,
                    );
                    parsed.push(c);
                }
            }
        }
        if let Some(fallback) = &config.fallback_union
            && !details.iter().any(|c| c.is_fallback)
        {
            bail!("Fallback union was specified but no {fallback} constructor exists.");
        }

        let clause = |list: &[Id<NamedType>]| -> Vec<String> {
            let names = list.iter();
            let names = names.map(|&t| ast.tokens.lexeme(ast[t].name).to_owned());
            names.collect()
        };
        let node = &ast[class];
        let extends = node.extends_clause.map(|c| ast[c].superclass);
        let implements = node.implements_clause.map(|c| ast.list(ast[c].interfaces));
        let mixins = node.with_clause.map(|c| ast.list(ast[c].mixin_types));
        let mixins = clause(mixins.unwrap_or_default());
        if version >= Version::V3_0_2 {
            if !details.is_empty() {
                check_fields()?;
            }
            let own_mixin = format!("_${}", public(name));
            ensure!(
                mixins.contains(&own_mixin),
                "Classes using @freezed must use `with {own_mixin}`."
            );
            ensure!(
                details.is_empty() || manual.is_some() || (extends.is_none() && mixins.len() <= 1),
                "Classes using extends/with must define a MyClass._() constructor."
            );
        }
        let mut super_types = clause(extends.as_slice());
        super_types.extend(clause(implements.unwrap_or_default()));
        super_types.extend(mixins);

        let readable =
            self.readable_properties(ast, element, members, primary, &parsed, &details)?;
        // Since 4.0.0, also a class with one case calls a constructor, and
        // since 4.0.1 not with `copyWith: false`.
        let calls_target = if version >= Version::V4_0_0 {
            details.len() <= 1 && (version < Version::V4_0_1 || config.copy_with != Some(false))
        } else {
            details.is_empty()
        };
        let declared = copy_with_target(&all);
        let target = declared.filter(|_| calls_target);
        let mut cloneable = Vec::new();
        if !details.is_empty() {
            cloneable = self.common_properties_v3(&details)?;
        } else if let Some(declared) = declared {
            cloneable = self
                .parse_parameters(ast, declared, &config, |_| false, &fields)?
                .1;
            let nodes = &declared.parameters;
            cloneable.retain(|c| {
                let mut nodes = nodes.iter().filter(|n| n.name() == c.name);
                nodes.any(|n| declared.is_property(n, version))
            });
        }
        if version >= Version::V3_0_5 {
            cloneable.retain(|c| readable.iter().any(|r| r.name == c.name));
        }
        let is_cloneable = |name: &str| cloneable.iter().any(|c| c.name == name);
        let mut target_deep_cloneable = Vec::new();
        let copy_with_target = match target {
            None => None,
            Some(target) => {
                let required = target.parameters.iter().filter(|p| !p.kind.is_optional());
                // No check of a primary constructor without fields, and in 4.0.1 of
                // its parameters without one.
                let has_check = version >= Version::V3_0_5
                    && !(version >= Version::V4_0_2 && target.is_primary() && cloneable.is_empty());
                let required = required.filter(|p| {
                    has_check && (version >= Version::V4_0_2 || target.is_property(p, version))
                });
                for p in required {
                    ensure!(
                        is_cloneable(p.name()),
                        "The class {name} requested a copyWith implementation, yet the parameter `{0}` is not cloneable. Make `{0}` optional, or make sure `this.{0}` is accessible",
                        p.name()
                    );
                }
                let mut parameters = self
                    .parse_parameters(ast, target, &config, |_| false, &fields)?
                    .0;
                // Since 4.0.2, an unstored optional positional parameter
                // keeps its place, with its default value.
                if version >= Version::V4_0_2 {
                    let elements = &ctx.get(target.element).formal_params;
                    let nodes = target.parameters.iter().zip(elements);
                    let nodes = nodes.filter(|p| p.0.kind.is_optional_positional());
                    for ((node, &e), p) in nodes.zip(&mut parameters.optional_positional) {
                        if let (false, Some(value)) = (is_cloneable(&p.name), node.default) {
                            p.default_value_source = Some(self.default_code(ast, value, e)?);
                        }
                    }
                }
                let keeps_slot = version >= Version::V4_0_2;
                for (list, keep) in [
                    (&mut parameters.required_positional, false),
                    (&mut parameters.optional_positional, keeps_slot),
                    (&mut parameters.named, false),
                ] {
                    list.retain(|p| keep || is_cloneable(&p.name));
                }
                if version >= Version::V4_0_2 && details.is_empty() {
                    let elements = &ctx.get(target.element).formal_params;
                    let parameters = elements.iter().zip(&target.parameters);
                    for (&e, node) in parameters.filter(|p| target.is_property(p.1, version)) {
                        let ty = dump::formal_parameter_type(ctx, e);
                        target_deep_cloneable.extend(self.deep_cloneable(node.name(), ty)?);
                    }
                }
                Some(CopyWithTarget {
                    parameters,
                    name: target.name.map(str::to_owned),
                })
            }
        };

        // `needsJsonSerializable`: the first `fromJson` factory decides.
        let needs_json = global.has_json
            && (all.iter())
                .find(|c| c.is_factory && c.name == Some("fromJson"))
                .and_then(|c| c.node)
                .is_some_and(|c| ast.is::<ExpressionFunctionBody>(ast[c].body));
        let has_patterns = all.iter().any(|c| {
            !c.is_primary() && !c.is_manual() && !c.name.unwrap_or_default().starts_with('_')
        });
        let has_equal = if version >= Version::V3_0_5 {
            self.has_own_method(element.upcast(), "==")
        } else {
            self.has_method(element.upcast(), "==")
        };
        let supers: Vec<_> = (all_supertypes(ctx, element.upcast()).into_iter())
            .filter(|&c| !is_dart_core(ctx, c, "Object"))
            .collect();
        let has_hash_code = |&c: &_| {
            let mut getters = ctx.interface(c).getters.iter();
            getters.any(|g| ctx.element_name(g.raw()) == Some("hashCode"))
        };
        let names = |filter: fn(ParameterKind) -> bool| -> Vec<String> {
            let call = manual.or(primary);
            let found = call.iter().flat_map(|c| &c.parameters);
            let found = found.filter(|p| filter(p.kind));
            found.map(|p| p.name().to_owned()).collect()
        };
        Ok(Class {
            version,
            name: name.to_owned(),
            is_sealed: node.sealed_keyword.is_some(),
            union_key: config.union_key,
            copy_with: config.copy_with,
            equal: config.equal.unwrap_or(!has_equal),
            as_string: config
                .to_string_override
                .unwrap_or_else(|| !self.has_method(element.upcast(), "toString")),
            from_json: config.from_json.unwrap_or(needs_json),
            to_json: config.to_json.unwrap_or(needs_json),
            as_unmodifiable_collections: config.make_collections_unmodifiable,
            generic_argument_factories: config.generic_argument_factories,
            map: MapConfig {
                map: config.map.base.unwrap_or(has_patterns),
                map_or_null: config.map.or_null.unwrap_or(has_patterns),
                maybe_map: config.map.maybe.unwrap_or(has_patterns),
            },
            when: WhenConfig {
                when: config.when.base.unwrap_or(has_patterns),
                when_or_null: config.when.or_null.unwrap_or(has_patterns),
                maybe_when: config.when.maybe.unwrap_or(has_patterns),
            },
            constructors: details,
            generics_definition: self.generics_definition(element),
            generics_parameter: self.generics_parameter(element),
            super_call: manual.or(primary).map(|c| SuperCall {
                name: c.name.unwrap_or_default().to_owned(),
                positional: names(|k| k.is_positional()),
                named: names(|k| k.is_named()),
            }),
            copy_with_target,
            target_deep_cloneable,
            readable_properties: readable,
            cloneable_properties: cloneable,
            parents: Vec::new(),
            super_types,
            has_super_equal: version >= Version::V3_0_5
                && supers.iter().any(|&c| self.has_own_method(c, "==")),
            has_super_hash_code: version >= Version::V3_0_5 && supers.iter().any(has_hash_code),
        })
    }

    fn parse_constructor_v3(
        &self,
        ast: &Ast,
        c: &Constructor<'_>,
        redirected: &str,
        (not_synthetic, fields): (&[&str], &[(&str, String)]),
        (class_name, class): (&str, EId<ClassElement>),
        config: &Config,
    ) -> Result<ConstructorDetails> {
        let ctx = self.ctx;
        // The fields for the parameters of `._()` are in the class itself.
        let is_synthetic = |name: &str| !not_synthetic.contains(&name);
        let (mut parameters, mut properties) =
            self.parse_parameters(ast, c, config, is_synthetic, fields)?;
        for (p, property) in c.parameters.iter().zip(&properties) {
            if !c.is_primary()
                && p.kind.is_optional()
                && property.default_value_source.is_none()
                && !has_question(ctx, property.ty)
                && !is_dynamic(ctx, property.ty)
            {
                bail!(
                    "The parameter `{}` of `{class_name}` is non-nullable but is neither required nor marked with @Default",
                    property.name
                );
            }
        }
        let mut deep = Vec::new();
        let elements = &ctx.get(c.element).formal_params;
        for (&e, node) in elements.iter().zip(&c.parameters) {
            if c.is_property(node, config.version) {
                let ty = dump::formal_parameter_type(ctx, e);
                deep.extend(self.deep_cloneable(node.name(), ty)?);
            }
        }
        let nodes = c.parameters.iter().zip(elements);
        for (node, &e) in nodes.filter(|_| c.is_primary()) {
            if !c.is_property(node, config.version) {
                properties.retain(|p| p.name != node.name());
            }
            if let Some(value) = node.default {
                let code = self.default_code(ast, value, e)?;
                let lists = [&mut parameters.optional_positional, &mut parameters.named];
                let mut all = lists.into_iter().flatten();
                if let Some(parameter) = all.find(|p| p.name == node.name()) {
                    parameter.default_value_source = Some(code);
                }
            }
        }

        let annotations = drr_core::element::annotations(ctx, c.element.raw());
        let values = self.constants.annotations(c.element.raw())?;
        let freezed = |name: &'static str| {
            (values.iter()).filter(move |v| is_instance(ctx, v, FREEZED_ANNOTATION, name))
        };
        let string =
            |value: &Value, name: &str| value.get_field(name)?.to_string_value().map(str::to_owned);
        let mut asserts = Vec::new();
        for value in freezed("Assert") {
            asserts.push(Assert {
                eval: string(value, "eval").context("@Assert has no condition")?,
                message: string(value, "message"),
            });
        }
        // The element of `A.new` has no name.
        let element_name = c.name.filter(|n| *n != "new").unwrap_or_default();
        let union_value = match freezed("FreezedUnionValue").next() {
            Some(value) => string(value, "value").context("@FreezedUnionValue has no value")?,
            None => union_value(element_name, config.union_value_case.unwrap_or_default()),
        };
        let json_name = if element_name.is_empty() {
            "default"
        } else {
            element_name
        };
        let mut escaped_name = class_name.replace('$', "\\$");
        let generics = self.generics_parameter(class).0;
        if !generics.is_empty() {
            let generics = generics.iter().map(|g| format!("${g}"));
            escaped_name.push_str(&format!("<{}>", join(generics, ", ")));
        }
        if let Some(name) = c.name {
            escaped_name.push_str(&format!(".{}", name.replace('$', "\\$")));
        }
        Ok(ConstructorDetails {
            name: c.name.unwrap_or_default().to_owned(),
            union_value,
            is_const: c.is_const,
            redirected_name: redirected.to_owned(),
            parameters,
            properties,
            is_default: element_name.is_empty(),
            is_fallback: config.fallback_union.as_deref() == Some(json_name),
            has_json_serializable: annotations
                .iter()
                .any(|a| is_json_annotation(ctx, a, "json_serializable.dart", "JsonSerializable")),
            escaped_name,
            with_decorators: self.type_decorators(&values, "With")?,
            implements_decorators: self.type_decorators(&values, "Implements")?,
            // Of a primary constructor, the annotations are those of the class.
            decorators: if c.is_primary() {
                Vec::new()
            } else {
                self.other_decorators(&annotations)
            },
            deep_cloneable_properties: deep,
            asserts,
            is_synthetic: self.is_synthetic(redirected, config.version),
        })
    }

    /// `isSynthetic` of a constructor: whether the class behind `=` is missing.
    fn is_synthetic(&self, redirected: &str, version: Version) -> bool {
        let declares = |unit: &std::sync::Arc<ParsedUnit>| {
            let ast = &unit.ast;
            let mut members = ast.list(ast[unit.unit].declarations).iter();
            members.any(|&m| {
                ast.cast::<ClassDeclaration>(m)
                    .is_some_and(|c| class_name(ast, c) == redirected)
            })
        };
        let units = &self.library.units;
        if version >= Version::V3_0_5 {
            !units.iter().any(declares)
        } else {
            // With parts, the class must be in all of them. The parts that
            // builders write do not count: here they only have a directive.
            let is_generated = |unit: &std::sync::Arc<ParsedUnit>| {
                let text = unit.ast.tokens.source.trim_end();
                text.starts_with("part of '") && text.lines().count() == 1
            };
            !(units.iter().filter(|u| !is_generated(u))).all(declares)
        }
    }

    /// `ParametersTemplate.fromParameterList` and
    /// `Property.fromFormalParameter`.
    fn parse_parameters(
        &self,
        ast: &Ast,
        c: &Constructor<'_>,
        config: &Config,
        is_synthetic: impl Fn(&str) -> bool,
        fields: &[(&str, String)],
    ) -> Result<(Parameters, Vec<Property>)> {
        let ctx = self.ctx;
        let mut list = Parameters::default();
        let mut properties = Vec::new();
        for (node, &element) in c.parameters.iter().zip(&ctx.get(c.element).formal_params) {
            let name = node.name();
            let ty = dump::formal_parameter_type(ctx, element);
            let annotations = self.parameter_annotations(element, ty)?;
            ensure!(
                annotations.default.is_none()
                    || !(annotations.has_required || node.kind.is_required_positional()),
                "@Default cannot be used on non-optional parameters (`{name}`)"
            );
            let before = &ast.tokens.source[..ast.tokens.byte_range(node.name).start];
            let text = if config.version >= Version::V4_0_0 {
                // `this.x` has the type of the field.
                let written = node.type_source().or_else(|| {
                    let field = fields.iter().find(|f| f.0 == name);
                    field.filter(|_| node.is_field_formal).map(|f| f.1.clone())
                });
                let code = self.code_of(ty, written.as_deref())?;
                Some(code.unwrap_or_else(|| node.type_source().unwrap_or_else(|| display(ctx, ty))))
            } else if config.version >= Version::V3_0_5 {
                let text = node.type_source();
                Some(text.unwrap_or_else(|| self.with_dynamic(display(ctx, ty))))
            } else {
                self.parse_type_source(ty, before)
            };
            let parameter = Parameter {
                ty: self.canonical(ty),
                text,
                name: name.to_owned(),
                default_value_source: annotations.default,
                is_required: node.kind.is_required_named(),
                is_final: config.add_implicit_final || node.is_final,
                flags: type_flags(ctx, ty, config.version),
                decorators: annotations.decorators,
                show_default_value: true,
                doc: node.doc.clone(),
                form: Form::Normal,
                raw_ty: ty,
                writes_final: config.version < Version::V4_0_0,
            };
            properties.push(Property {
                has_json_key: annotations.has_json_key,
                ..Property::from_parameter(&parameter, is_synthetic(name))
            });
            let target = if node.kind.is_required_positional() {
                &mut list.required_positional
            } else if node.kind.is_optional_positional() {
                &mut list.optional_positional
            } else {
                &mut list.named
            };
            target.push(parameter);
        }
        Ok((list, properties))
    }

    /// `_computeReadableProperties`.
    fn readable_properties(
        &self,
        ast: &Ast,
        class: EId<ClassElement>,
        members: &[Id<dartr_ast::ClassMember>],
        primary: Option<&Constructor<'_>>,
        constructors: &[&Constructor<'_>],
        details: &[ConstructorDetails],
    ) -> Result<Vec<Property>> {
        let ctx = self.ctx;
        let version = self.defaults.version;
        let mut all: Vec<(String, Vec<Option<Source>>)> = Vec::new();
        let mut set = |name: &str, index: usize, source: Source| {
            let position = all.iter().position(|e| e.0 == name).unwrap_or_else(|| {
                all.push((name.to_owned(), vec![None; details.len() + 1]));
                all.len() - 1
            });
            all[position].1[index] = Some(source);
        };
        let fields = members
            .iter()
            .filter_map(|&m| ast.cast::<FieldDeclaration>(m));
        for field in fields.filter(|&f| ast[f].static_keyword.is_none()) {
            let list = &ast[ast[field].fields];
            // The first token of a declaration can be its doc comment, which
            // has no comments before it.
            let begin = ast.begin_token(field);
            let has_doc_first =
                ast[field].documentation_comment.is_some() && !has_metadata_before_doc(ast, field);
            let doc = (!has_doc_first)
                .then(|| comments_before(ast, begin))
                .filter(|d| !d.is_empty());
            for &variable in ast.list(list.variables) {
                let name = ast.tokens.lexeme(ast[variable].name);
                let mut elements = ctx.interface(class.upcast()).fields.iter();
                let element = elements.find(|f| ctx.element_name(f.raw()) == Some(name));
                let element = element.with_context(|| format!("field {name} has no element"))?;
                let ty = match list.type_ {
                    Some(_) => dump::variable_type(ctx, element.upcast()),
                    None => TypeId::DYNAMIC,
                };
                let keyword = list.keyword.map(|k| ast.tokens.lexeme(k));
                let doc = if version >= Version::V4_0_0 {
                    let comment = ast[field].documentation_comment;
                    Some(doc_comment(ast, comment)).filter(|d| !d.is_empty())
                } else {
                    doc.clone()
                };
                let source = Source {
                    ty,
                    raw_ty: ty,
                    text: list.type_.map(|t| source_of(ast, t)),
                    doc,
                    is_final: keyword == Some("final"),
                    is_synthetic: false,
                    // The original looks for them at an element that a
                    // declaration of fields does not have.
                    decorators: Vec::new(),
                };
                set(name, 0, source);
            }
        }
        let primary = primary.filter(|_| version >= Version::V4_0_2);
        for (primary, (node, &element)) in primary.iter().flat_map(|c| {
            let elements = &ctx.get(c.element).formal_params;
            c.parameters.iter().zip(elements).map(move |p| (c, p))
        }) {
            let name = node.name();
            // The field of `this.x` is there already.
            if !primary.is_property(node, version) || node.is_field_formal {
                continue;
            }
            let parameter = dump::formal_parameter_type(ctx, element);
            let ty = if node.is_super_formal {
                match self.getter_type(class, name)? {
                    Some(ty) => ty,
                    // It only goes to the constructor of the superclass.
                    None => continue,
                }
            } else {
                parameter
            };
            let source = Source {
                ty,
                raw_ty: ty,
                text: node.type_source(),
                doc: Some(node.doc.clone()).filter(|d| !d.is_empty()),
                is_final: node.is_final || !node.has_keyword,
                is_synthetic: false,
                decorators: self.parameter_annotations(element, parameter)?.decorators,
            };
            set(name, 0, source);
        }
        for (index, (c, details)) in constructors.iter().zip(details).enumerate() {
            let elements = &ctx.get(c.element).formal_params;
            for (node, &element) in c.parameters.iter().zip(elements) {
                let mut properties = details.properties.iter();
                let Some(property) = properties.find(|p| p.name == node.name()) else {
                    continue;
                };
                let source = Source {
                    raw_ty: match node.type_ {
                        Some(_) => dump::formal_parameter_type(ctx, element),
                        None => TypeId::DYNAMIC,
                    },
                    ty: match node.type_ {
                        Some(_) => property.ty,
                        None => TypeId::DYNAMIC,
                    },
                    text: node.type_source(),
                    doc: Some(node.doc.clone()).filter(|d| !d.is_empty()),
                    is_final: property.is_final,
                    // Since 4.0.1, not with `final` or `var`.
                    is_synthetic: version < Version::V4_0_1
                        || !(node.has_keyword || c.is_primary()),
                    decorators: property.decorators.clone(),
                };
                set(&property.name, index + 1, source);
            }
        }

        let system = TypeSystem::new(*ctx);
        let text_of = |s: &Source| -> Result<String> {
            if version >= Version::V4_0_0
                && let Some(code) = self.code_of(s.raw_ty, s.text.as_deref())?
            {
                return Ok(code);
            }
            Ok((s.text.clone()).unwrap_or_else(|| display(ctx, s.ty)))
        };
        let mut out = Vec::new();
        for (name, sources) in all {
            let source = match sources.as_slice() {
                [Some(field), ..] | [None, Some(field)] => Source {
                    text: Some(text_of(field)?),
                    ..field.clone()
                },
                [_, rest @ ..] => {
                    let rest: Option<Vec<&Source>> = rest.iter().map(Option::as_ref).collect();
                    // Not in all constructors: the interface cannot have it.
                    let Some(rest) = rest else { continue };
                    let mut decorators: Vec<String> = Vec::new();
                    for decorator in rest.iter().flat_map(|s| &s.decorators) {
                        if !decorators.contains(decorator) {
                            decorators.push(decorator.clone());
                        }
                    }
                    let first = rest[0];
                    let (ty, text, is_final) = if rest.iter().all(|s| s.text == first.text) {
                        let is_final = rest.iter().any(|s| s.is_final);
                        (first.ty, text_of(first)?, is_final)
                    } else {
                        let types = rest.iter().map(|s| {
                            if version >= Version::V4_0_0 {
                                s.raw_ty
                            } else {
                                s.ty
                            }
                        });
                        let ty = types.reduce(|a, b| system.least_upper_bound(a, b));
                        let ty = ty.unwrap_or(first.ty);
                        (ty, self.type_string_v3(ty)?, true)
                    };
                    Source {
                        ty,
                        raw_ty: ty,
                        text: Some(text),
                        doc: rest.iter().find_map(|s| s.doc.clone()),
                        is_final,
                        is_synthetic: true,
                        decorators,
                    }
                }
                [] => continue,
            };
            out.push(Property {
                ty: self.canonical(source.ty),
                text: self.with_dynamic(source.text.unwrap_or_default()),
                name,
                is_synthetic: source.is_synthetic,
                is_final: source.is_final,
                flags: type_flags(ctx, source.ty, version),
                decorators: source.decorators,
                default_value_source: None,
                has_json_key: false,
                doc: source.doc.unwrap_or_default(),
            });
        }
        Ok(out)
    }

    /// The cloneable properties of `_commonParametersBetweenAllConstructors`.
    fn common_properties_v3(&self, all: &[ConstructorDetails]) -> Result<Vec<Property>> {
        let properties = &all[0].properties;
        let first = all[0].parameters.all();
        let first = first.filter(|p| properties.iter().any(|q| q.name == p.name));
        if all.len() == 1 {
            return Ok(first.map(|p| Property::from_parameter(p, true)).collect());
        }
        let system = TypeSystem::new(*self.ctx);
        let mut out = Vec::new();
        for parameter in first {
            let find = |c: &ConstructorDetails| {
                let mut parameters = c.parameters.all();
                let found = parameters.find(|p| p.name == parameter.name)?;
                Some((found.raw_ty, found.is_final))
            };
            let matching: Option<Vec<(TypeId, bool)>> = all.iter().map(find).collect();
            let Some(matching) = matching else { continue };
            let types = matching.iter().map(|m| m.0);
            let common = types.fold(parameter.raw_ty, |a, b| system.least_upper_bound(a, b));
            let non_null = system.promote_to_non_null(common);
            let differs = |ty: TypeId| !system.dart_eq(ty, common);
            // `copyWith` cannot offer a type that one of the cases rejects.
            if (matching.iter()).any(|m| differs(m.0) && !system.dart_eq(m.0, non_null)) {
                continue;
            }
            let has_downcast = matching.iter().any(|m| differs(m.0));
            let ty = if has_downcast { non_null } else { common };
            out.push(Property {
                ty: self.canonical(ty),
                text: self.type_string_v3(ty)?,
                is_final: has_downcast || matching.iter().any(|m| m.1),
                flags: type_flags(self.ctx, ty, self.defaults.version),
                ..Property::from_parameter(parameter, true)
            });
        }
        Ok(out)
    }

    /// `toCode` of `analyzer_buffer`. `None`: the type is not known.
    fn type_code(&self, ty: TypeId) -> Result<Option<String>> {
        type_code(self.ctx, self.library.element, ty)
    }

    /// [type_code] for the type that is written as [written]. An alias of
    /// `dynamic` or `void` keeps its name in the original, but not here.
    fn code_of(&self, ty: TypeId, written: Option<&str>) -> Result<Option<String>> {
        if let Some(written) = written
            && self.names_dynamic_alias(written)
        {
            ensure!(
                matches!(ty, TypeId::DYNAMIC | TypeId::VOID)
                    && !written.contains(['<', '(', '{', '?']),
                "a typedef of `dynamic` or `void` in `{written}` is not supported"
            );
            return Ok(Some(written.to_owned()));
        }
        self.type_code(ty)
    }

    /// Whether a word of [written] is a typedef of `dynamic` or `void`.
    fn names_dynamic_alias(&self, written: &str) -> bool {
        let ctx = self.ctx;
        let is_word = |c: char| c.is_alphanumeric() || c == '_' || c == '$';
        let hides = |alias: EId<TypeAliasElement>| {
            let aliased = ctx.get(alias).aliased_type.get();
            matches!(aliased, Some(TypeId::DYNAMIC | TypeId::VOID))
        };
        let library = ctx.get(self.library.element);
        written.split(|c| !is_word(c)).any(|word| {
            let mut own = library.type_aliases.iter();
            let is_own = own.any(|&a| ctx.element_name(a.raw()) == Some(word) && hides(a));
            let fragment = ctx.fragment(library.first_fragment());
            is_own
                || fragment.library_imports.iter().any(|import| {
                    let DirectiveUri::Library { library, .. } = import.directive.uri else {
                        return false;
                    };
                    exported(ctx, library, word)
                        .and_then(|e| e.cast())
                        .is_some_and(hides)
                })
        })
    }

    /// `resolveFullTypeStringFrom`.
    fn type_string_v3(&self, ty: TypeId) -> Result<String> {
        if self.defaults.version >= Version::V4_0_0
            && let Some(code) = self.type_code(ty)?
        {
            return Ok(code);
        }
        Ok(self.type_string(ty))
    }

    /// The code of the default value of [parameter]. Only of simple literals, and of
    /// constants with a name.
    fn default_code(
        &self,
        ast: &Ast,
        node: Id<Expression>,
        parameter: EId<FormalParameterElement>,
    ) -> Result<String> {
        let value = self.constants.value_of(parameter.raw());
        let variable = value.as_ref().and_then(|v| v.variable);
        if let Some(variable) = variable
            && let Some(code) = variable_code(self.ctx, self.library.element, variable.raw())?
        {
            return Ok(code);
        }
        let is_new = self.defaults.version >= Version::V4_0_1;
        if is_new && NUMBER.is_match(&source_of(ast, node)) {
            // `1` also for a `double`.
            return Ok(source_of(ast, node));
        }
        let value = value.filter(|_| is_literal(ast, node.raw()));
        let code = value.as_ref().and_then(value_code).with_context(|| {
            format!(
                "the default value `{}` of the parameter `{}` is not supported",
                source_of(ast, node),
                self.ctx.element_name(parameter.raw()).unwrap_or_default()
            )
        })?;
        let is_collection = code.starts_with(['[', '{']);
        let prefix = if is_collection { "const " } else { "" };
        Ok(format!("{prefix}{code}"))
    }

    /// `thisType.lookUpGetter(name).returnType`.
    fn getter_type(&self, class: EId<ClassElement>, name: &str) -> Result<Option<TypeId>> {
        let ctx = self.ctx;
        let library = self.library.element;
        let getter = look_up_getter(ctx, class.upcast(), name, library);
        let Some(getter) = getter else {
            return Ok(None);
        };
        let ty = dump::return_type(ctx, getter.upcast());
        let owner = ctx.element_data(getter.raw()).and_then(|d| d.enclosing);
        if owner == Some(class.raw()) {
            return Ok(Some(ty));
        }
        // With the type arguments of the superclass.
        let manager = InheritanceManager3::new(*ctx);
        let members = manager.get_inherited_concrete_map(class.upcast());
        let member = (members.values()).find(|&&m| member::base_element(ctx, m) == getter.raw());
        let member = member.with_context(|| format!("the getter `{name}` is not inherited"))?;
        Ok(Some(
            member::substitution(ctx, *member).substitute_type(ctx, ty),
        ))
    }

    /// `DeepCloneableProperty.parseAll` for one parameter.
    fn deep_cloneable(&self, name: &str, ty: TypeId) -> Result<Option<DeepCloneableProperty>> {
        let ctx = self.ctx;
        if self.defaults.version < Version::V3_0_2 {
            // Only classes of the same library.
            let library = interface_of(ctx, ty)
                .and_then(|c| ctx.element_data(c.raw())?.library)
                .map(|l| l.raw());
            if library != Some(self.library.element.raw()) {
                return Ok(None);
            }
        }
        self.deep_cloneable_property(name, ty)
    }
}

fn add_parent(class: &mut Class, parent: &str) {
    // A list before 3.0.2, then a set.
    let is_set = class.version >= Version::V3_0_2;
    if !is_set || !class.parents.iter().any(|p| p == parent) {
        class.parents.push(parent.to_owned());
    }
}

/// `_assertValidNormalConstructorUsage`.
fn check_normal_constructor(all: &[Constructor<'_>], c: &Constructor<'_>) -> Result<()> {
    let mut freezed = all
        .iter()
        .filter(|c| c.is_factory && c.redirected.is_some());
    if !c.is_factory && !c.is_manual() && freezed.clone().next().is_some() {
        bail!("Classes decorated with @freezed can only have a single non-factory constructor.");
    }
    if c.is_manual() {
        for p in c.parameters.iter().filter(|p| p.kind.is_positional()) {
            let has = |f: &Constructor<'_>| f.parameters.iter().any(|q| q.name() == p.name());
            ensure!(
                freezed.all(has),
                "A non-factory constructor specified a positional parameter named {}, but at least one constructor does not have a matching parameter.",
                p.name()
            );
        }
    }
    Ok(())
}

/// `copyWithTarget`: `Class()`, `Class._()` or the first constructor.
fn copy_with_target<'c, 'a>(all: &'c [Constructor<'a>]) -> Option<&'c Constructor<'a>> {
    let unnamed = all.iter().rev().find(|c| c.name.is_none());
    let private = || all.iter().find(|c| c.name == Some("_"));
    unnamed.or_else(private).or(all.first())
}

/// Whether an annotation comes before the doc comment of a field.
fn has_metadata_before_doc(ast: &Ast, field: Id<FieldDeclaration>) -> bool {
    let first = ast.list(ast[field].metadata).first();
    let Some(&first) = first else {
        return false;
    };
    // The comments before the `@` are in front of it.
    let at_sign = ast[first].at_sign;
    !(ast.tokens.comments(at_sign)).any(|c| {
        let text = ast.tokens.lexeme(c);
        text.starts_with("///") || text.starts_with("/**")
    })
}
