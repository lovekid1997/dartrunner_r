//! The classes to mock: `_MockTargetGatherer` of `lib/src/builder.dart`.

use anyhow::{Context, Result, bail};
use dartr_ast::{InstanceCreationExpression, ListLiteral, NamedType, NodeId, TypeAnnotation};
use dartr_element::{
    ClassElement, Ctx, EId, ElementId, ExecutableElement, InterfaceElement, Nullability, Tag,
    TypeId, TypeKind, TypeProvider,
};
use dartr_link::dump;
use dartr_resolver::element_metadata::element_annotations;
use dartr_typesystem::TypeExt;
use drr_core::constants::{Constants, Source, Value, class_of, peek, type_value};
use drr_core::element::{display, interface_of};
use drr_core::generator::Input;
use drr_core::source::to_source;

use crate::Engine;
use crate::Version::{self, *};

/// `OnMissingStub`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Missing {
    ThrowException,
    /// Until 5.4.2.
    ReturnNull,
    ReturnDefault,
}

/// `_MockTarget`.
#[derive(Clone, Debug)]
pub struct Target {
    pub class_type: TypeId,
    pub class: EId<InterfaceElement>,
    pub name: String,
    pub mixins: Vec<TypeId>,
    pub missing: Missing,
    pub unsupported: Vec<String>,
    pub fallbacks: Vec<(String, EId<ExecutableElement>)>,
    pub has_explicit_arguments: bool,
}

pub fn name_of<'a>(ctx: &Ctx<'a>, e: ElementId) -> &'a str {
    ctx.element_name(e).unwrap_or_default()
}

pub fn is_private(name: &str) -> bool {
    name.starts_with('_')
}

/// All targets of the library, also of annotated directives.
pub fn gather(input: &Input<'_, '_>, version: Version, engine: Engine) -> Result<Vec<Target>> {
    let mut out = Vec::new();
    // The annotation can have another name with a typedef.
    let is_wanted = |_: &str| true;
    let of_directives: Option<Result<()>> =
        input
            .session
            .with_directive_annotations(input.library, false, is_wanted, |c, all| {
                for (value, source) in all {
                    // Only constructor calls count.
                    if source.arguments().is_none() {
                        continue;
                    }
                    let Some(value) = value else {
                        if to_source(source.ast(), source.node()).contains("Generate") {
                            bail!("cannot evaluate an annotation of an import");
                        }
                        continue;
                    };
                    let ctx = c.ctx();
                    let class = interface_of(&ctx, value.ty).map_or("", |c| name_of(&ctx, c.raw()));
                    add(&ctx, class, &value, &source, version, engine, &mut out)?;
                }
                Ok(())
            });
    of_directives.unwrap_or(Ok(()))?;
    input.with_constants(|c| {
        let ctx = c.ctx();
        let elements = if version >= V5_4_6 {
            children(&ctx, input)
        } else {
            top_level_elements(&ctx, input)
        };
        for element in elements {
            let annotations = element_annotations(&ctx, element, None);
            for (i, annotation) in annotations.iter().enumerate() {
                let constructor = annotation.element.filter(|e| e.tag() == Tag::Constructor);
                let class = constructor.and_then(|e| ctx.element_data(e)?.enclosing);
                let class = class.map_or("", |c| name_of(&ctx, c));
                if class == "GenerateMocks" || class == "GenerateNiceMocks" {
                    let value = c.annotation(element, i)?;
                    let sources = c.annotation_sources(element);
                    add(&ctx, class, &value, &sources[i], version, engine, &mut out)?;
                }
            }
        }
        Ok(out)
    })
}

/// `LibraryElement.children`, since 5.4.6.
fn children(ctx: &Ctx<'_>, input: &Input<'_, '_>) -> Vec<ElementId> {
    let data = ctx.get(input.library.element);
    (data.classes.iter().map(|e| e.raw()))
        .chain(data.enums.iter().map(|e| e.raw()))
        .chain(data.extensions.iter().map(|e| e.raw()))
        .chain(data.extension_types.iter().map(|e| e.raw()))
        .chain(data.getters.iter().map(|e| e.raw()))
        .chain(data.mixins.iter().map(|e| e.raw()))
        .chain(data.setters.iter().map(|e| e.raw()))
        .chain(data.top_level_functions.iter().map(|e| e.raw()))
        .chain(data.top_level_variables.iter().map(|e| e.raw()))
        .chain(data.type_aliases.iter().map(|e| e.raw()))
        .collect()
}

/// `LibraryElement.topLevelElements` of analyzer 5 to 7.
fn top_level_elements(ctx: &Ctx<'_>, input: &Input<'_, '_>) -> Vec<ElementId> {
    let library = input.library.element;
    let data = ctx.get(library);
    let mut accessors: Vec<ElementId> = (data.getters.iter().map(|e| e.raw()))
        .chain(data.setters.iter().map(|e| e.raw()))
        .collect();
    // Those of variables first.
    accessors.sort_by_key(|&e| {
        let is_declared = !dump::is_origin_variable(ctx, e);
        is_declared.then(|| dump::fragment_offset(ctx, dump::first_fragment(ctx, e)))
    });
    let mut all: Vec<ElementId> = (accessors.into_iter())
        .chain(data.classes.iter().map(|e| e.raw()))
        .chain(data.enums.iter().map(|e| e.raw()))
        .chain(data.extensions.iter().map(|e| e.raw()))
        .chain(data.extension_types.iter().map(|e| e.raw()))
        .chain(data.top_level_functions.iter().map(|e| e.raw()))
        .chain(data.mixins.iter().map(|e| e.raw()))
        .chain(data.top_level_variables.iter().map(|e| e.raw()))
        .chain(data.type_aliases.iter().map(|e| e.raw()))
        .collect();
    let units = dump::library_fragments(ctx, library);
    if units.len() > 1 {
        all.sort_by_key(|&e| {
            let unit = dump::fragment_library_fragment(ctx, dump::first_fragment(ctx, e));
            units.iter().position(|&u| Some(u) == unit)
        });
    }
    all
}

fn add(
    ctx: &Ctx<'_>,
    class: &str,
    value: &Value,
    source: &Source<'_>,
    version: Version,
    engine: Engine,
    out: &mut Vec<Target>,
) -> Result<()> {
    let arguments = source.arguments().unwrap_or_default();
    let is_nice = class == "GenerateNiceMocks";
    if class == "GenerateMocks" {
        let classes = peek(value, "classes")
            .and_then(Value::to_list_value)
            .context(
                "the GenerateMocks \"classes\" argument is missing, includes an unknown type, or \
             includes an extension",
            )?;
        for object in classes {
            // Since 5.8.0 with the extension types.
            let ty = if version >= V5_8_0 {
                object.to_type_value_not_extension_type_erased()
            } else {
                object.to_type_value()
            };
            let ty = ty.context("the \"classes\" argument includes a non-type")?;
            if matches!(ctx.ty(ty), TypeKind::Dynamic | TypeKind::Invalid) {
                bail!("mockito cannot mock `dynamic`");
            }
            let class = determine_type(ctx, ty, version)?;
            let class_type = match ctx.type_alias(ty) {
                Some(_) if version >= V5_4_0 => ty,
                _ => dump::this_type(ctx, class),
            };
            out.push(Target {
                class_type,
                class,
                name: default_name(ctx, class_type, version),
                mixins: Vec::new(),
                missing: Missing::ThrowException,
                unsupported: Vec::new(),
                fallbacks: Vec::new(),
                has_explicit_arguments: false,
            });
        }
    } else if !is_nice {
        return Ok(());
    }
    let field = if is_nice { "mocks" } else { "customMocks" };
    let Some(specs) = peek(value, field) else {
        if is_nice {
            bail!("the GenerateNiceMocks \"mockSpecs\" argument is missing");
        }
        return Ok(());
    };
    let specs = specs.to_list_value().context("the specs are not a list")?;
    let argument = arguments.iter().find(|a| is_nice || a.0.is_some());
    let codes = match argument {
        None => Vec::new(),
        Some((_, code)) => {
            let ast = code.ast();
            let list = ast.cast::<ListLiteral>(code.node());
            let list = list.context("the MockSpecs must be a list inside of the annotation")?;
            ast.list(ast[list].elements)
                .iter()
                .map(|e| e.raw())
                .collect()
        }
    };
    for (i, spec) in specs.iter().enumerate() {
        let code = codes
            .get(i)
            .context("a MockSpec is not in the annotation")?;
        let source = &argument.context("no MockSpecs")?.1;
        out.push(target_of(
            ctx, spec, source, *code, is_nice, version, engine,
        )?);
    }
    Ok(())
}

fn default_name(ctx: &Ctx<'_>, class_type: TypeId, version: Version) -> String {
    let alias = ctx.type_alias(class_type).filter(|_| version >= V5_4_0);
    let alias = alias.map(|a| ctx.alias(a).element);
    let element = alias.map(|a| a.raw());
    let element = element.or(interface_of(ctx, class_type).map(|c| c.raw()));
    format!("Mock{}", element.map_or("", |e| name_of(ctx, e)))
}

/// `_mockTargetFromMockSpec`.
fn target_of(
    ctx: &Ctx<'_>,
    spec: &Value,
    source: &Source<'_>,
    code: NodeId,
    is_nice: bool,
    version: Version,
    engine: Engine,
) -> Result<Target> {
    let ast = source.ast();
    let creation = ast.cast::<InstanceCreationExpression>(code).context(
        "MockSpecs must be constructor calls inside the annotation, please inline them if you are \
         using a variable",
    )?;
    let spec_type = &ast[ast[ast[creation].constructor_name].type_];
    // The type in the code: `Foo<int>` of `MockSpec<Foo<int>>()`.
    let written = spec_type.type_arguments.and_then(|a| {
        let first: Option<&dartr_ast::Id<TypeAnnotation>> =
            ast.list(ast[a].arguments).iter().next();
        first.copied()
    });
    let written = match written {
        None => None,
        Some(node) => Some(
            ast.cast::<NamedType>(node)
                .context("mockito can only mock a named type")?,
        ),
    };
    let class = class_of(ctx, spec).map(|c| ctx.element_name(c.raw()));
    if class != Some(Some("MockSpec")) {
        bail!("mockito fails for a subclass of MockSpec");
    }
    let spec_ty = match version {
        v if v >= V5_8_0 => spec.type_not_extension_type_erased,
        _ => spec.ty,
    };
    let ty = *(ctx.type_arguments(spec_ty).first()).context("MockSpec without a type argument")?;
    if matches!(ctx.ty(ty), TypeKind::Dynamic | TypeKind::Invalid) {
        match written {
            None => bail!("MockSpec requires a type argument to determine the class to mock"),
            Some(node) => bail!(
                "mockito cannot mock unknown type `{}`",
                ast.tokens.lexeme(ast[node].name)
            ),
        }
    }
    let class = determine_type(ctx, ty, version)?;
    let arguments = written.and_then(|node| ast[node].type_arguments);
    let mut class_type = ty;
    if let Some(arguments) = arguments {
        let types = match ctx.type_alias(ty) {
            Some(alias) if version >= V5_4_0 => ctx.list(ctx.alias(alias).args),
            _ => ctx.type_arguments(ty),
        };
        for (argument, node) in types.iter().zip(ast.list(ast[arguments].arguments)) {
            if !matches!(ctx.ty(*argument), TypeKind::Dynamic | TypeKind::Invalid) {
                continue;
            }
            let node = ast.cast::<NamedType>(*node);
            let is_dynamic = node.is_some_and(|n| {
                ast[n].import_prefix.is_none() && ast.tokens.lexeme(ast[n].name) == "dynamic"
            });
            if !is_dynamic {
                bail!("undefined type passed as a type argument for a mocked class");
            }
        }
    } else if ctx.type_alias(ty).is_none() || version < V5_4_0 {
        class_type = dump::this_type(ctx, class);
    }
    let name = peek(spec, "mockName").and_then(Value::to_symbol_value);
    let mut mixins = Vec::new();
    for mixin in peek(spec, "mixins")
        .and_then(Value::to_list_value)
        .unwrap_or(&[])
    {
        let ty = type_value(ctx, mixin, engine.is_10_2)
            .context("the \"mixingIn\" argument includes a non-type")?;
        if matches!(ctx.ty(ty), TypeKind::Dynamic | TypeKind::Invalid) {
            bail!("mockito cannot mix `dynamic` into a mock class");
        }
        determine_type(ctx, ty, version)?;
        if version < V5_4_0 {
            // It compares types that are never equal.
            bail!("`mixingIn` needs mockito 5.4.0: 5.3.2 does not accept any type");
        }
        mixins.push(ty);
    }
    // Until 5.4.2.
    let returns_null = peek(spec, "returnNullOnMissingStub").and_then(Value::to_bool_value);
    let returns_null = returns_null == Some(true);
    let missing = match peek(spec, "onMissingStub") {
        None if is_nice => Missing::ReturnDefault,
        None if returns_null => Missing::ReturnNull,
        None => Missing::ThrowException,
        Some(value) => match value.get_field("index").and_then(Value::to_int_value) {
            Some(0) => Missing::ThrowException,
            Some(1) if version < V5_4_3 => Missing::ReturnNull,
            Some(1 | 2) => Missing::ReturnDefault,
            _ => bail!("unknown value of `onMissingStub`"),
        },
    };
    if returns_null && (is_nice || peek(spec, "onMissingStub").is_some())
        || is_nice && missing == Missing::ReturnNull
    {
        bail!("mockito does not support `returnNullOnMissingStub` here");
    }
    let symbol = |v: &Value| {
        let symbol = v.to_symbol_value().map(str::to_owned);
        symbol.context("a name in a MockSpec is not a symbol")
    };
    let unsupported = peek(spec, "unsupportedMembers").and_then(Value::to_set_value);
    let unsupported = unsupported.map(|s| s.iter().map(symbol).collect::<Result<_>>());
    let mut fallbacks = Vec::new();
    let map = peek(spec, "fallbackGenerators").and_then(Value::to_map_value);
    for (key, value) in map.iter().flat_map(|m| m.iter()) {
        let function = value.to_function_value();
        let function = function.context("a fallback generator is not a function")?;
        fallbacks.push((symbol(key)?, function));
    }
    Ok(Target {
        class_type,
        class,
        name: name.map_or_else(|| default_name(ctx, class_type, version), str::to_owned),
        mixins,
        missing,
        unsupported: unsupported.transpose()?.unwrap_or_default(),
        fallbacks,
        has_explicit_arguments: arguments.is_some(),
    })
}

/// `_determineDartType`: the class of [ty], if it can be mocked.
fn determine_type(ctx: &Ctx<'_>, ty: TypeId, version: Version) -> Result<EId<InterfaceElement>> {
    let TypeKind::Interface { element, .. } = *ctx.ty(ty) else {
        bail!("mockito cannot mock a non-class: {}", display(ctx, ty));
    };
    let name = name_of(ctx, element.raw());
    let e = element.raw();
    let library = ctx.element_data(e).and_then(|d| d.library);
    let uri = library.map_or("", |l| dump::library_uri(ctx, l));
    if e.tag() == Tag::Enum {
        bail!("mockito cannot mock an enum: '{name}'");
    }
    if e.tag() == Tag::ExtensionType {
        // Since 5.8.0 the original mocks JS interop types.
        if version >= V5_8_0 {
            bail!("mocks of extension types are not supported: '{name}'");
        }
        bail!("mockito cannot mock an extension type: '{name}'");
    }
    if TypeProvider::is_non_subtypable_class(name, uri) {
        bail!("mockito cannot mock a non-subtypable type: '{name}'");
    }
    if version >= V5_4_1 && e.cast::<ClassElement>().is_some() {
        for (is_wrong, what) in [
            (dump::is_sealed(ctx, e), "sealed"),
            (dump::is_base(ctx, e), "base"),
            (dump::is_final(ctx, e), "final"),
        ] {
            if is_wrong {
                bail!("mockito cannot mock a {what} class '{name}'");
            }
        }
    }
    if is_private(name) {
        bail!("mockito cannot mock a private type: '{name}'");
    }
    for &parameter in &ctx.interface(element).type_params {
        if has_private_bound(ctx, parameter) {
            bail!(
                "mockito cannot generate a valid mock class which implements '{name}': the class \
                 features a private type parameter bound"
            );
        }
    }
    if version >= V5_4_0
        && let Some(alias) = ctx.type_alias(ty)
        && ctx.nullability_suffix(ty) == Nullability::Question
    {
        let alias = name_of(ctx, ctx.alias(alias).element.raw());
        bail!("mockito cannot mock a type-aliased nullable type: {alias}");
    }
    Ok(element)
}

pub fn has_private_bound(
    ctx: &Ctx<'_>,
    parameter: EId<dartr_element::TypeParameterElement>,
) -> bool {
    let bound = ctx.type_parameter_bound(parameter);
    let class = bound.and_then(|b| interface_of(ctx, b));
    class.is_some_and(|c| is_private(name_of(ctx, c.raw())))
}

/// The first part of `_checkClassesToMockAreValid`.
pub fn check_names(c: &Constants<'_>, input: &Input<'_, '_>, targets: &[Target]) -> Result<()> {
    let ctx = c.ctx();
    let data = ctx.get(input.library.element);
    let classes: Vec<EId<InterfaceElement>> = (data.classes.iter().map(|e| e.upcast()))
        .chain(data.enums.iter().map(|e| e.upcast()))
        .chain(data.mixins.iter().map(|e| e.upcast()))
        .chain(data.extension_types.iter().map(|e| e.upcast()))
        .collect();
    for (i, target) in targets.iter().enumerate() {
        let name = &target.name;
        if targets[..i].iter().any(|t| t.name == *name) {
            bail!("mockito cannot generate two mocks with the same name: {name}");
        }
    }
    for target in targets {
        let name = &target.name;
        if classes.iter().any(|c| name_of(&ctx, c.raw()) == name) {
            bail!(
                "mockito cannot generate a mock with a name which conflicts with another class \
                 declared in this library: {name}"
            );
        }
        for &class in &classes {
            let mut interfaces = ctx.element_interfaces(class).iter();
            let is_mocked = interfaces.any(|&t| interface_of(&ctx, t) == Some(target.class));
            let supertype = ctx.element_supertype(class);
            if is_mocked && supertype.is_none() {
                bail!(
                    "mockito fails when a mixin of the library implements a class to mock: {}",
                    name_of(&ctx, class.raw())
                );
            }
            let is_mock = supertype
                .and_then(|t| interface_of(&ctx, t))
                .is_some_and(|c| {
                    let library = ctx.element_data(c.raw()).and_then(|d| d.library);
                    name_of(&ctx, c.raw()) == "Mock"
                        && library
                            .is_some_and(|l| dump::library_uri(&ctx, l).ends_with("/src/mock.dart"))
                });
            if is_mocked && is_mock {
                bail!(
                    "the annotation contains a class which appears to already be mocked inline: {}",
                    name_of(&ctx, class.raw())
                );
            }
        }
    }
    Ok(())
}
