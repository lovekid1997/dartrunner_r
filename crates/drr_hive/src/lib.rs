//! Port of hive_generator 2.0.0 and 2.0.1: `lib/src/type_adapter_generator.dart`,
//! `class_builder.dart` and `enum_builder.dart`.

mod class;
pub mod constant;

use anyhow::{Context, Result, bail, ensure};
use dartr_element::{Ctx, EId, ElementId, InterfaceElement, LibraryElement, Tag, TypeId};
use dartr_link::dump;
use dartr_resolver::element_metadata::AnnotationRef;
use dartr_typesystem::TypeExt;
use drr_core::constants::{Constants, Source, Value, class_of, is_instance, peek, peek_string};
use drr_core::element::{
    accessors, all_supertypes, annotation_class, interface_of, is_named, look_up_accessor,
    metadata, other_annotation_classes, top_level_elements, unit_of,
};
use drr_core::generator::{Generator, Input, Kind};
use drr_core::output;
use drr_core::package::{BuilderConfig, Package};

/// The versions of `package:hive_generator`. They have one behavior.
pub const VERSIONS: &[(&str, ())] = &[("2.0.0", ()), ("2.0.1", ())];

/// All of hive is one library.
const HIVE: &str = "package:hive/hive.dart";

/// The generator, when [package] uses hive_generator.
pub fn load(package: &Package) -> Result<Option<Box<dyn Generator>>> {
    let name = "hive_generator";
    if package.locked_version(name).is_none() {
        return Ok(None);
    }
    package.require_version(name, VERSIONS)?;
    // The original ignores all options.
    let builder = package.builder_config(name, name)?;
    Ok(Some(Box::new(HiveGenerator { builder })))
}

struct HiveGenerator {
    builder: BuilderConfig,
}

impl Generator for HiveGenerator {
    fn builder(&self) -> &BuilderConfig {
        &self.builder
    }

    fn kind(&self) -> Kind {
        Kind::Shared("hive_generator")
    }

    fn annotations(&self) -> &'static [&'static str] {
        &["HiveType("]
    }

    fn generate(&self, input: &Input<'_, '_>) -> Result<Option<String>> {
        if input.language_override().is_some_and(|v| v < (2, 12)) {
            bail!("a library without null safety is not supported");
        }
        let library = input.library.element;
        let elements = annotated(input.ctx, library)?;
        if elements.is_empty() {
            return Ok(None);
        }
        input.with_constants(|constants| {
            let mut outputs: Vec<String> = Vec::new();
            for element in elements {
                let ctx = constants.ctx();
                let name = ctx.element_name(element.raw()).unwrap_or_default();
                let adapter = Adapter {
                    constants,
                    ctx,
                    library,
                    element,
                    name,
                };
                let output = adapter
                    .generate()
                    .with_context(|| format!("`{name}`"))?
                    .trim()
                    .to_owned();
                if !outputs.contains(&output) {
                    outputs.push(output);
                }
            }
            let code = outputs.join("\n\n");
            output::shared_part("TypeAdapterGenerator", &code, input.release).map(Some)
        })
    }
}

/// The elements with `@HiveType`, in the order of `LibraryReader.annotatedWith`:
/// file by file, classes before enums. Fails when something else has it.
fn annotated(ctx: &Ctx<'_>, library: EId<LibraryElement>) -> Result<Vec<EId<InterfaceElement>>> {
    const MESSAGE: &str = "Only classes or enums are allowed to be annotated with @HiveType.";
    let is_type = |c: EId<InterfaceElement>| {
        is_named(ctx, c.raw(), HIVE, "HiveType")
            || (all_supertypes(ctx, c).iter()).any(|s| is_named(ctx, s.raw(), HIVE, "HiveType"))
    };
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
    out.sort_by_key(|e| unit_of(ctx, library, e.raw()));
    Ok(out)
}

/// `AdapterField`.
struct Field<'a> {
    index: i64,
    name: String,
    ty: TypeId,
    /// `None` for null.
    default: Option<(Value, Option<Source<'a>>)>,
}

/// One annotated class or enum.
struct Adapter<'c, 'a> {
    constants: &'c Constants<'a>,
    ctx: Ctx<'c>,
    library: EId<LibraryElement>,
    element: EId<InterfaceElement>,
    name: &'c str,
}

impl<'a> Adapter<'_, 'a> {
    /// `generateForAnnotatedElement`.
    fn generate(&self) -> Result<String> {
        let (getters, setters) = self.fields()?;
        verify_indices(&getters)?;
        verify_indices(&setters)?;
        let annotations = self.constants.annotations(self.element.raw())?;
        let annotation = (annotations.iter())
            .find(|a| is_instance(&self.ctx, a, HIVE, "HiveType"))
            .context("@HiveType has no value")?;
        let type_id = peek(annotation, "typeId").and_then(Value::to_int_value);
        let type_id = type_id.context("You have to provide a non-null typeId.")?;
        let adapter = match peek_string(annotation, "adapterName")? {
            Some(name) => name,
            None => adapter_name(self.name),
        };
        let (read, write) = if self.element.raw().tag() == Tag::Enum {
            (self.read_enum(&getters)?, self.write_enum(&getters))
        } else {
            (self.read(&getters, setters)?, self.write(&getters))
        };
        let name = self.name;
        Ok(format!(
            "
    class {adapter} extends TypeAdapter<{name}> {{
      @override
      final int typeId = {type_id};

      @override
      {name} read(BinaryReader reader) {{
        {read}
      }}

      @override
      void write(BinaryWriter writer, {name} obj) {{
        {write}
      }}

      @override
      int get hashCode => typeId.hashCode;

      @override
      bool operator ==(Object other) =>
          identical(this, other) ||
          other is {adapter} &&
              runtimeType == other.runtimeType &&
              typeId == other.typeId;
    }}
    "
        ))
    }

    /// `getAccessors`: the fields with a getter, and those with a setter.
    fn fields(&self) -> Result<(Vec<Field<'a>>, Vec<Field<'a>>)> {
        let ctx = &self.ctx;
        let mut names: Vec<&str> = Vec::new();
        let supertypes = ctx.element_all_supertypes(self.element).iter();
        let supertypes = supertypes.filter_map(|&t| interface_of(ctx, t));
        for class in std::iter::once(self.element).chain(supertypes) {
            for accessor in accessors(ctx, class) {
                let name = ctx.element_name(accessor).unwrap_or_default();
                if !names.contains(&name) {
                    names.push(name);
                }
            }
        }
        let (mut getters, mut setters) = (Vec::new(), Vec::new());
        for name in names {
            for (tag, fields) in [(Tag::Getter, &mut getters), (Tag::Setter, &mut setters)] {
                if let Some(accessor) = look_up_accessor(ctx, self.element, name, tag, self.library)
                {
                    fields.extend(self.field(accessor)?);
                }
            }
        }
        Ok((getters, setters))
    }

    /// The field of [accessor], when one of them has `@HiveField`.
    fn field(&self, accessor: ElementId) -> Result<Option<Field<'a>>> {
        let ctx = &self.ctx;
        let id = accessor.cast().context("not an accessor")?;
        let variable = ctx.property_accessor(id).variable.get();
        let variable = variable.context("an accessor without a field")?;
        let found = match self.hive_field(variable.raw())? {
            None => self.hive_field(accessor)?,
            found => found,
        };
        Ok(found.map(|(index, default)| Field {
            index,
            name: (ctx.element_name(variable.raw()).unwrap_or_default()).to_owned(),
            ty: dump::variable_type(ctx, variable),
            default,
        }))
    }

    /// `getHiveFieldAnn`: the index and the default value.
    #[allow(clippy::type_complexity)]
    fn hive_field(
        &self,
        element: ElementId,
    ) -> Result<Option<(i64, Option<(Value, Option<Source<'a>>)>)>> {
        let ctx = &self.ctx;
        let is_field = |c: EId<InterfaceElement>| is_named(ctx, c.raw(), HIVE, "HiveField");
        let annotations = metadata(ctx, element);
        // The name of a constant of the class itself has no element here, but
        // its value is known.
        let may_be_field = |a: &AnnotationRef<'_>| annotation_class(ctx, a).is_none_or(is_field);
        if !annotations.iter().any(may_be_field) {
            return Ok(None);
        }
        let values = self.constants.annotations(element)?;
        let sources = self.constants.annotation_sources(element);
        let mut pairs = values.into_iter().zip(sources);
        let found = pairs.find(|(v, _)| class_of(ctx, v).is_some_and(is_field));
        let Some((value, source)) = found else {
            return Ok(None);
        };
        let index = peek(&value, "index").and_then(Value::to_int_value);
        let default = peek(&value, "defaultValue").map(|value| {
            let arguments = source.arguments().unwrap_or_default().into_iter();
            let mut named = arguments.filter(|a| a.0.as_deref() == Some("defaultValue"));
            (value.clone(), named.next().map(|a| a.1))
        });
        Ok(Some((
            index.context("@HiveField without an index")?,
            default,
        )))
    }

    /// `EnumBuilder.buildRead`.
    fn read_enum(&self, fields: &[Field<'_>]) -> Result<String> {
        let name = self.name;
        let first = fields.first();
        let first = first.with_context(|| format!("{name} does not have any enum value."))?;
        let mut code = "switch (reader.readByte()) {\n".to_owned();
        for field in fields {
            code.push_str(&format!(
                "        case {}:\n          return {name}.{};\n",
                field.index, field.name
            ));
        }
        let is_default = |f: &&Field<'_>| {
            let value = f.default.as_ref().and_then(|d| d.0.to_bool_value());
            value == Some(true)
        };
        let default = fields.iter().find(is_default).unwrap_or(first);
        code.push_str(&format!(
            "      default:\n        return {name}.{};\n      }}\n",
            default.name
        ));
        Ok(code)
    }

    /// `EnumBuilder.buildWrite`.
    fn write_enum(&self, fields: &[Field<'_>]) -> String {
        let mut code = "switch (obj) {\n".to_owned();
        for field in fields {
            code.push_str(&format!(
                "        case {}.{}:\n          writer.writeByte({});\n          break;\n",
                self.name, field.name, field.index
            ));
        }
        code.push_str("}\n");
        code
    }
}

/// `verifyFieldIndices`.
fn verify_indices(fields: &[Field<'_>]) -> Result<()> {
    for (i, field) in fields.iter().enumerate() {
        ensure!(
            (0..=255).contains(&field.index),
            "Field numbers can only be in the range 0-255."
        );
        if let Some(other) = fields[i + 1..].iter().find(|f| f.index == field.index) {
            bail!(
                "Duplicate field number: {}. Fields \"{}\" and \"{}\" have the same number.",
                field.index,
                field.name,
                other.name
            );
        }
    }
    Ok(())
}

/// `generateName`.
fn adapter_name(name: &str) -> String {
    let name = name.chars().filter(char::is_ascii_alphanumeric);
    name.chain("Adapter".chars()).collect()
}
