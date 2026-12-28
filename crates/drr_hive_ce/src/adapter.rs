//! `lib/src/generator/type_adapter_generator.dart` and
//! `lib/src/adapter_builder/enum_adapter_builder.dart`.

use anyhow::{Context, Result, bail, ensure};
use dartr_element::{
    ConstructorElement, Ctx, EId, ElementId, InterfaceElement, LibraryElement, Tag, TypeId,
};
use dartr_link::dump;
use dartr_resolver::element_metadata::AnnotationRef;
use dartr_typesystem::TypeExt;
use drr_core::constants::{Constants, Source, Value, class_of, peek};
use drr_core::element::{
    accessors, annotation_class, default_value_source, interface_of, is_dart_core, is_named,
    look_up_accessor, metadata,
};
use drr_hive::constant::Writer;

use crate::schema::TypeSchema;
use crate::{Config, Version, adapter_name, is_own, name_of};

const FREEZED: &str = "package:freezed_annotation/freezed_annotation.dart";

/// `AdapterField`.
#[derive(Clone)]
pub struct Field {
    pub index: i64,
    pub name: String,
    pub ty: TypeId,
    /// The default value of the annotation, unless it is null, and its code.
    annotated: Option<(Value, Result<String, String>)>,
    /// The code of the default value of the parameter.
    parameter: Option<String>,
}

impl Field {
    pub fn default(&self) -> Result<Option<String>> {
        match &self.annotated {
            Some((_, Ok(code))) => Ok(Some(code.clone())),
            Some((_, Err(message))) => bail!("Error with `@HiveField`: {message}"),
            None => Ok(self.parameter.clone()),
        }
    }
}

/// One class or enum to generate for.
pub struct Adapter<'c, 'a> {
    pub constants: &'c Constants<'a>,
    pub ctx: Ctx<'c>,
    pub config: Config,
    /// The library with the annotation.
    pub library: EId<LibraryElement>,
    pub class: EId<InterfaceElement>,
    pub name: &'c str,
    pub ignored: &'c [String],
    pub converters: &'c [(Value, Option<Source<'a>>)],
}

impl<'c, 'a> Adapter<'c, 'a> {
    pub fn new(
        constants: &'c Constants<'a>,
        config: Config,
        library: EId<LibraryElement>,
        class: EId<InterfaceElement>,
    ) -> Adapter<'c, 'a> {
        let ctx = constants.ctx();
        Adapter {
            constants,
            ctx,
            config,
            library,
            class,
            name: name_of(&ctx, class.raw()),
            ignored: &[],
            converters: &[],
        }
    }

    pub fn writer(&self) -> Writer<'c, 'a> {
        Writer {
            constants: self.constants,
            in_order_of_call: self.config.in_order_of_call,
            all_units: self.config.is_source_gen_3,
        }
    }

    fn is_enum(&self) -> bool {
        self.class.raw().tag() == Tag::Enum
    }

    /// `generateTypeAdapter`: the code, and the new schema of the type.
    pub fn generate(
        &self,
        type_id: i64,
        adapter: Option<String>,
        schema: Option<&TypeSchema>,
    ) -> Result<(String, TypeSchema)> {
        ensure!(
            matches!(self.class.raw().tag(), Tag::Class | Tag::Enum),
            "Only classes or enums are allowed to be annotated with @HiveType."
        );
        let (getters, setters, new) = self.fields(type_id, schema)?;
        verify_indices(&getters)?;
        verify_indices(&setters)?;
        let adapter = adapter.unwrap_or_else(|| adapter_name(self.name));
        let (read, write) = if self.is_enum() {
            (self.read_enum(&getters)?, self.write_enum(&getters))
        } else {
            (self.read(&getters, setters)?, self.write(&getters)?)
        };
        let name = self.name;
        let int = if self.config.version < Version::V1_9_2 {
            "int "
        } else {
            ""
        };
        let code = format!(
            "
    class {adapter} extends TypeAdapter<{name}> {{
      @override
      final {int}typeId = {type_id};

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
        );
        Ok((code, new))
    }

    /// `getConstructor`.
    pub fn constructor(&self) -> Result<EId<ConstructorElement>> {
        let mut all = self.ctx.interface(self.class).constructors.iter();
        let is_unnamed = |c: &&EId<ConstructorElement>| {
            matches!(self.ctx.element_name(c.raw()), None | Some("" | "new"))
        };
        let found = all.find(is_unnamed).copied();
        found.context("Provide an unnamed constructor.")
    }

    /// The accessors of [class], in the order of the locked analyzer.
    fn accessors(&self, class: EId<InterfaceElement>) -> Vec<ElementId> {
        let data = self.ctx.interface(class);
        if self.config.is_analyzer_8 {
            let getters = data.getters.iter().map(|e| e.raw());
            return getters
                .chain(data.setters.iter().map(|e| e.raw()))
                .collect();
        }
        let mut out = accessors(&self.ctx, class);
        if self.config.getters_first {
            out.sort_by_key(|e| e.tag() == Tag::Setter);
        }
        out
    }

    /// `_getAllAccessorNames`.
    fn accessor_names(&self) -> Result<Vec<&'c str>> {
        let ctx = &self.ctx;
        let parameters = &ctx.get(self.constructor()?).formal_params;
        let parameters: Vec<&str> = parameters.iter().map(|p| name_of(ctx, p.raw())).collect();
        let mut names = Vec::new();
        let supertypes = ctx.element_all_supertypes(self.class).iter();
        let supertypes = supertypes.filter_map(|&t| interface_of(ctx, t));
        for class in std::iter::once(self.class).chain(supertypes) {
            if is_dart_core(ctx, class, "Object") {
                continue;
            }
            for accessor in self.accessors(class) {
                let name = name_of(ctx, accessor);
                let variable = ctx
                    .property_accessor(accessor.cast().context("not an accessor")?)
                    .variable
                    .get();
                let variable = variable.context("an accessor without a field")?;
                let is_getter = accessor.tag() == Tag::Getter;
                let is_static = dump::is_static(ctx, accessor);
                let is_field = if self.is_enum() {
                    let ty = interface_of(ctx, dump::variable_type(ctx, variable));
                    is_getter && is_static && ty.is_some_and(|c| c.raw().tag() == Tag::Enum)
                } else {
                    let has_setter = ctx.property_inducing(variable).setter.is_some();
                    !is_static && (!is_getter || has_setter || parameters.contains(&name))
                };
                if is_field && !names.contains(&name) {
                    names.push(name);
                }
            }
        }
        Ok(names)
    }

    /// The code of the default value of each parameter.
    fn parameter_defaults(&self) -> Result<Vec<(&'c str, Option<String>)>> {
        let ctx = &self.ctx;
        let mut out = Vec::new();
        for &parameter in &ctx.get(self.constructor()?).formal_params {
            let name = name_of(ctx, parameter.raw());
            let is_default = |c| is_named(ctx, c, FREEZED, "Default");
            let freezed = if self.config.version >= Version::V1_9_2 {
                self.annotation(parameter.raw(), &|c| is_default(c.raw()))?
            } else {
                None
            };
            let code = match freezed {
                Some((value, source)) => {
                    let default = value.get_field("defaultValue");
                    let default = default.context("@Default without a value")?;
                    let arguments = source.arguments().unwrap_or_default();
                    let source = arguments.first().map(|a| &a.1);
                    Some(self.writer().constant(default, source)?)
                }
                None => default_value_source(ctx, parameter, self.config.writes)?,
            };
            out.push((name, code));
        }
        Ok(out)
    }

    /// The first annotation of [element] whose class [is_wanted], with its code.
    fn annotation(
        &self,
        element: ElementId,
        is_wanted: &dyn Fn(EId<InterfaceElement>) -> bool,
    ) -> Result<Option<(Value, Source<'a>)>> {
        let ctx = &self.ctx;
        // The name of a constant of the class itself has no element here, but
        // its value is known.
        let may_be = |a: &AnnotationRef<'_>| annotation_class(ctx, a).is_none_or(is_wanted);
        if !metadata(ctx, element).iter().any(may_be) {
            return Ok(None);
        }
        let values = self.constants.annotations(element)?;
        let sources = self.constants.annotation_sources(element);
        let mut pairs = values.into_iter().zip(sources);
        Ok(pairs.find(|(v, _)| class_of(ctx, v).is_some_and(is_wanted)))
    }

    /// `getAccessors`: the fields with a getter, those with a setter, and the new
    /// schema.
    fn fields(
        &self,
        type_id: i64,
        schema: Option<&TypeSchema>,
    ) -> Result<(Vec<Field>, Vec<Field>, TypeSchema)> {
        let ctx = &self.ctx;
        let defaults = self.parameter_defaults()?;
        let mut new = TypeSchema {
            type_id,
            next_index: schema.map_or(0, |s| s.next_index),
            fields: Vec::new(),
        };
        let (mut getters, mut setters) = (Vec::new(), Vec::new());
        for name in self.accessor_names()? {
            for (tag, fields) in [(Tag::Getter, &mut getters), (Tag::Setter, &mut setters)] {
                let found = look_up_accessor(ctx, self.class, name, tag, self.library);
                let Some(accessor) = found else {
                    continue;
                };
                let id = accessor.cast().context("not an accessor")?;
                let variable = ctx.property_accessor(id).variable.get();
                let variable = variable.context("an accessor without a field")?;
                let name = name_of(ctx, variable.raw());
                if self.ignored.iter().any(|i| i == name) {
                    continue;
                }
                let is_field = |c| is_own(ctx, c, "HiveField");
                let annotation = match self.annotation(variable.raw(), &is_field)? {
                    None => self.annotation(accessor, &is_field)?,
                    found => found,
                };
                let index = match (schema, &annotation) {
                    (Some(schema), _) => {
                        let known = schema.index(name).or_else(|| new.index(name));
                        known.unwrap_or_else(|| {
                            new.next_index += 1;
                            new.next_index - 1
                        })
                    }
                    (None, Some((value, _))) => {
                        let index = peek(value, "index").and_then(Value::to_int_value);
                        let index = index.context("HiveField index is null.")?;
                        new.next_index = new.next_index.max(index + 1);
                        index
                    }
                    (None, None) => continue,
                };
                match new.fields.iter_mut().find(|f| f.0 == name) {
                    Some(field) => field.1 = index,
                    None => new.fields.push((name.to_owned(), index)),
                }
                let annotated = annotation.and_then(|(value, source)| {
                    let value = peek(&value, "defaultValue")?.clone();
                    let arguments = source.arguments().unwrap_or_default();
                    let mut arguments = arguments.iter();
                    let source = arguments.find(|a| a.0.as_deref() == Some("defaultValue"));
                    let code = self.writer().constant(&value, source.map(|a| &a.1));
                    Some((value, code.map_err(|e| format!("{e:#}"))))
                });
                fields.push(Field {
                    index,
                    name: name.to_owned(),
                    ty: dump::variable_type(ctx, variable),
                    annotated,
                    parameter: (defaults.iter().rfind(|d| d.0 == name)).and_then(|d| d.1.clone()),
                });
            }
        }
        getters.sort_by_key(|f| f.index);
        setters.sort_by_key(|f| f.index);
        new.fields.sort_by_key(|f| f.1);
        Ok((getters, setters, new))
    }

    /// `EnumAdapterBuilder.buildRead`.
    fn read_enum(&self, fields: &[Field]) -> Result<String> {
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
        let is_default = |f: &&Field| {
            let value = f.annotated.as_ref().and_then(|d| d.0.to_bool_value());
            value == Some(true)
        };
        let default = fields.iter().find(is_default).unwrap_or(first);
        code.push_str(&format!(
            "      default:\n        return {name}.{};\n      }}\n",
            default.name
        ));
        Ok(code)
    }

    /// `EnumAdapterBuilder.buildWrite`.
    fn write_enum(&self, fields: &[Field]) -> String {
        let mut code = "switch (obj) {\n".to_owned();
        for field in fields {
            code.push_str(&format!(
                "        case {}.{}:\n          writer.writeByte({});\n",
                self.name, field.name, field.index
            ));
        }
        code.push_str("}\n");
        code
    }
}

/// `_verifyFieldIndices`.
fn verify_indices(fields: &[Field]) -> Result<()> {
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
