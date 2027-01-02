//! `createJsonSchema`, new in 6.12.0. Ported from
//! `lib/src/schema_helper.dart` of 6.13.0, and from
//! `lib/src/json_schema_generator.dart` of 6.12.0.

use std::sync::LazyLock;

use anyhow::{Context, Result, bail};
use dartr_element::{EId, FormalParameterElement, InterfaceElement, Nullability, Tag, TypeId};
use dartr_link::dump;
use dartr_link::outline::super_constructor_parameter;
use dartr_typesystem::TypeExt;
use drr_core::constants::{Value, peek};
use drr_core::element::{has_question, interface_of};
use regex::Regex;

use crate::Version;
use crate::class::Class;
use crate::config::Options;
use crate::enums::{entries, enum_of};
use crate::fields::Field;
use crate::literal::Literal;

/// A map literal, in order.
type Schema = Vec<(String, Literal)>;

/// `PropertyInfo`.
struct Property {
    name: String,
    ty: TypeId,
    is_required: bool,
    default: Option<Value>,
    description: Option<String>,
}

/// The state of one schema.
struct Schemas {
    root: TypeId,
    /// `$defs`.
    definitions: Schema,
}

fn text(value: &str) -> Literal {
    Literal::String(value.to_owned())
}

fn entry(key: &str, value: Literal) -> (String, Literal) {
    (key.to_owned(), value)
}

fn reference(name: &str) -> Schema {
    vec![entry("$ref", Literal::String(format!("#/$defs/{name}")))]
}

fn of_type(name: &str) -> Schema {
    vec![entry("type", text(name))]
}

fn map(entries: Schema) -> Literal {
    let entries = entries.into_iter();
    Literal::Map(entries.map(|(k, v)| (Literal::String(k), v)).collect())
}

impl Class<'_, '_> {
    pub fn json_schema(&self) -> Result<String> {
        let ctx = self.types.ctx;
        let root = dump::this_type(ctx, self.element);
        let mut schemas = Schemas {
            root,
            definitions: Vec::new(),
        };
        let properties = self.schema_properties()?;
        let main = self.schema_of_class(properties, &mut schemas, &[root])?;
        let mut schema = vec![entry(
            "$schema",
            text("https://json-schema.org/draft/2020-12/schema"),
        )];
        schema.extend(main);
        if !schemas.definitions.is_empty() {
            schema.push(entry("$defs", map(schemas.definitions)));
        }
        Ok(format!(
            "const _${}JsonSchema = {};",
            self.name,
            map(schema).to_dart()?
        ))
    }

    fn is_old_schema(&self) -> bool {
        self.types.version < Version::V6_13_0
    }

    fn is_none_type(&self, t: TypeId) -> bool {
        !has_question(self.types.ctx, t)
    }

    /// `_propertiesFor`.
    fn schema_properties(&self) -> Result<Vec<Property>> {
        let ctx = self.types.ctx;
        let is_old = self.is_old_schema();
        let mut out = Vec::new();
        for field in self.sorted_fields()? {
            let key = self.key(&field)?;
            if key.include_to_json == Some(false) || field.getter(ctx).is_none() {
                continue;
            }
            let is_new = self.types.is_6_15();
            // Since 6.15.0 a private field must ask for it.
            let is_explicit =
                key.include_from_json == Some(true) || key.include_to_json == Some(true);
            if is_new && field.name.starts_with('_') && !is_explicit {
                continue;
            }
            let mut params = self.params.iter().copied();
            let param = params.find(|p| self.types.name(p.raw()) == field.name);
            let is_writable = field.setter(ctx).is_some() || is_new && self.has_setter(&field.name);
            if !(is_old || is_writable || key.include_to_json == Some(true) || param.is_some()) {
                continue;
            }
            let mut default = None;
            if let Some(annotation) = self.json_key_value(&field)? {
                let ignore = peek(&annotation, "ignore").and_then(|v| v.to_bool_value());
                if ignore == Some(true) {
                    continue;
                }
                default = peek(&annotation, "defaultValue").cloned();
            }
            let has_default =
                |p: EId<FormalParameterElement>| self.param_default(self.types.name(p.raw()));
            let is_required = if is_old {
                self.is_none_type(field.ty)
            } else {
                let with_default = param.filter(|&p| has_default(p).is_some());
                if let (None, Some(p)) = (&default, with_default) {
                    default = self.param_value(p);
                }
                if key.required {
                    true
                } else if default.is_some() || with_default.is_some() {
                    false
                } else if let Some(param) = param {
                    ctx.get(param).kind.is_required()
                } else {
                    !dump::has_initializer(ctx, field.id.raw()) && self.is_none_type(field.ty)
                }
            };
            out.push(Property {
                name: key.name,
                ty: field.ty,
                is_required,
                default,
                description: self.description(&field),
            });
        }
        Ok(out)
    }

    /// `computeConstantValue`: `super.x` has the value of the other one.
    fn param_value(&self, param: EId<FormalParameterElement>) -> Option<Value> {
        let own = self.constants.value_of(param.raw());
        own.or_else(|| {
            let inherited = super_constructor_parameter(self.types.ctx, param)?;
            self.param_value(inherited)
        })
    }

    fn description(&self, field: &Field) -> Option<String> {
        static LINE: LazyLock<Regex> =
            LazyLock::new(|| Regex::new(r"(?mR)^\s*/// ?").expect("a valid pattern"));
        static BLOCK_6_12: LazyLock<Regex> = LazyLock::new(|| {
            Regex::new(r"(?mR)^\s*/\*\*\s*|\s*\*/\s*$|\s*\*\s?").expect("a valid pattern")
        });
        static BLOCK: LazyLock<Regex> = LazyLock::new(|| {
            Regex::new(r"(?mR)^\s*/\*\*[ \t]*|[ \t]*\*/\s*$|^\s*\*\s?").expect("a valid pattern")
        });
        let ctx = self.types.ctx;
        // Of a field that a getter makes, there is none.
        if dump::is_origin_getter_setter(ctx, field.id.raw()) {
            return None;
        }
        let element = drr_core::element::annotated(ctx, field.id.raw());
        let fragment = dump::first_fragment(ctx, element);
        let comment = ctx.fragment_data(fragment)?;
        let comment = comment.documentation_comment.as_deref()?;
        let comment = LINE.replace_all(comment, "");
        let block = if self.is_old_schema() {
            &BLOCK_6_12
        } else {
            &BLOCK
        };
        let comment = block.replace_all(&comment, "");
        let is_space = |c: char| c.is_whitespace() || c == '\u{feff}';
        Some(comment.trim_matches(is_space).to_owned())
    }

    /// `_generateSchemaForProperties`.
    fn schema_of_class(
        &self,
        properties: Vec<Property>,
        schemas: &mut Schemas,
        seen: &[TypeId],
    ) -> Result<Schema> {
        let mut out: Schema = Vec::new();
        let mut required = Vec::new();
        for property in properties {
            let mut schema = self.schema_of_type(property.ty, schemas, seen)?;
            if let Some(description) = &property.description {
                schema.push(entry("description", text(description)));
            }
            if let Some(default) = &property.default
                && let Some(default) = self.schema_default(default, property.ty)?
            {
                schema.push(entry("default", default));
            }
            if property.is_required {
                required.push(Literal::String(property.name.clone()));
            }
            match out.iter_mut().find(|(name, _)| *name == property.name) {
                Some(found) => found.1 = map(schema),
                None => out.push((property.name, map(schema))),
            }
        }
        let mut schema = of_type("object");
        schema.push(entry("properties", map(out)));
        if !required.is_empty() {
            schema.push(entry("required", Literal::List(required)));
        }
        Ok(schema)
    }

    /// `_getPropertySchema`.
    fn schema_of_type(&self, t: TypeId, schemas: &mut Schemas, seen: &[TypeId]) -> Result<Schema> {
        let types = self.types;
        let ctx = types.ctx;
        let is_old = self.is_old_schema();
        // `promoteNonNullable`, since 6.15.0.
        let t = if types.is_6_15() {
            ctx.with_nullability(t, Nullability::None)
        } else {
            t
        };
        if seen.iter().any(|&s| ctx.dart_eq(s, t)) {
            if !is_old && ctx.dart_eq(t, schemas.root) {
                return Ok(vec![entry("$ref", text("#"))]);
            }
            if let Some(class) = interface_of(ctx, t) {
                return Ok(reference(types.name(class.raw())));
            }
            if types.type_parameter(t).is_some() || types.is_dynamic(t) {
                return Ok(reference(&types.plain(t)));
            }
        }
        let iterable = types.args_of(t, "Iterable");
        let of_map = types.args_of(t, "Map");
        let mut seen = seen.to_vec();
        if is_old || (iterable.is_none() && of_map.is_none()) {
            seen.push(t);
        }
        let with_format = |format: &str| {
            let mut schema = of_type("string");
            schema.push(entry("format", text(format)));
            schema
        };
        if types.is_core(t, "String") {
            return Ok(of_type("string"));
        }
        if types.is_core(t, "int") || types.args_of(t, "BigInt").is_some() {
            return Ok(of_type("integer"));
        }
        if types.is_core(t, "double") || types.is_core(t, "num") {
            return Ok(of_type("number"));
        }
        if types.is_core(t, "bool") {
            return Ok(of_type("boolean"));
        }
        if types.is_core(t, "DateTime") {
            return Ok(with_format("date-time"));
        }
        if types.is_core(t, "Uri") {
            return Ok(with_format("uri"));
        }
        if let Some(&item) = iterable.as_ref().and_then(|args| args.first()) {
            let items = self.schema_of_type(item, schemas, &seen)?;
            let mut schema = of_type("array");
            schema.push(entry("items", map(items)));
            return Ok(schema);
        }
        if let Some(&value) = of_map.as_ref().and_then(|args| args.get(1)) {
            let values = self.schema_of_type(value, schemas, &seen)?;
            let mut schema = of_type("object");
            schema.push(entry("additionalProperties", map(values)));
            return Ok(schema);
        }
        // Since 6.15.0 an enum lists its values.
        if types.is_6_15()
            && let Some(class) = enum_of(ctx, t)
        {
            let values = entries(self.constants, types.version, class)?;
            let values = values.into_iter().map(|e| e.1).collect();
            return Ok(vec![entry("enum", Literal::List(values))]);
        }
        match interface_of(ctx, t) {
            Some(class) if !types.is_object(t) => self.schema_of_nested(class, schemas, &seen),
            _ => Ok(of_type("object")),
        }
    }

    /// `_generateComplexTypeSchema`.
    fn schema_of_nested(
        &self,
        class: EId<InterfaceElement>,
        schemas: &mut Schemas,
        seen: &[TypeId],
    ) -> Result<Schema> {
        let ctx = self.types.ctx;
        let name = self.types.name(class.raw());
        if schemas.definitions.iter().any(|(n, _)| n == name) {
            return Ok(reference(name));
        }
        if class.raw().tag() != Tag::Class {
            return Ok(of_type("object"));
        }
        // All of the class counts, not only what the types show.
        self.constants.reads_more();
        let properties = if self.is_old_schema() {
            let fields = ctx.interface(class).fields.iter();
            let fields = fields.filter(|f| !dump::is_static(ctx, f.raw()));
            let fields = fields.map(|&f| Field::read(ctx, f));
            let fields = fields.filter(|f| !f.name.starts_with('_'));
            let property = |f: Field| Property {
                is_required: !self.types.is_nullable(f.ty),
                name: f.name,
                ty: f.ty,
                default: None,
                description: None,
            };
            fields.map(property).collect()
        } else {
            // The options of `build.yaml` do not count here.
            let options = Options::default();
            let version = self.types.version;
            let annotated = Class::annotated(self.constants, ctx, version, &options, class)?;
            let nested = match annotated {
                Some(nested) => nested,
                None => Class::with_config(self.constants, ctx, version, options, class)?,
            };
            nested.schema_properties()?
        };
        let schema = self
            .schema_of_class(properties, schemas, seen)
            .with_context(|| format!("the schema of {name}"))?;
        // Also for `A?` within `A`.
        match schemas.definitions.iter_mut().find(|(n, _)| n == name) {
            Some(found) => found.1 = map(schema),
            None => schemas.definitions.push((name.to_owned(), map(schema))),
        }
        Ok(reference(name))
    }

    /// `_defaultValue`. `None` when the type has no default in a schema.
    fn schema_default(&self, value: &Value, t: TypeId) -> Result<Option<Literal>> {
        let types = self.types;
        if types.is_6_15() {
            return self.typed_default(value, t);
        }
        let found = if types.args_of(t, "String").is_some() {
            value.to_string_value().map(text)
        } else if types.is_core(t, "int") {
            value.to_int_value().map(Literal::Int)
        } else if types.is_core(t, "double") || types.is_core(t, "num") {
            value.to_double_value().map(Literal::Double)
        } else if types.is_core(t, "bool") {
            value.to_bool_value().map(Literal::Bool)
        } else if types.args_of(t, "Iterable").is_some() {
            let list = value.to_list_value();
            if list.is_some_and(|l| !l.is_empty()) {
                bail!("the original fails for a default value that is a list with elements");
            }
            list.map(|_| Literal::List(Vec::new()))
        } else if types.args_of(t, "Map").is_some() {
            let map = value.to_map_value();
            if map.is_some_and(|m| m.iter().next().is_some()) {
                bail!("the original fails for a default value that is a map with elements");
            }
            map.map(|_| Literal::Map(Vec::new()))
        } else {
            return Ok(None);
        };
        Ok(Some(found.unwrap_or(Literal::Null)))
    }

    /// `_defaultValue` since 6.15.0; `None` when a part of the value has no
    /// place in a schema.
    fn typed_default(&self, value: &Value, t: TypeId) -> Result<Option<Literal>> {
        let types = self.types;
        let ctx = types.ctx;
        if value.is_null() {
            return Ok(Some(Literal::Null));
        }
        if value.to_function_value().is_some() {
            return Ok(None);
        }
        let t = if types.is_dynamic(t) || types.is_object(t) {
            value.ty
        } else {
            t
        };
        let int = || value.to_int_value().map(Literal::Int);
        let double = || value.to_double_value().map(Literal::Double);
        Ok(if types.args_of(t, "String").is_some() {
            value.to_string_value().map(text)
        } else if types.is_core(t, "int") {
            int()
        } else if types.is_core(t, "double") {
            double().or_else(int)
        } else if types.is_core(t, "num") {
            int().or_else(double)
        } else if types.is_core(t, "bool") {
            value.to_bool_value().map(Literal::Bool)
        } else if let Some(args) = types.args_of(t, "Iterable") {
            let item = *args.first().context("no element type")?;
            let items: Option<Vec<&Value>> = (value.to_list_value())
                .map(|l| l.iter().collect())
                .or_else(|| value.to_set_value().map(|s| s.iter().collect()));
            let Some(items) = items else {
                return Ok(None);
            };
            let mut out = Vec::new();
            for found in items {
                let Some(found) = self.typed_default(found, item)? else {
                    return Ok(None);
                };
                out.push(found);
            }
            Some(Literal::List(out))
        } else if let Some(args) = types.args_of(t, "Map") {
            let Some(map) = value.to_map_value() else {
                return Ok(None);
            };
            let mut out: Vec<(Literal, Literal)> = Vec::new();
            for (key, found) in map.iter() {
                if key.is_null() || found.is_null() {
                    return Ok(None);
                }
                let key = match key.to_string_value() {
                    Some(key) => key.to_owned(),
                    None => match args.first().map(|&k| self.typed_default(key, k)) {
                        Some(found) => match found? {
                            Some(Literal::String(s)) => s,
                            Some(Literal::Int(i)) => i.to_string(),
                            Some(Literal::Bool(b)) => b.to_string(),
                            Some(Literal::Null) | None => return Ok(None),
                            Some(_) => bail!("a map default with such keys is not supported"),
                        },
                        None => return Ok(None),
                    },
                };
                let value_type = args.get(1).copied().unwrap_or(found.ty);
                let Some(found) = self.typed_default(found, value_type)? else {
                    return Ok(None);
                };
                out.push((Literal::String(key), found));
            }
            Some(Literal::Map(out))
        } else if let Some(class) = enum_of(ctx, t) {
            let index = peek(value, "index").and_then(|v| v.to_int_value());
            let Some(index) = index else {
                return Ok(None);
            };
            let values = entries(self.constants, types.version, class)?;
            (values.into_iter().nth(usize::try_from(index)?)).map(|e| e.1)
        } else {
            None
        })
    }
}
