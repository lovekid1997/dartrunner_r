//! Port of hive_ce_generator 1.8.0 to 1.13.2.
//!
//! The modules name the source of 1.13.2; what older versions do differently is
//! marked where it happens.

mod adapter;
mod class;
mod registrar;
mod schema;

use anyhow::{Context, Result, bail, ensure};
use dartr_element::{Ctx, EId, ElementId, InterfaceElement, LibraryElement, Tag, TypeId};
use dartr_link::dump;
use dartr_typesystem::TypeExt;
use drr_core::constants::{Constants, Source, Value, class_of, peek, peek_string};
use drr_core::element::{
    all_supertypes, annotation_class, interface_of, metadata, other_annotation_classes,
    top_level_elements, unit_of,
};
use drr_core::generator::{Generator, Input, Kind};
use drr_core::output;
use drr_core::package::{BuilderConfig, Package};
use drr_core::source::Writes;

use adapter::Adapter;
use schema::{Schema, TypeSchema};

/// The behaviors of `package:hive_ce_generator`.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum Version {
    /// `@GenerateAdapters`. Also 1.8.1.
    V1_8_0,
    /// `Iterable`, `reservedTypeIds`, `@Default` of freezed, and
    /// `IsolatedHiveRegistrar`. 1.8.2 to 1.9.1 lose setters with some versions
    /// of the analyzer, and are not supported.
    V1_9_2,
    /// Other prefixes of types. Also 1.9.5.
    V1_9_3,
    /// `ignoredFields`. Also 1.10.1.
    V1_10_0,
    /// The registrar imports `hive_ce.dart`. To 1.11.3.
    V1_11_0,
    /// Finds generic types in the schema. Also 1.12.1.
    V1_12_0,
    /// Reads with a `switch`.
    V1_12_2,
    /// `converters`. To 1.13.2.
    V1_13_0,
}

pub const VERSIONS: &[(&str, Version)] = &[
    ("1.8.0", Version::V1_8_0),
    ("1.8.1", Version::V1_8_0),
    ("1.9.2", Version::V1_9_2),
    ("1.9.3", Version::V1_9_3),
    ("1.9.5", Version::V1_9_3),
    ("1.10.0", Version::V1_10_0),
    ("1.10.1", Version::V1_10_0),
    ("1.11.0", Version::V1_11_0),
    ("1.11.1", Version::V1_11_0),
    ("1.11.2", Version::V1_11_0),
    ("1.11.3", Version::V1_11_0),
    ("1.12.0", Version::V1_12_0),
    ("1.12.1", Version::V1_12_0),
    ("1.12.2", Version::V1_12_2),
    ("1.13.0", Version::V1_13_0),
    ("1.13.1", Version::V1_13_0),
    ("1.13.2", Version::V1_13_0),
];

const NAME: &str = "hive_ce_generator";

/// What the locked versions do.
#[derive(Clone, Copy, Debug)]
struct Config {
    version: Version,
    writes: Writes,
    /// Before analyzer 10.2.
    in_order_of_call: bool,
    /// Getters come before setters.
    getters_first: bool,
    /// Since analyzer 8, both come as declared.
    is_analyzer_8: bool,
    /// Since source_gen 3, constants in parts count, and elements do not come
    /// file by file.
    is_source_gen_3: bool,
}

fn config(package: &Package) -> Result<Option<Config>> {
    if package.locked_version(NAME).is_none() {
        return Ok(None);
    }
    let version = package.require_version(NAME, VERSIONS)?;
    Ok(Some(Config {
        version,
        writes: Writes::of(package),
        in_order_of_call: package.is_older("analyzer", [10, 2, 0]),
        getters_first: version >= Version::V1_9_3,
        is_analyzer_8: !package.is_older("analyzer", [8, 0, 0]),
        is_source_gen_3: !package.is_older("source_gen", [3, 0, 0]),
    }))
}

pub type Load = fn(&Package) -> Result<Option<Box<dyn Generator>>>;

/// The generators, when [package] uses hive_ce_generator: of `@HiveType`, of
/// `@GenerateAdapters`, of the schema of the latter, and of the registrar.
pub const LOAD: [Load; 4] = [load_types, load_adapters, load_schema, registrar::load];

fn load_types(package: &Package) -> Result<Option<Box<dyn Generator>>> {
    let Some(config) = config(package)? else {
        return Ok(None);
    };
    let builder = package.builder_config(NAME, "hive_type_adapter_generator")?;
    Ok(Some(Box::new(Types { builder, config })))
}

fn load_adapters(package: &Package) -> Result<Option<Box<dyn Generator>>> {
    let Some(config) = config(package)? else {
        return Ok(None);
    };
    let builder = package.builder_config(NAME, "hive_adapters_generator")?;
    Ok(Some(Box::new(Adapters { builder, config })))
}

fn load_schema(package: &Package) -> Result<Option<Box<dyn Generator>>> {
    let Some(config) = config(package)? else {
        return Ok(None);
    };
    let builder = package.builder_config(NAME, "hive_adapters_generator")?;
    Ok(Some(Box::new(SchemaFile { builder, config })))
}

/// `TypeAdapterGenerator`.
struct Types {
    builder: BuilderConfig,
    config: Config,
}

impl Generator for Types {
    fn builder(&self) -> &BuilderConfig {
        &self.builder
    }

    fn kind(&self) -> Kind {
        Kind::Shared("hive_type_adapter_generator")
    }

    fn annotations(&self) -> &'static [&'static str] {
        &["HiveType("]
    }

    fn generate(&self, input: &Input<'_, '_>) -> Result<Option<String>> {
        check_language(input)?;
        let types = hive_types(input.ctx, input.library.element, self.config)?;
        if types.is_empty() {
            return Ok(None);
        }
        input.with_constants(|constants| {
            let mut outputs: Vec<String> = Vec::new();
            for class in types {
                let ctx = constants.ctx();
                let name = name_of(&ctx, class.raw());
                let output = (|| {
                    let (type_id, adapter_name) = hive_type(constants, class)?;
                    let library = input.library.element;
                    let adapter = Adapter::new(constants, self.config, library, class);
                    Ok::<_, anyhow::Error>(adapter.generate(type_id, adapter_name, None)?.0)
                })();
                let output = output.with_context(|| format!("`{name}`"))?;
                let output = output.trim().to_owned();
                if !outputs.contains(&output) {
                    outputs.push(output);
                }
            }
            let code = outputs.join("\n\n");
            output::shared_part("TypeAdapterGenerator", &code, input.release).map(Some)
        })
    }
}

/// `AdaptersGenerator`.
struct Adapters {
    builder: BuilderConfig,
    config: Config,
}

impl Generator for Adapters {
    fn builder(&self) -> &BuilderConfig {
        &self.builder
    }

    fn kind(&self) -> Kind {
        Kind::Shared("hive_adapters_generator")
    }

    fn annotations(&self) -> &'static [&'static str] {
        &["GenerateAdapters("]
    }

    fn generate(&self, input: &Input<'_, '_>) -> Result<Option<String>> {
        let Some((code, _)) = adapters(input, self.config)? else {
            return Ok(None);
        };
        output::shared_part("AdaptersGenerator", &code, input.release).map(Some)
    }
}

/// The schema that `AdaptersGenerator` writes next to the library.
struct SchemaFile {
    builder: BuilderConfig,
    config: Config,
}

impl Generator for SchemaFile {
    fn builder(&self) -> &BuilderConfig {
        &self.builder
    }

    fn kind(&self) -> Kind {
        Kind::Library(".g.yaml")
    }

    fn annotations(&self) -> &'static [&'static str] {
        &["GenerateAdapters("]
    }

    fn may_have_output(&self, _file: &str, text: &str) -> bool {
        may_have(text, &["GenerateAdapters"])
    }

    fn generate(&self, input: &Input<'_, '_>) -> Result<Option<String>> {
        Ok(adapters(input, self.config)?.map(|(_, schema)| schema.write()))
    }
}

/// Whether the library can have one of [annotations]: by name, or as a constant
/// with another name.
fn may_have(text: &str, annotations: &[&str]) -> bool {
    annotations.iter().any(|a| text.contains(a)) || text.contains(".g.dart") && text.contains('@')
}

fn check_language(input: &Input<'_, '_>) -> Result<()> {
    if input.language_override().is_some_and(|v| v < (2, 12)) {
        bail!("a library without null safety is not supported");
    }
    Ok(())
}

fn name_of<'a>(ctx: &Ctx<'a>, element: ElementId) -> &'a str {
    ctx.element_name(element).unwrap_or_default()
}

/// Whether [class] is the class [name] of hive_ce.
fn is_own(ctx: &Ctx<'_>, class: EId<InterfaceElement>, name: &str) -> bool {
    let library = ctx.element_data(class.raw()).and_then(|d| d.library);
    name_of(ctx, class.raw()) == name
        && library.is_some_and(|l| dump::library_uri(ctx, l).starts_with("package:hive_ce/"))
}

/// `TypeChecker.isAssignableFrom`.
fn is_a(ctx: &Ctx<'_>, class: EId<InterfaceElement>, name: &str) -> bool {
    is_own(ctx, class, name)
        || all_supertypes(ctx, class)
            .iter()
            .any(|&s| is_own(ctx, s, name))
}

/// The elements with `@HiveType`. Fails when something else than a class or an
/// enum has it.
fn hive_types(
    ctx: &Ctx<'_>,
    library: EId<LibraryElement>,
    config: Config,
) -> Result<Vec<EId<InterfaceElement>>> {
    const MESSAGE: &str = "Only classes or enums are allowed to be annotated with @HiveType.";
    let is_type = |c: EId<InterfaceElement>| is_a(ctx, c, "HiveType");
    let mut out = Vec::new();
    for element in top_level_elements(ctx, library) {
        let annotations = metadata(ctx, element);
        let mut classes = annotations.iter().filter_map(|a| annotation_class(ctx, a));
        if !classes.any(is_type) {
            continue;
        }
        ensure!(matches!(element.tag(), Tag::Class | Tag::Enum), MESSAGE);
        out.push(element.cast::<InterfaceElement>().context(MESSAGE)?);
    }
    let mut others = other_annotation_classes(ctx, library).into_iter();
    ensure!(!others.any(is_type), MESSAGE);
    if !config.is_source_gen_3 {
        out.sort_by_key(|e| unit_of(ctx, library, e.raw()));
    }
    Ok(out)
}

/// `readTypeId` and `readAdapterName` for the annotation of [class].
fn hive_type(
    constants: &Constants<'_>,
    class: EId<InterfaceElement>,
) -> Result<(i64, Option<String>)> {
    let ctx = &constants.ctx();
    let annotations = constants.annotations(class.raw())?;
    let mut annotations = annotations.iter();
    let is_type = |a: &&Value| class_of(ctx, a).is_some_and(|c| is_a(ctx, c, "HiveType"));
    let annotation = annotations.find(is_type);
    let annotation = annotation.context("@HiveType has no value")?;
    let type_id = peek(annotation, "typeId").and_then(Value::to_int_value);
    Ok((
        type_id.context("You have to provide a non-null typeId.")?,
        peek_string(annotation, "adapterName")?,
    ))
}

/// `generateAdapterName`.
fn adapter_name(name: &str) -> String {
    let name = name.chars().filter(char::is_ascii_alphanumeric);
    name.chain("Adapter".chars()).collect()
}

/// `RevivedAdapterSpec`.
struct Spec {
    class: EId<InterfaceElement>,
    /// `getDisplayString()` of the type, which older versions look for.
    display: String,
    ignored: Vec<String>,
}

/// `RevivedGenerateAdapters`.
struct GenerateAdapters<'a> {
    specs: Vec<Spec>,
    first_type_id: i64,
    reserved: Vec<i64>,
    converters: Vec<(Value, Option<Source<'a>>)>,
}

impl<'a> GenerateAdapters<'a> {
    fn read(
        ctx: &Ctx<'_>,
        value: &Value,
        source: &Source<'a>,
        version: Version,
    ) -> Result<GenerateAdapters<'a>> {
        let list = |name| {
            let list = peek(value, name).and_then(Value::to_list_value);
            list.with_context(|| format!("@GenerateAdapters without `{name}`"))
        };
        let set = |value: &Value, name| {
            let set = peek(value, name).and_then(Value::to_set_value);
            let set = set.with_context(|| format!("no `{name}`: hive_ce is too old"))?;
            Ok::<Vec<Value>, anyhow::Error>(set.iter().cloned().collect())
        };
        let mut specs = Vec::new();
        for spec in list("specs")? {
            let &[ty] = ctx.type_arguments(spec.ty) else {
                bail!("an AdapterSpec needs one type");
            };
            let class = interface_of(ctx, ty).filter(|_| !is_unknown(ctx, ty));
            let class = class.context("AdapterSpec needs a class or an enum")?;
            let ignored = if version >= Version::V1_10_0 {
                let names = set(spec, "ignoredFields")?;
                let names = names.iter().filter_map(Value::to_string_value);
                names.map(str::to_owned).collect()
            } else {
                Vec::new()
            };
            specs.push(Spec {
                class,
                display: drr_core::element::display(ctx, ty),
                ignored,
            });
        }
        let reserved = if version >= Version::V1_9_2 {
            let ids = set(value, "reservedTypeIds")?;
            ids.iter().filter_map(Value::to_int_value).collect()
        } else {
            Vec::new()
        };
        let mut converters = Vec::new();
        if version >= Version::V1_13_0 {
            let values = list("converters")?;
            let arguments = source.arguments().unwrap_or_default().into_iter();
            let mut named = arguments.filter(|a| a.0.as_deref() == Some("converters"));
            let sources = named.next().and_then(|a| a.1.list_values());
            let mut sources = sources.filter(|s| s.len() == values.len());
            for (i, value) in values.iter().enumerate() {
                let source = sources.as_mut().map(|s| s[i].clone());
                converters.push((value.clone(), source));
            }
        }
        let first_type_id = peek(value, "firstTypeId").and_then(Value::to_int_value);
        Ok(GenerateAdapters {
            specs,
            first_type_id: first_type_id.context("@GenerateAdapters without `firstTypeId`")?,
            reserved,
            converters,
        })
    }
}

fn is_unknown(ctx: &Ctx<'_>, ty: TypeId) -> bool {
    drr_core::element::is_dynamic(ctx, ty)
}

/// Runs [f] with the only `@GenerateAdapters` of the library, on a declaration, the
/// library or a directive. `None` without one.
fn with_annotation<T>(
    input: &Input<'_, '_>,
    f: impl for<'c> Fn(&Constants<'c>, &Value, &Source<'c>) -> Result<T>,
) -> Result<Option<T>> {
    let is_wanted = |ctx: &Ctx<'_>, value: &Value| {
        class_of(ctx, value).is_some_and(|c| is_a(ctx, c, "GenerateAdapters"))
    };
    let mut out: Vec<T> = Vec::new();
    // The name of a constant can be any.
    let of_directives = input.session.with_directive_annotations(
        input.library,
        true,
        |_| true,
        |constants, all| {
            let mut found = Vec::new();
            for (value, source) in all {
                let Some(value) = value else {
                    bail!("cannot evaluate an annotation of a directive");
                };
                if is_wanted(&constants.ctx(), &value) {
                    found.push(f(constants, &value, &source)?);
                }
            }
            Ok(found)
        },
    );
    out.extend(of_directives.transpose()?.into_iter().flatten());
    let ctx = input.ctx;
    let library = input.library.element;
    let data = ctx.get(library);
    let accessors = (data.getters.iter().map(|e| e.raw()))
        .chain(data.setters.iter().map(|e| e.raw()))
        .filter(|&e| !dump::is_origin_variable(ctx, e));
    let elements = std::iter::once(library.raw()).chain(accessors);
    for element in elements.chain(top_level_elements(ctx, library)) {
        let annotations = metadata(ctx, element);
        let mut classes = annotations.iter().filter_map(|a| annotation_class(ctx, a));
        if !classes.any(|c| is_a(ctx, c, "GenerateAdapters")) {
            continue;
        }
        input.with_constants(|constants| {
            let values = constants.annotations(element)?.into_iter();
            for (value, source) in values.zip(constants.annotation_sources(element)) {
                if is_wanted(&constants.ctx(), &value) {
                    out.push(f(constants, &value, &source)?);
                }
            }
            Ok::<_, anyhow::Error>(())
        })?;
    }
    ensure!(
        out.len() < 2,
        "Multiple GenerateAdapters annotations found in file"
    );
    Ok(out.pop())
}

/// `AdaptersGenerator._generate`: the code before formatting, and the schema.
fn adapters(input: &Input<'_, '_>, config: Config) -> Result<Option<(String, Schema)>> {
    check_language(input)?;
    with_annotation(input, |constants, value, source| {
        // The present schema.
        input.reads_more();
        let ctx = &constants.ctx();
        let annotation = GenerateAdapters::read(ctx, value, source, config.version)?;
        let path = drr_core::package::to_os(&input.library.path).with_extension("g.yaml");
        let schema = match std::fs::read_to_string(&path) {
            Ok(text) => Schema::parse(&text).with_context(|| format!("{}", path.display()))?,
            Err(_) if !path.exists() => Schema {
                next_type_id: annotation.first_type_id,
                types: Vec::new(),
            },
            Err(e) => return Err(e).with_context(|| format!("{}", path.display())),
        };
        schema.check()?;

        let element_name = |spec: &Spec| name_of(ctx, spec.class.raw()).to_owned();
        // Until 1.11.3, a generic type counts as new here.
        let known = |spec: &Spec| {
            let name = if config.version >= Version::V1_12_0 {
                element_name(spec)
            } else {
                spec.display.clone()
            };
            schema.get(&name).map(|t| t.type_id)
        };
        let (mut specs, new): (Vec<&Spec>, Vec<&Spec>) =
            annotation.specs.iter().partition(|s| known(s).is_some());
        specs.sort_by_key(|s| known(s));
        specs.extend(new);

        let mut type_id = schema.next_type_id - 1;
        let mut code = String::new();
        let mut types: Vec<(String, TypeSchema)> = Vec::new();
        for spec in specs {
            let key = if config.version >= Version::V1_9_2 {
                element_name(spec)
            } else {
                spec.display.clone()
            };
            let old = schema.get(&key).cloned().unwrap_or_else(|| {
                type_id += 1;
                while annotation.reserved.contains(&type_id) {
                    type_id += 1;
                }
                TypeSchema {
                    type_id,
                    ..TypeSchema::default()
                }
            });
            let mut adapter = Adapter::new(constants, config, input.library.element, spec.class);
            adapter.ignored = &spec.ignored;
            adapter.converters = &annotation.converters;
            let (content, new) = adapter
                .generate(old.type_id, None, Some(&old))
                .with_context(|| format!("`{key}`"))?;
            code.push_str(&content);
            match types.iter_mut().find(|t| t.0 == key) {
                Some(entry) => entry.1 = new,
                None => types.push((key, new)),
            }
        }
        let schema = Schema {
            next_type_id: type_id + 1,
            types,
        };
        Ok((code, schema))
    })
}
