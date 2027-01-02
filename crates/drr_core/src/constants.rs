//! The values of annotations: `ElementAnnotation.computeConstantValue()` and
//! the parts of `ConstantReader` of source_gen that the generators use.

use std::cell::Cell;
use std::collections::HashMap;
use std::sync::{Arc, Mutex};

use anyhow::{Context, Result};
use dartr_ast::{
    Annotation, Argument, Ast, Expression, Id, InstanceCreationExpression, ListLiteral,
    MapLiteralEntry, NamedArgument, NodeId, ParenthesizedExpression, SetOrMapLiteral,
};
use dartr_constant::{Constant, DartObjectImpl, DeclaredVariables, InstanceState};
use dartr_element::{
    ConstructorElement, Ctx, EId, ElemRef, ElementId, FId, InterfaceElement, LibraryElement,
    LibraryFragment, TypeId, TypeKind, TypeProvider, WorldSnapshot,
};
use dartr_resolver::constant::evaluation::{
    ConstantEvaluationEngine, ExternalUnits, NodeRef, UnitHandle,
};
use dartr_resolver::library_analyzer::{ExternalUnitCache, ResolvedUnit};
use dartr_resolver::options::AnalysisOptions;
use dartr_typesystem::{TypeExt, TypeSystem};

use crate::element::{all_supertypes, annotated, interface_of, is_named};

pub type Value = DartObjectImpl;

pub struct Constants<'a> {
    engine: ConstantEvaluationEngine<'a>,
    pub(crate) reads_more: Cell<bool>,
}

/// No variable is defined with `-D`.
pub(crate) fn no_variables() -> &'static DeclaredVariables {
    static VARIABLES: std::sync::LazyLock<DeclaredVariables> =
        std::sync::LazyLock::new(DeclaredVariables::new);
    &VARIABLES
}

impl<'a> Constants<'a> {
    pub(crate) fn new(engine: ConstantEvaluationEngine<'a>) -> Constants<'a> {
        Constants {
            engine,
            reads_more: Cell::new(false),
        }
    }

    pub fn ctx(&self) -> Ctx<'_> {
        self.engine.global_ctx()
    }

    /// As [Input::reads_more](crate::generator::Input::reads_more). Also
    /// needed when the output depends on the place of something in a file of
    /// another library.
    pub fn reads_more(&self) {
        self.reads_more.set(true);
    }

    /// The values of all annotations of [element]. Fails when one is not a
    /// valid constant.
    pub fn annotations(&self, element: ElementId) -> Result<Vec<Value>> {
        let element = annotated(&self.ctx(), element);
        let nodes = self.engine.metadata_annotations(element);
        nodes.into_iter().map(|n| self.value(n, element)).collect()
    }

    /// The value of the first annotation of [element].
    pub fn first_annotation(&self, element: ElementId) -> Result<Option<Value>> {
        let element = annotated(&self.ctx(), element);
        let nodes = self.engine.metadata_annotations(element);
        let first = nodes.into_iter().next();
        first.map(|n| self.value(n, element)).transpose()
    }

    /// The value of the annotation of [element] with this index.
    pub fn annotation(&self, element: ElementId, index: usize) -> Result<Value> {
        let element = annotated(&self.ctx(), element);
        let node = self
            .engine
            .metadata_annotations(element)
            .get(index)
            .copied();
        self.value(node.context("an annotation has no syntax tree")?, element)
    }

    /// The code of the annotations of [element], in the order of
    /// [Constants::annotations].
    pub fn annotation_sources(&self, element: ElementId) -> Vec<Source<'a>> {
        let element = annotated(&self.ctx(), element);
        let nodes = self.engine.metadata_annotations(element);
        let source = |n: NodeRef| Source {
            unit: self.engine.unit(n.unit),
            node: n.node,
        };
        nodes.into_iter().map(source).collect()
    }

    /// `computeConstantValue()` of a variable or of the default value of a
    /// parameter.
    pub fn value_of(&self, element: ElementId) -> Option<Value> {
        self.engine.compute_constant_value_of(element)
    }

    /// The code of that value.
    pub fn source_of(&self, element: ElementId) -> Option<Source<'a>> {
        let node = self.engine.constant_initializer(element)?;
        let unit = self.engine.unit(node.unit);
        let node = node.node;
        Some(Source { unit, node }.at(node))
    }

    /// The values and the code of the annotations at [nodes] in the first unit
    /// that the engine was made with.
    pub(crate) fn annotations_at(&self, nodes: &[NodeId]) -> Vec<(Option<Value>, Source<'a>)> {
        let unit = 0;
        let annotation = |&node: &NodeId| {
            let value = (self.engine).compute_annotation_constant_value(NodeRef { unit, node });
            let unit = self.engine.unit(unit);
            (value, Source { unit, node })
        };
        nodes.iter().map(annotation).collect()
    }

    /// The type of an annotation, for a [Ctx] without the elements of its unit:
    /// type arguments that have such elements, the parameters of a function type,
    /// become invalid.
    fn global_type(&self, ty: TypeId, node: NodeRef) -> TypeId {
        if !ty.is_local() {
            return ty;
        }
        let unit = self.engine.unit(node.unit);
        let mut ctx = self.ctx();
        ctx.local = Some(&unit.local);
        let TypeKind::Interface {
            element,
            nullability,
            ..
        } = *ctx.ty(ty)
        else {
            return ty;
        };
        let arguments = ctx.type_arguments(ty).iter();
        let arguments: Vec<TypeId> = arguments
            .map(|&a| if a.is_local() { TypeId::INVALID } else { a })
            .collect();
        ctx.instantiate_interface(element, &arguments, nullability)
    }

    fn value(&self, node: NodeRef, element: ElementId) -> Result<Value> {
        let value = self.engine.compute_annotation_constant_value(node);
        value
            .map(|mut value| {
                value.ty = self.global_type(value.ty, node);
                value
            })
            .with_context(|| {
                let ctx = self.ctx();
                let name = ctx.element_name(element).unwrap_or_default();
                format!("cannot evaluate an annotation of `{name}`")
            })
    }
}

/// The code that a constant comes from. A value does not have everything: the
/// order of named arguments is only in the code.
#[derive(Clone)]
pub struct Source<'a> {
    unit: UnitHandle<'a>,
    node: NodeId,
}

impl Source<'_> {
    pub fn ast(&self) -> &Ast {
        &self.unit.ast
    }

    pub fn node(&self) -> NodeId {
        self.node
    }

    fn at(&self, node: NodeId) -> Self {
        let mut node = node;
        while let Some(p) = self.unit.ast.cast::<ParenthesizedExpression>(node) {
            node = self.unit.ast[p].expression.raw();
        }
        Source {
            unit: self.unit.clone(),
            node,
        }
    }

    /// The arguments of an annotation or of a constructor call, with their
    /// names. `None` for other code, such as the name of a constant.
    pub fn arguments(&self) -> Option<Vec<(Option<String>, Self)>> {
        let ast = &self.unit.ast;
        let list = if let Some(a) = ast.cast::<Annotation>(self.node) {
            ast[a].arguments?
        } else {
            ast[ast.cast::<InstanceCreationExpression>(self.node)?].argument_list
        };
        let argument = |a: &Id<Argument>| match ast.cast::<NamedArgument>(*a) {
            Some(named) => {
                let name = ast.tokens.lexeme(ast[named].name).to_owned();
                (Some(name), self.at(ast[named].argument_expression.raw()))
            }
            None => (None, self.at(a.raw())),
        };
        Some(ast.list(ast[list].arguments).iter().map(argument).collect())
    }

    /// The values of a map literal. `None` for other code, and when the literal
    /// has something else than entries.
    pub fn map_values(&self) -> Option<Vec<Self>> {
        let entries = self.map_entries()?.into_iter();
        Some(entries.map(|(_, value)| value).collect())
    }

    /// The keys and values of a map literal. `None` as for [Source::map_values].
    pub fn map_entries(&self) -> Option<Vec<(Self, Self)>> {
        let ast = &self.unit.ast;
        let literal = ast.cast::<SetOrMapLiteral>(self.node)?;
        let entry = |e: &Id<_>| {
            let entry = &ast[ast.cast::<MapLiteralEntry>(*e)?];
            Some((self.at(entry.key.raw()), self.at(entry.value.raw())))
        };
        ast.list(ast[literal].elements).iter().map(entry).collect()
    }

    /// The elements of a set literal. `None` as for [Source::map_values].
    pub fn set_values(&self) -> Option<Vec<Self>> {
        let ast = &self.unit.ast;
        let literal = ast.cast::<SetOrMapLiteral>(self.node)?;
        let elements = ast.list(ast[literal].elements).iter();
        elements
            .map(|e| ast.cast::<Expression>(*e).map(|e| self.at(e.raw())))
            .collect()
    }

    /// The elements of a list literal. `None` as for [Source::map_values].
    pub fn list_values(&self) -> Option<Vec<Self>> {
        let ast = &self.unit.ast;
        let literal = ast.cast::<ListLiteral>(self.node)?;
        let elements = ast.list(ast[literal].elements).iter();
        elements
            .map(|e| ast.cast::<Expression>(*e).map(|e| self.at(e.raw())))
            .collect()
    }
}

type Annotations = Option<(Arc<ResolvedUnit>, EId<LibraryElement>, Vec<NodeId>)>;

/// The units that the engine reads, with a correction of dartr.
///
/// dartr (`annotation_resolver.rs`) pairs the named parameters of an
/// annotation constructor, sorted by name, with the declared parameters by
/// position. `@Part(contentType: 'x')` then sets `value`. This looks the
/// parameter up by name again.
pub(crate) struct Units<'w> {
    world: &'w WorldSnapshot,
    tp: &'w TypeProvider,
    cache: ExternalUnitCache<'w>,
    corrected: Mutex<HashMap<ElementId, Annotations>>,
}

impl<'w> Units<'w> {
    pub(crate) fn new(world: &'w WorldSnapshot, tp: &'w TypeProvider) -> Units<'w> {
        Units {
            world,
            tp,
            cache: Self::cache(world, tp),
            corrected: Mutex::default(),
        }
    }

    fn cache(world: &'w WorldSnapshot, tp: &'w TypeProvider) -> ExternalUnitCache<'w> {
        ExternalUnitCache::new_lazy(world, tp, AnalysisOptions::default(), Default::default())
    }

    fn correct(&self, element: ElementId) -> Annotations {
        // A cache of its own, so that nothing else holds the unit.
        let (unit, library, nodes) =
            Self::cache(self.world, self.tp).resolved_metadata_annotations(element)?;
        let mut unit = Arc::into_inner(unit)?;
        correct_named(self.world, self.tp, &mut unit, &nodes);
        Some((Arc::new(unit), library, nodes))
    }
}

/// Pairs the named arguments of the annotations at [nodes] with their parameters,
/// see [Units].
pub(crate) fn correct_named(
    world: &WorldSnapshot,
    tp: &TypeProvider,
    unit: &mut ResolvedUnit,
    nodes: &[NodeId],
) {
    let features = dartr_element::FeatureSet::default();
    let ctx = Ctx {
        world,
        current: None,
        // A type argument such as `void Function(int)` is only there.
        local: Some(&unit.local),
        tp,
        features: &features,
        req: &dartr_element::NoopSink,
    };
    for (name, value) in named_arguments(&unit.ast, nodes) {
        let recorded = unit.tables.param_element.get(value).copied();
        let parameter = recorded
            .map(|p| dartr_typesystem::member::base_element(&ctx, p))
            .and_then(|p| ctx.element_data(p)?.enclosing)
            .and_then(|c| c.cast::<ConstructorElement>())
            .and_then(|c| {
                let parameters = &ctx.get(c).formal_params;
                let is_named = |p: ElementId| ctx.element_name(p) == Some(name.as_str());
                parameters.iter().map(|p| p.raw()).find(|&p| is_named(p))
            });
        // The original ignores an argument that does not exist.
        let Some(parameter) = parameter else {
            continue;
        };
        unit.tables
            .param_element
            .insert(value, ElemRef::Base(parameter));
    }
}

/// The named arguments of the annotations [nodes]: name and value.
fn named_arguments(ast: &Ast, nodes: &[NodeId]) -> Vec<(String, Id<Expression>)> {
    let mut out = Vec::new();
    for &node in nodes {
        let Some(list) = ast.cast::<Annotation>(node).and_then(|a| ast[a].arguments) else {
            continue;
        };
        let arguments: &[Id<Argument>] = ast.list(ast[list].arguments);
        for argument in arguments
            .iter()
            .filter_map(|&a| ast.cast::<NamedArgument>(a))
        {
            let argument = &ast[argument];
            let name = ast.tokens.lexeme(argument.name).to_owned();
            out.push((name, argument.argument_expression));
        }
    }
    out
}

impl ExternalUnits for Units<'_> {
    fn resolved_unit(&self, fragment: FId<LibraryFragment>) -> Option<Arc<ResolvedUnit>> {
        self.cache.resolved_unit(fragment)
    }

    fn resolved_constant_initializer(
        &self,
        element: ElementId,
    ) -> Option<(Arc<ResolvedUnit>, EId<LibraryElement>, NodeId)> {
        self.cache.resolved_constant_initializer(element)
    }

    fn resolved_constructor_initializers(&self, constructor: ElementId) -> Annotations {
        self.cache.resolved_constructor_initializers(constructor)
    }

    fn resolved_metadata_annotations(&self, element: ElementId) -> Annotations {
        let found = self.cache.resolved_metadata_annotations(element)?;
        if named_arguments(&found.0.ast, &found.2).is_empty() {
            return Some(found);
        }
        let mut corrected = self.corrected.lock().unwrap();
        corrected
            .entry(element)
            .or_insert_with(|| self.correct(element))
            .clone()
    }

    fn evaluated_element(&self, element: ElementId) -> Option<Constant> {
        self.cache.evaluated_element(element)
    }

    fn set_evaluated_element(&self, element: ElementId, value: Constant) {
        self.cache.set_evaluated_element(element, value);
    }

    fn is_constructor_evaluated(&self, constructor: ElementId) -> bool {
        self.cache.is_constructor_evaluated(constructor)
    }

    fn set_constructor_evaluated(&self, constructor: ElementId) {
        self.cache.set_constructor_evaluated(constructor);
    }
}

/// `toTypeValue()` of analyzer 5 and 6: the arguments of a generic class without
/// type arguments are `dynamic`, not the bounds. dartr does not keep whether
/// there were arguments, so those that equal the bounds count as none.
/// [has_bounds]: since analyzer 10.2, they are the bounds.
pub fn type_value(ctx: &Ctx<'_>, value: &Value, has_bounds: bool) -> Option<TypeId> {
    let ty = value.to_type_value()?;
    if has_bounds {
        return Some(ty);
    }
    let TypeKind::Interface {
        element,
        nullability,
        alias: None,
        ..
    } = *ctx.ty(ty)
    else {
        return Some(ty);
    };
    let arguments = ctx.type_arguments(ty).len();
    let raw = TypeSystem::new(*ctx).instantiate_interface_to_bounds(element, nullability);
    if arguments == 0 || raw != ty {
        return Some(ty);
    }
    let arguments = vec![TypeId::DYNAMIC; arguments];
    Some(ctx.instantiate_interface(element, &arguments, nullability))
}

/// The class of [value].
pub fn class_of(ctx: &Ctx<'_>, value: &Value) -> Option<EId<InterfaceElement>> {
    interface_of(ctx, value.ty)
}

/// `TypeChecker.isAssignableFromType` for the class [name] of [library].
pub fn is_instance(ctx: &Ctx<'_>, value: &Value, library: &str, name: &str) -> bool {
    class_of(ctx, value).is_some_and(|c| {
        is_named(ctx, c.raw(), library, name)
            || all_supertypes(ctx, c)
                .iter()
                .any(|s| is_named(ctx, s.raw(), library, name))
    })
}

/// `ConstantReader.peek`: the field [name], also of a superclass; `None` when
/// it is null.
pub fn peek<'v>(value: &'v Value, name: &str) -> Option<&'v Value> {
    let mut current = Some(value);
    while let Some(object) = current {
        if let Some(field) = object.get_field(name) {
            return (!matches!(field.state, InstanceState::Null(_))).then_some(field);
        }
        current = object.get_field("(super)");
    }
    None
}

/// `ConstantReader.peek(name)?.stringValue`.
pub fn peek_string(value: &Value, name: &str) -> Result<Option<String>> {
    peek(value, name)
        .map(|v| {
            v.to_string_value()
                .map(str::to_owned)
                .with_context(|| format!("`{name}` of an annotation is not a string"))
        })
        .transpose()
}
