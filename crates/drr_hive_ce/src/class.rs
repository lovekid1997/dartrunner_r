//! `lib/src/adapter_builder/class_adapter_builder.dart`.

use anyhow::{Context, Result, bail};
use dartr_element::{
    Ctx, DirectiveUri, EId, ElementId, InterfaceElement, LibraryElement, LibraryImport,
    NamespaceCombinator, Nullability, TypeId,
};
use dartr_link::dump;
use dartr_typesystem::{TypeExt, TypeSystem};
use drr_core::constants::Source;
use drr_core::constants::Value;
use drr_core::element::{all_supertypes, display, exported, has_question, interface_of, is_named};

use crate::adapter::{Adapter, Field};
use crate::{Version, is_a, is_own, name_of};

const CORE: &str = "dart:core";

impl Adapter<'_, '_> {
    /// `buildRead`. [remaining]: the fields with a setter.
    pub fn read(&self, getters: &[Field], mut remaining: Vec<Field>) -> Result<String> {
        let ctx = &self.ctx;
        let name = self.name;
        let version = self.config.version;
        let is_switch = version >= Version::V1_12_2;
        let parameters = &ctx.get(self.constructor()?).formal_params;
        if !is_switch && parameters.is_empty() && remaining.is_empty() {
            let skip = if version >= Version::V1_9_2 {
                "reader.readByte();\n"
            } else {
                ""
            };
            return Ok(format!("{skip}return {name}();\n"));
        }
        let mut indices = Vec::new();
        let mut result = format!("return {name}(\n");
        for &parameter in parameters {
            let name = name_of(ctx, parameter.raw());
            let setter = remaining.iter().position(|f| f.name == name);
            let field = match setter.map(|i| remaining.remove(i)) {
                Some(field) => field,
                None => match getters.iter().find(|f| f.name == name) {
                    Some(field) => field.clone(),
                    None => continue,
                },
            };
            indices.push(field.index);
            if ctx.get(parameter).kind.is_named() {
                result.push_str(&format!("{name}: "));
            }
            let ty = dump::formal_parameter_type(ctx, parameter);
            let value = self.value(ty, &field);
            let value = value.with_context(|| format!("field `{name}`"))?;
            result.push_str(&format!("{value},\n"));
        }
        result.push_str(")\n");
        for field in &remaining {
            indices.push(field.index);
            let value = self.value(field.ty, field);
            let value = value.with_context(|| format!("field `{}`", field.name))?;
            result.push_str(&format!("..{} = {value}\n", field.name));
        }
        result.push_str(";\n");
        if !is_switch {
            return Ok(format!(
                "
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{{
      for (int i = 0; i < numOfFields; i++)
        reader.readByte(): reader.read(),
    }};
    {result}"
            ));
        }
        if indices.is_empty() {
            return Ok(format!(
                "
    final numOfFields = reader.readByte();
    for (var i = 0; i < numOfFields; i++) {{
      reader
        ..readByte()
        ..read();
    }}
    {result}"
            ));
        }
        indices.sort_unstable();
        indices.dedup();
        let variables: Vec<String> = indices.iter().map(|i| format!("field{i}")).collect();
        let cases = indices
            .iter()
            .map(|i| format!("case {i}: field{i} = reader.read();"));
        Ok(format!(
            "
    final numOfFields = reader.readByte();
    dynamic {};
    for (var i = 0; i < numOfFields; i++) {{
      switch (reader.readByte()) {{
        {}
        default:
          reader.read();
      }}
    }}
    {result}",
            variables.join(", "),
            cases.collect::<Vec<_>>().join("\n")
        ))
    }

    /// `buildWrite`.
    pub fn write(&self, getters: &[Field]) -> Result<String> {
        if getters.is_empty() {
            return Ok("writer.writeByte(0);\n".to_owned());
        }
        let mut code = format!("writer\n..writeByte({})\n", getters.len());
        for field in getters {
            let value = format!("obj.{}", field.name);
            let converted = self.convert(field.ty, &value, false, &[]);
            let converted = converted.with_context(|| format!("field `{}`", field.name))?;
            code.push_str(&format!(
                "      ..writeByte({})\n      ..write({})\n",
                field.index,
                converted.unwrap_or(value)
            ));
        }
        code.push_str(";\n");
        Ok(code)
    }

    /// `_value`.
    fn value(&self, ty: TypeId, field: &Field) -> Result<String> {
        let variable = if self.config.version >= Version::V1_12_2 {
            format!("field{}", field.index)
        } else {
            format!("fields[{}]", field.index)
        };
        let value = match self.convert(ty, &variable, true, &[])? {
            Some(value) => value,
            None => self.cast(ty, &variable)?,
        };
        Ok(match field.default()? {
            Some(default) => format!("{variable} == null ? {default} : {value}"),
            None => value,
        })
    }

    /// `_convert`: `None` when no converter is for [ty].
    fn convert(
        &self,
        ty: TypeId,
        value: &str,
        is_read: bool,
        path: &[TypeId],
    ) -> Result<Option<String>> {
        if self.converters.is_empty() {
            return Ok(None);
        }
        let ctx = &self.ctx;
        let types = TypeSystem::new(*ctx);
        let plain = types.promote_to_non_null(ty);
        if path.iter().any(|&p| types.dart_eq(p, plain)) {
            bail!("Cyclic Hive converter dependency: {}.", display(ctx, plain));
        }
        let mut path = path.to_vec();
        let mut result = None;
        for (object, source) in self.converters {
            let converter = self.for_field(object, plain)?;
            let (field, stored) = self.converter_types(converter)?;
            if !types.dart_eq(field, plain) {
                continue;
            }
            if result.is_some() {
                bail!("Multiple Hive converters match {}.", display(ctx, ty));
            }
            let code = self.converter_code(object, source.as_ref(), converter)?;
            let is_nullable = !types.dart_eq(ty, plain);
            let input = if is_nullable { "v" } else { value };
            let source = if is_read {
                input.to_owned()
            } else {
                format!("{code}.toHive({input})")
            };
            path.push(plain);
            let mapped = self.map(stored, &source, is_read, &path)?;
            path.pop();
            let mut converted = match mapped {
                Some(mapped) if is_read => format!("{code}.fromHive({mapped})"),
                None if is_read => format!("{code}.fromHive({})", self.cast(stored, input)?),
                Some(mapped) => mapped,
                None => source,
            };
            if is_nullable {
                converted = format!("switch ({value}) {{ null => null, final v => {converted} }}");
            }
            result = Some(converted);
        }
        match result {
            Some(result) => Ok(Some(result)),
            None => self.map(ty, value, is_read, &path),
        }
    }

    fn converter_code(
        &self,
        object: &Value,
        source: Option<&Source<'_>>,
        converter: TypeId,
    ) -> Result<String> {
        let name = self.type_name(converter)?;
        let prefix = |class| self.prefix(class);
        let code = (self.writer()).constant_with(object, source, Some(&name), &prefix);
        code.context("a converter")
    }

    /// `hiveConverter.typeArguments`.
    fn converter_types(&self, converter: TypeId) -> Result<(TypeId, TypeId)> {
        let ctx = &self.ctx;
        let mut supertypes = ctx.all_supertypes(converter).into_iter();
        let found = supertypes
            .find(|&t| interface_of(ctx, t).is_some_and(|c| is_own(ctx, c, "HiveConverter")));
        match found.map(|t| ctx.type_arguments(t)) {
            Some(&[field, stored]) => Ok((field, stored)),
            _ => bail!("`{}` is not a converter", display(ctx, converter)),
        }
    }

    /// `forField`: field arguments, only for a converter registered at its bounds.
    fn for_field(&self, object: &Value, field: TypeId) -> Result<TypeId> {
        let ctx = &self.ctx;
        let ty = object.ty;
        let types = TypeSystem::new(*ctx);
        let arguments = ctx.type_arguments(ty);
        let class = interface_of(ctx, ty).context("a converter without a class")?;
        let Some(field_class) = interface_of(ctx, field) else {
            return Ok(ty);
        };
        if arguments.is_empty() || arguments.len() != ctx.type_arguments(field).len() {
            return Ok(ty);
        }
        let (target, _) = self.converter_types(ty)?;
        if interface_of(ctx, target) != Some(field_class) || !types.is_subtype_of(field, target) {
            return Ok(ty);
        }
        let bounds = types.instantiate_interface_to_bounds(class, Nullability::None);
        if !types.dart_eq(ty, bounds) {
            return Ok(ty);
        }
        let arguments = ctx.type_arguments(field).to_vec();
        Ok(ctx.instantiate_interface(class, &arguments, Nullability::None))
    }

    /// `_map`: only when an element of the collection needs a converter.
    fn map(
        &self,
        ty: TypeId,
        value: &str,
        is_read: bool,
        path: &[TypeId],
    ) -> Result<Option<String>> {
        let ctx = &self.ctx;
        let question = self.question(ty);
        let source = |kind: &str| {
            if is_read {
                format!("({value} as {kind}{question}){question}")
            } else {
                format!("{value}{question}")
            }
        };
        let child = |ty, name: &str| self.convert(ty, name, is_read, path);
        let plain = |ty, name: &str| {
            if is_read {
                self.cast(ty, name)
            } else {
                Ok(name.to_owned())
            }
        };
        if ctx.is_dart_core_map(ty) {
            let &[key, item] = ctx.type_arguments(ty) else {
                return Ok(None);
            };
            let (k, v) = (child(key, "k")?, child(item, "v")?);
            if k.is_none() && v.is_none() {
                return Ok(None);
            }
            let k = k.map_or_else(|| plain(key, "k"), Ok)?;
            let v = v.map_or_else(|| plain(item, "v"), Ok)?;
            return Ok(Some(format!(
                "{}.map((k, v) => MapEntry({k}, {v}))",
                source("Map")
            )));
        }
        let is_set = ctx.is_dart_core_set(ty);
        if is_set || ctx.is_dart_core_list(ty) || ctx.is_dart_core_iterable(ty) {
            let &[item] = ctx.type_arguments(ty) else {
                return Ok(None);
            };
            let Some(item) = child(item, "e")? else {
                return Ok(None);
            };
            let kind = if is_set { "Set" } else { "List" };
            return Ok(Some(format!(
                "{}.map((e) => {item}).to{kind}()",
                source(kind)
            )));
        }
        Ok(None)
    }

    /// `_cast`.
    fn cast(&self, ty: TypeId, variable: &str) -> Result<String> {
        let ctx = &self.ctx;
        let question = self.question(ty);
        let is_hive_list = interface_of(ctx, ty).is_some_and(|c| is_a(ctx, c, "HiveList"));
        // Until 1.8.1, only lists.
        let is_list = if self.config.version >= Version::V1_9_2 {
            self.is(ty, "Iterable")
        } else {
            self.is(ty, "List")
        };
        Ok(if is_hive_list {
            format!("({variable} as HiveList{question}){question}.castHiveList()")
        } else if self.is(ty, "Set") {
            format!("({variable} as Set{question}){}", self.cast_iterable(ty)?)
        } else if is_list && !self.is_bytes(ty) {
            format!("({variable} as List{question}){}", self.cast_iterable(ty)?)
        } else if self.is(ty, "Map") {
            format!("({variable} as Map{question}){}", self.cast_map(ty)?)
        } else if ctx.is_dart_core_int(ty) {
            format!("({variable} as num{question}){question}.toInt()")
        } else if ctx.is_dart_core_double(ty) {
            format!("({variable} as num{question}){question}.toDouble()")
        } else {
            format!("{variable} as {}", self.type_code(ty)?)
        })
    }

    /// `_castIterable`.
    fn cast_iterable(&self, ty: TypeId) -> Result<String> {
        let question = self.question(ty);
        let [argument, ..] = *self.ctx.type_arguments(ty) else {
            bail!("the original fails for a collection without type arguments");
        };
        if !self.is_collection(argument) || self.is_bytes(argument) {
            return Ok(format!("{question}.cast<{}>()", self.type_code(argument)?));
        }
        let end = if self.is(ty, "Set") {
            ".toSet()"
        } else {
            ".toList()"
        };
        let item = self.cast(argument, "e")?;
        Ok(format!("{question}.map((e) => {item}){end}"))
    }

    /// `_castMap`.
    fn cast_map(&self, ty: TypeId) -> Result<String> {
        let question = self.question(ty);
        let [key, value, ..] = *self.ctx.type_arguments(ty) else {
            bail!("the original fails for a map without two type arguments");
        };
        Ok(if self.is_collection(key) || self.is_collection(value) {
            format!(
                "{question}.map((dynamic k, dynamic v)=>MapEntry({},{}))",
                self.cast(key, "k")?,
                self.cast(value, "v")?
            )
        } else {
            let (key, value) = (self.type_code(key)?, self.type_code(value)?);
            format!("{question}.cast<{key}, {value}>()")
        })
    }

    fn question(&self, ty: TypeId) -> &'static str {
        if has_question(&self.ctx, ty) { "?" } else { "" }
    }

    /// `isMapOrIterable`.
    fn is_collection(&self, ty: TypeId) -> bool {
        self.is(ty, "Iterable") || self.is(ty, "Map")
    }

    fn is_bytes(&self, ty: TypeId) -> bool {
        let class = interface_of(&self.ctx, ty);
        class.is_some_and(|c| is_named(&self.ctx, c.raw(), "dart:typed_data", "Uint8List"))
    }

    /// `TypeChecker.isAssignableFromType` for a class of `dart:core`.
    fn is(&self, ty: TypeId, name: &str) -> bool {
        let ctx = &self.ctx;
        let is_wanted = |c: &EId<InterfaceElement>| is_named(ctx, c.raw(), CORE, name);
        interface_of(ctx, ty)
            .is_some_and(|c| is_wanted(&c) || all_supertypes(ctx, c).iter().any(is_wanted))
    }

    /// The code of a type: `_typeName` since 1.13.0, before
    /// `getPrefixedDisplayString`.
    fn type_code(&self, ty: TypeId) -> Result<String> {
        let ctx = &self.ctx;
        let text = display(ctx, ty);
        if text.contains("InvalidType") {
            bail!("the type is not resolved");
        }
        if self.config.version >= Version::V1_13_0 {
            return self.type_name(ty);
        }
        let Some(class) = interface_of(ctx, ty) else {
            return Ok(text);
        };
        let library_of = |e: ElementId| ctx.element_data(e).and_then(|d| d.library);
        let Some(library) = library_of(self.class.raw()) else {
            return Ok(text);
        };
        if library_of(class.raw()) == Some(library) {
            return Ok(text);
        }
        let fragments = dump::library_fragments(ctx, library);
        let imports = fragments
            .into_iter()
            .flat_map(|f| &ctx.fragment(f).library_imports);
        for import in imports {
            if imported(ctx, import, name_of(ctx, class.raw())) != Some(class.raw()) {
                continue;
            }
            let prefix = prefix_of(ctx, import);
            if self.config.version >= Version::V1_9_3 {
                return Ok(match prefix {
                    Some(prefix) => format!("{prefix}.{text}"),
                    None => text,
                });
            }
            // Without type arguments.
            let name = name_of(ctx, class.raw());
            let prefix = prefix.map(|p| format!("{p}.")).unwrap_or_default();
            return Ok(format!("{prefix}{name}{}", self.question(ty)));
        }
        Ok(text)
    }

    /// `_typeName`.
    fn type_name(&self, ty: TypeId) -> Result<String> {
        let ctx = &self.ctx;
        let Some(class) = interface_of(ctx, ty) else {
            return Ok(display(ctx, ty));
        };
        let mut out = format!("{}{}", self.prefix(class), name_of(ctx, class.raw()));
        let arguments = ctx.type_arguments(ty);
        if !arguments.is_empty() {
            let arguments = arguments.iter().map(|&a| self.type_name(a));
            let arguments = arguments.collect::<Result<Vec<_>>>()?;
            out.push_str(&format!("<{}>", arguments.join(", ")));
        }
        out.push_str(self.question(ty));
        Ok(out)
    }

    /// `_prefix`: in the scope of the first file of the library with the
    /// annotation.
    fn prefix(&self, class: EId<InterfaceElement>) -> String {
        let ctx = &self.ctx;
        let name = name_of(ctx, class.raw());
        let data = ctx.get(self.library);
        let declared = (data.classes.iter().map(|e| e.raw()))
            .chain(data.enums.iter().map(|e| e.raw()))
            .chain(data.mixins.iter().map(|e| e.raw()))
            .chain(data.extension_types.iter().map(|e| e.raw()))
            .chain(data.extensions.iter().map(|e| e.raw()))
            .chain(data.type_aliases.iter().map(|e| e.raw()))
            .chain(data.top_level_functions.iter().map(|e| e.raw()))
            .chain(data.getters.iter().map(|e| e.raw()))
            .find(|&e| name_of(ctx, e) == name);
        let imports = &ctx.fragment(data.first_fragment()).library_imports;
        let found = declared.or_else(|| in_scope(ctx, imports.iter(), None, name));
        if found == Some(class.raw()) {
            return String::new();
        }
        let mut prefixes: Vec<&str> = Vec::new();
        for prefix in imports.iter().filter_map(|i| prefix_of(ctx, i)) {
            if !prefixes.contains(&prefix) {
                prefixes.push(prefix);
            }
        }
        let mut prefixes = prefixes.into_iter();
        let found =
            prefixes.find(|p| in_scope(ctx, imports.iter(), Some(p), name) == Some(class.raw()));
        found.map(|p| format!("{p}.")).unwrap_or_default()
    }
}

fn prefix_of<'a>(ctx: &Ctx<'a>, import: &LibraryImport) -> Option<&'a str> {
    let name = import.prefix.and_then(|p| ctx.fragment(p).name)?;
    Some(ctx.name_str(name))
}

/// What [name] is in the namespace of [import].
fn imported(ctx: &Ctx<'_>, import: &LibraryImport, name: &str) -> Option<ElementId> {
    let DirectiveUri::Library { library, .. } = import.directive.uri else {
        return None;
    };
    let is_shown = import.combinators.iter().all(|c| {
        let (names, is_show) = match c {
            NamespaceCombinator::Show { shown_names, .. } => (shown_names, true),
            NamespaceCombinator::Hide { hidden_names, .. } => (hidden_names, false),
        };
        names.iter().any(|&n| ctx.name_str(n) == name) == is_show
    });
    exported(ctx, library, name).filter(|_| is_shown)
}

/// What [name] is through the [imports] with [prefix]. `None` when it is
/// ambiguous: a declaration of the SDK loses against others.
fn in_scope<'i>(
    ctx: &Ctx<'_>,
    imports: impl Iterator<Item = &'i LibraryImport>,
    prefix: Option<&str>,
    name: &str,
) -> Option<ElementId> {
    let mut found: Vec<ElementId> = Vec::new();
    for import in imports.filter(|i| prefix_of(ctx, i) == prefix) {
        if let Some(element) = imported(ctx, import, name)
            && !found.contains(&element)
        {
            found.push(element);
        }
    }
    if found.len() > 1 {
        let library = |e: &ElementId| ctx.element_data(*e).and_then(|d| d.library);
        let uri =
            |e: &ElementId| library(e).map(|l: EId<LibraryElement>| dump::library_uri(ctx, l));
        found.retain(|e| !uri(e).is_some_and(|u| u.starts_with("dart:")));
    }
    match found[..] {
        [element] => Some(element),
        _ => None,
    }
}
