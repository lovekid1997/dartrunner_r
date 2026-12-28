//! `lib/src/class_builder.dart`.

use anyhow::{Context, Result, bail};
use dartr_element::{EId, InterfaceElement, TypeId};
use dartr_link::dump;
use dartr_typesystem::TypeExt;
use drr_core::element::{all_supertypes, display, has_question, interface_of, is_named};

use crate::constant::Writer;
use crate::{Adapter, Field, HIVE};

const CORE: &str = "dart:core";

impl Adapter<'_, '_> {
    /// `buildRead`. [remaining]: the fields with a setter.
    pub fn read(&self, getters: &[Field<'_>], mut remaining: Vec<Field<'_>>) -> Result<String> {
        let ctx = &self.ctx;
        let name = self.name;
        let mut constructors = ctx.interface(self.element).constructors.iter();
        let unnamed =
            constructors.find(|c| matches!(ctx.element_name(c.raw()), None | Some("" | "new")));
        let unnamed = unnamed.context("Provide an unnamed constructor.")?;
        let parameters = &ctx.get(*unnamed).formal_params;
        if parameters.is_empty() && remaining.is_empty() {
            return Ok(format!("return {name}();"));
        }
        let mut code = format!(
            "
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{{
      for (int i = 0; i < numOfFields; i++)
        reader.readByte(): reader.read(),
    }};
    return {name}(
    \n"
        );
        for &parameter in parameters {
            let name = ctx.element_name(parameter.raw()).unwrap_or_default();
            let setter = remaining.iter().position(|f| f.name == name);
            let removed = setter.map(|i| remaining.remove(i));
            let field = match &removed {
                Some(field) => field,
                None => match getters.iter().find(|f| f.name == name) {
                    Some(field) => field,
                    None => continue,
                },
            };
            if ctx.get(parameter).kind.is_named() {
                code.push_str(&format!("{name}: "));
            }
            let ty = dump::formal_parameter_type(ctx, parameter);
            let value = self.value(ty, field);
            let value = value.with_context(|| format!("field `{name}`"))?;
            code.push_str(&format!("{value},\n"));
        }
        code.push_str(")\n");
        for field in &remaining {
            let value = self.value(field.ty, field);
            let value = value.with_context(|| format!("field `{}`", field.name))?;
            code.push_str(&format!("..{} = {value}\n", field.name));
        }
        code.push_str(";\n");
        Ok(code)
    }

    /// `buildWrite`.
    pub fn write(&self, getters: &[Field<'_>]) -> String {
        if getters.is_empty() {
            // `StyleFix.singleCascadeStatements` of source_gen 1.
            return "writer.writeByte(0);".to_owned();
        }
        let mut code = format!("writer\n..writeByte({})\n", getters.len());
        for field in getters {
            let accessor = format!("obj.{}", field.name);
            // `_convertIterable`.
            let is_list = self.is_a(field.ty, CORE, "List");
            let value = if !is_list && self.is_a(field.ty, CORE, "Iterable") {
                format!("{accessor}{}.toList()", self.question(field.ty))
            } else {
                accessor
            };
            code.push_str(&format!(
                "      ..writeByte({})\n      ..write({value})\n",
                field.index
            ));
        }
        code.push_str(";\n");
        code
    }

    /// `_value`.
    fn value(&self, ty: TypeId, field: &Field<'_>) -> Result<String> {
        let variable = format!("fields[{}]", field.index);
        let value = self.cast(ty, &variable)?;
        let Some((default, source)) = &field.default else {
            return Ok(value);
        };
        let writer = Writer {
            constants: self.constants,
            in_order_of_call: true,
            all_units: false,
        };
        let default = writer.constant(default, source.as_ref());
        let default = default.context("Error with `@HiveField`: `defaultValue`")?;
        Ok(format!("{variable} == null ? {default} : {value}"))
    }

    /// `_cast`.
    fn cast(&self, ty: TypeId, variable: &str) -> Result<String> {
        let question = self.question(ty);
        Ok(if self.is_a(ty, HIVE, "HiveList") {
            format!("({variable} as HiveList{question}){question}.castHiveList()")
        } else if self.is_a(ty, CORE, "Iterable") && !self.is_bytes(ty) {
            format!("({variable} as List{question}){}", self.cast_iterable(ty)?)
        } else if self.is_a(ty, CORE, "Map") {
            format!("({variable} as Map{question}){}", self.cast_map(ty)?)
        } else {
            format!("{variable} as {}", self.type_code(ty)?)
        })
    }

    /// `_castIterable`.
    fn cast_iterable(&self, ty: TypeId) -> Result<String> {
        let question = self.question(ty);
        // The arguments of the type itself, not those of `Iterable`.
        let [argument, ..] = *self.ctx.type_arguments(ty) else {
            bail!("the original fails for a collection without type arguments");
        };
        if !self.is_collection(argument) || self.is_bytes(argument) {
            return Ok(format!("{question}.cast<{}>()", self.type_code(argument)?));
        }
        let end = if self.is_a(ty, CORE, "List") {
            ".toList()"
        } else if self.is_a(ty, CORE, "Set") {
            ".toSet()"
        } else {
            ""
        };
        let suffix = if self.is_null_safe() { "" } else { question };
        let item = self.cast(argument, "e")?;
        Ok(format!("{question}.map((dynamic e)=> {item}){suffix}{end}"))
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

    /// `isLibraryNNBD`. It takes Dart 3.0 to 3.11 for a version without null
    /// safety, because it compares the minor version alone.
    fn is_null_safe(&self) -> bool {
        let version = self.ctx.get(self.library).language_version;
        let version = version.override_.unwrap_or(version.package);
        version.major >= 2 && version.minor >= 12
    }

    fn question(&self, ty: TypeId) -> &'static str {
        if has_question(&self.ctx, ty) { "?" } else { "" }
    }

    /// `isMapOrIterable`.
    fn is_collection(&self, ty: TypeId) -> bool {
        self.is_a(ty, CORE, "Iterable") || self.is_a(ty, CORE, "Map")
    }

    fn is_bytes(&self, ty: TypeId) -> bool {
        let class = interface_of(&self.ctx, ty);
        class.is_some_and(|c| is_named(&self.ctx, c.raw(), "dart:typed_data", "Uint8List"))
    }

    /// `TypeChecker.isAssignableFromType`.
    fn is_a(&self, ty: TypeId, library: &str, name: &str) -> bool {
        let ctx = &self.ctx;
        let is_wanted = |c: &EId<InterfaceElement>| is_named(ctx, c.raw(), library, name);
        interface_of(ctx, ty)
            .is_some_and(|c| is_wanted(&c) || all_supertypes(ctx, c).iter().any(is_wanted))
    }

    /// `_displayString`: only the outermost `?` stays.
    fn type_code(&self, ty: TypeId) -> Result<String> {
        let text = display(&self.ctx, ty);
        if text.contains("InvalidType") {
            bail!("the type is not resolved");
        }
        Ok(format!("{}{}", text.replace('?', ""), self.question(ty)))
    }
}
