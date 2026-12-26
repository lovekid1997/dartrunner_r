//! Reads the annotated classes of a library. Ported from freezed 3.0.0:
//! `lib/src/models.dart`, `lib/src/ast.dart` and `parseTypeSource` of
//! `lib/src/templates/concrete_template.dart`.

use anyhow::{Context, Result, bail, ensure};
use dartr_ast::{
    Ast, BlockClassBody, ClassDeclaration, ConstructorDeclaration, ExpressionFunctionBody,
    FieldDeclaration, FieldFormalParameter, FormalParameter, Id, NamedType, ParameterKind,
    RegularFormalParameter, SuperFormalParameter, TypeAnnotation,
};
use dartr_ast_builder::ParsedUnit;
use dartr_element::{ClassElement, ConstructorElement, EId, TypeId};
use dartr_link::dump;
use dartr_resolver::element_metadata::element_annotations;
use dartr_syntax::TokenId;
use dartr_typesystem::{TypeExt, TypeSystem};
use drr_core::constants::{Value, is_instance};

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
    /// `documentation`: all comments before the first token.
    doc: String,
}

impl<'a> Node<'a> {
    fn new(ast: &'a Ast, node: Id<FormalParameter>) -> Result<Node<'a>> {
        macro_rules! read {
            ($p:expr, $name:expr, $keyword:expr) => {{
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
                    doc: comments_before(ast, begin),
                }
            }};
        }
        if let Some(node) = ast.cast::<RegularFormalParameter>(node) {
            let p = &ast[node];
            let name = p.name.context("a parameter has no name")?;
            Ok(read!(p, name, None))
        } else if let Some(node) = ast.cast::<FieldFormalParameter>(node) {
            let p = &ast[node];
            Ok(read!(p, p.name, Some(p.this_keyword)))
        } else {
            let node = ast.cast::<SuperFormalParameter>(node);
            let p = &ast[node.context("unknown kind of parameter")?];
            Ok(read!(p, p.name, Some(p.super_keyword)))
        }
    }

    fn name(&self) -> &'a str {
        self.ast.tokens.lexeme(self.name)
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

/// One constructor of the class.
struct Constructor<'a> {
    node: Id<ConstructorDeclaration>,
    /// The name in the code.
    name: Option<&'a str>,
    is_factory: bool,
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
}

/// What one source of a property says about it.
#[derive(Clone)]
struct Source {
    ty: TypeId,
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
        nodes: &[Id<ConstructorDeclaration>],
        class: EId<ClassElement>,
    ) -> Result<Vec<Constructor<'a>>> {
        let elements = &self.ctx.get(class).constructors;
        let read = |&node: &Id<ConstructorDeclaration>| {
            let c = &ast[node];
            let name = c.name.map(|n| ast.tokens.lexeme(n));
            let element_name = name.filter(|n| *n != "new").unwrap_or_default();
            let element = elements.iter().copied().find(|&e| {
                let found = self.ctx.element_name(e.raw()).unwrap_or_default();
                found == element_name || (element_name.is_empty() && found == "new")
            });
            let element =
                element.with_context(|| format!("constructor {element_name} has no element"))?;
            let nodes = ast.list(ast[c.parameters].parameters);
            let parameters: Result<Vec<_>> = nodes.iter().map(|&p| Node::new(ast, p)).collect();
            let parameters = parameters?;
            ensure!(
                parameters.len() == self.ctx.get(element).formal_params.len(),
                "constructor {element_name}: parameters do not match their elements"
            );
            let redirected = c.redirected_constructor.map(|r| {
                let ty = &ast[ast[r].type_];
                ast.tokens.lexeme(ty.name).to_owned()
            });
            Ok(Constructor {
                node,
                name,
                is_factory: c.factory_keyword.is_some(),
                redirected,
                parameters,
                element,
            })
        };
        nodes.iter().map(read).collect()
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
        let all = self.constructors(ast, &nodes, element)?;
        let manual = all.iter().find(|c| c.is_manual());
        let check_fields = || {
            (members.iter()).try_for_each(|&m| check_field_usage(ast, m.raw(), manual.is_some()))
        };
        if version < Version::V3_0_2 {
            check_fields()?;
        }
        let own = manual.map(|m| m.parameters.as_slice()).unwrap_or_default();
        let mut details = Vec::new();
        let mut parsed: Vec<&Constructor<'_>> = Vec::new();
        for c in &all {
            let redirected = c.redirected.as_ref().filter(|_| c.is_factory);
            match redirected.filter(|_| c.name != Some("fromJson")) {
                None => check_normal_constructor(&all, c)?,
                Some(redirected) => {
                    details.push(
                        self.parse_constructor_v3(
                            ast,
                            c,
                            redirected,
                            own,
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

        let readable = self.readable_properties(ast, element, members, &parsed, &details)?;
        let target = if details.is_empty() {
            copy_with_target(&all)
        } else {
            None
        };
        let mut cloneable = Vec::new();
        let mut copy_with_parameters = Parameters::default();
        if let Some(target) = target {
            let (parameters, properties) =
                self.parse_parameters(ast, target, &config, |_| false)?;
            copy_with_parameters = parameters;
            cloneable = properties;
        } else if !details.is_empty() {
            cloneable = self.common_properties_v3(&details);
        }
        if version >= Version::V3_0_5 {
            cloneable.retain(|c| readable.iter().any(|r| r.name == c.name));
        }
        let is_cloneable = |name: &str| cloneable.iter().any(|c| c.name == name);
        let copy_with_target = match target {
            None => None,
            Some(target) => {
                let required = target.parameters.iter().filter(|p| !p.kind.is_optional());
                for p in required.filter(|_| version >= Version::V3_0_5) {
                    ensure!(
                        is_cloneable(p.name()),
                        "The class {name} requested a copyWith implementation, yet the parameter `{0}` is not cloneable. Make `{0}` optional, or make sure `this.{0}` is accessible",
                        p.name()
                    );
                }
                let mut parameters = copy_with_parameters;
                for list in [
                    &mut parameters.required_positional,
                    &mut parameters.optional_positional,
                    &mut parameters.named,
                ] {
                    list.retain(|p| is_cloneable(&p.name));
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
                .is_some_and(|c| ast.is::<ExpressionFunctionBody>(ast[c.node].body));
        let has_patterns = all
            .iter()
            .any(|c| !c.is_manual() && !c.name.unwrap_or_default().starts_with('_'));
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
            let found = own.iter().filter(|p| filter(p.kind));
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
            super_call: manual.map(|_| SuperCall {
                positional: names(|k| k.is_positional()),
                named: names(|k| k.is_named()),
            }),
            copy_with_target,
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
        manual: &[Node<'_>],
        (class_name, class): (&str, EId<ClassElement>),
        config: &Config,
    ) -> Result<ConstructorDetails> {
        let ctx = self.ctx;
        // The fields for the parameters of `._()` are in the class itself.
        let is_synthetic = |name: &str| !manual.iter().any(|p| p.name() == name);
        let (parameters, properties) = self.parse_parameters(ast, c, config, is_synthetic)?;
        for (p, property) in c.parameters.iter().zip(&properties) {
            if p.kind.is_optional()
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
        for (&e, property) in elements.iter().zip(&properties) {
            let ty = dump::formal_parameter_type(ctx, e);
            deep.extend(self.deep_cloneable(&property.name, ty)?);
        }

        let annotations = element_annotations(ctx, c.element.raw(), None);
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
            is_const: ast[c.node].const_keyword.is_some(),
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
            decorators: self.other_decorators(&annotations),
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
                    .is_some_and(|c| class_name(ast, c).is_ok_and(|n| n == redirected))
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
            let text = if config.version >= Version::V3_0_5 {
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
                let source = Source {
                    ty,
                    text: list.type_.map(|t| source_of(ast, t)),
                    doc: doc.clone(),
                    is_final: keyword == Some("final"),
                    is_synthetic: false,
                    // The original looks for them at an element that a
                    // declaration of fields does not have.
                    decorators: Vec::new(),
                };
                set(name, 0, source);
            }
        }
        for (index, (c, details)) in constructors.iter().zip(details).enumerate() {
            for (node, property) in c.parameters.iter().zip(&details.properties) {
                let source = Source {
                    ty: match node.type_ {
                        Some(_) => property.ty,
                        None => TypeId::DYNAMIC,
                    },
                    text: node.type_source(),
                    doc: Some(node.doc.clone()).filter(|d| !d.is_empty()),
                    is_final: property.is_final,
                    is_synthetic: true,
                    decorators: property.decorators.clone(),
                };
                set(&property.name, index + 1, source);
            }
        }

        let system = TypeSystem::new(*ctx);
        let text_of = |s: &Source| (s.text.clone()).unwrap_or_else(|| display(ctx, s.ty));
        let mut out = Vec::new();
        for (name, sources) in all {
            let source = match sources.as_slice() {
                [Some(field), ..] | [None, Some(field)] => Source {
                    text: Some(text_of(field)),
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
                        (first.ty, text_of(first), is_final)
                    } else {
                        let types = rest.iter().map(|s| s.ty);
                        let ty = types.reduce(|a, b| system.least_upper_bound(a, b));
                        let ty = ty.unwrap_or(first.ty);
                        (ty, self.type_string(ty), true)
                    };
                    Source {
                        ty,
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
    fn common_properties_v3(&self, all: &[ConstructorDetails]) -> Vec<Property> {
        let first = all[0].parameters.all();
        if all.len() == 1 {
            return first.map(|p| Property::from_parameter(p, true)).collect();
        }
        let system = TypeSystem::new(*self.ctx);
        let mut out = Vec::new();
        for parameter in first {
            let find = |c: &ConstructorDetails| {
                let mut parameters = c.parameters.all();
                let found = parameters.find(|p| p.name == parameter.name)?;
                Some((found.ty, found.is_final))
            };
            let matching: Option<Vec<(TypeId, bool)>> = all.iter().map(find).collect();
            let Some(matching) = matching else { continue };
            let types = matching.iter().map(|m| m.0);
            let common = types.fold(parameter.ty, |a, b| system.least_upper_bound(a, b));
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
                text: self.type_string(ty),
                is_final: has_downcast || matching.iter().any(|m| m.1),
                flags: type_flags(self.ctx, ty, self.defaults.version),
                ..Property::from_parameter(parameter, true)
            });
        }
        out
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
