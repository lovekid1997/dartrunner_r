//! The fields of a class and their `@JsonKey`. Ported from
//! `lib/src/field_helpers.dart` and `json_key_utils.dart`.

use std::cmp::Ordering;

use anyhow::{Context, Result, bail};
use dartr_element::{Ctx, EId, ElementId, FieldElement, InterfaceElement, Tag, TypeId};
use dartr_link::dump;
use dartr_typesystem::inheritance_manager3::InheritanceManager3;
use dartr_typesystem::{TypeExt, member};
use drr_core::constants::{Value, peek, peek_string};
use drr_core::element::{all_supertypes, is_dart_core};

use crate::class::Class;
use crate::literal::Literal;
use crate::meta;

#[derive(Clone)]
pub struct Field {
    pub id: EId<FieldElement>,
    pub name: String,
    pub ty: TypeId,
}

impl Field {
    pub fn read(ctx: &Ctx<'_>, id: EId<FieldElement>) -> Field {
        Field {
            id,
            name: ctx.element_name(id.raw()).unwrap_or_default().to_owned(),
            ty: dump::variable_type(ctx, id.upcast()),
        }
    }

    pub fn getter(&self, ctx: &Ctx<'_>) -> Option<ElementId> {
        ctx.property_inducing(self.id.upcast())
            .getter
            .map(|g| g.raw())
    }

    fn setter(&self, ctx: &Ctx<'_>) -> Option<ElementId> {
        ctx.property_inducing(self.id.upcast())
            .setter
            .map(|s| s.raw())
    }

    fn enclosing(&self, ctx: &Ctx<'_>) -> Option<EId<InterfaceElement>> {
        ctx.element_data(self.id.raw())?.enclosing?.cast()
    }

    /// The offset of the field, or of the getter or setter that makes it.
    fn offset(&self, ctx: &Ctx<'_>) -> i64 {
        let element = if dump::is_origin_getter_setter(ctx, self.id.raw()) {
            self.getter(ctx).or_else(|| self.setter(ctx))
        } else {
            None
        };
        let element = element.unwrap_or(self.id.raw());
        dump::fragment_offset(ctx, dump::first_fragment(ctx, element))
    }
}

/// `_sortByLocation`: super classes first, then the place in the file. Also
/// whether the place decided.
fn compare(ctx: &Ctx<'_>, a: &Field, b: &Field) -> (Ordering, bool) {
    if let (Some(class_a), Some(class_b)) = (a.enclosing(ctx), b.enclosing(ctx))
        && class_a != class_b
    {
        if all_supertypes(ctx, class_b).contains(&class_a) {
            return (Ordering::Less, false);
        }
        if all_supertypes(ctx, class_a).contains(&class_b) {
            return (Ordering::Greater, false);
        }
    }
    (a.offset(ctx).cmp(&b.offset(ctx)), true)
}

impl Class<'_, '_> {
    /// `jsonKeyAnnotation`: of the field, else of its getter.
    pub fn json_key_value(&self, field: &Field) -> Result<Option<Value>> {
        let find = |e| meta::first(self.constants, e, "json_key", "JsonKey");
        if let Some(value) = find(field.id.raw())? {
            return Ok(Some(value));
        }
        field
            .getter(self.types.ctx)
            .map(find)
            .transpose()
            .map(Option::flatten)
    }

    /// `createSortedFieldSet`.
    pub fn sorted_fields(&self) -> Result<Vec<Field>> {
        let ctx = self.types.ctx;
        let own: Vec<Field> = ctx
            .interface(self.element)
            .fields
            .iter()
            .filter(|f| !dump::is_static(ctx, f.raw()))
            .map(|&f| Field::read(ctx, f))
            .collect();
        let mut inherited: Vec<Field> = Vec::new();
        let manager = InheritanceManager3::new(*ctx);
        for &member in manager.get_inherited_concrete_map(self.element).values() {
            let element = member::base_element(ctx, member);
            if element.tag() != Tag::Getter {
                continue;
            }
            let data = ctx.element_data(element);
            let in_object = data
                .and_then(|d| d.enclosing?.cast())
                .is_some_and(|c| is_dart_core(ctx, c, "Object"));
            if in_object {
                continue;
            }
            let variable = element
                .cast()
                .and_then(|g| ctx.property_accessor(g).variable.get())
                .and_then(|v| v.raw().cast::<FieldElement>())
                .context("an inherited getter has no field")?;
            let mut field = Field::read(ctx, variable);
            // The type arguments of the superclass or mixin.
            field.ty = member::substitution(ctx, member).substitute_type(ctx, field.ty);
            inherited.push(field);
        }

        // The field that is sorted, and the one that is used.
        let mut all: Vec<(Field, Field)> = Vec::new();
        for field in &own {
            let parent = inherited.iter().find(|f| f.name == field.name);
            let mut used = field.clone();
            if let Some(parent) = parent
                && self.json_key_value(field)?.is_none()
                && self.json_key_value(parent)?.is_some()
            {
                used = parent.clone();
            }
            all.push((field.clone(), used));
        }
        for field in &inherited {
            if !own.iter().any(|f| f.name == field.name) {
                all.push((field.clone(), field.clone()));
            }
        }
        // The order is not always transitive, so the algorithm matters.
        let own_library = ctx.element_data(self.element.raw()).and_then(|d| d.library);
        drr_core::sort::sort(&mut all, &|a, b| {
            let (order, by_place) = compare(ctx, &a.0, &b.0);
            let is_own =
                |f: &Field| ctx.element_data(f.id.raw()).and_then(|d| d.library) == own_library;
            if by_place && !(is_own(&a.0) && is_own(&b.0)) {
                self.constants.reads_more();
            }
            order as i32
        });
        Ok(all.into_iter().map(|(_, used)| used).collect())
    }
}

/// `KeyConfig`.
#[derive(Clone, Debug)]
pub struct Key {
    pub default_value: Option<String>,
    pub disallow_null_value: bool,
    pub include_from_json: Option<bool>,
    pub include_to_json: Option<bool>,
    pub include_if_null: bool,
    pub name: String,
    pub required: bool,
    pub unknown_enum_value: Option<String>,
    pub read_value: Option<String>,
}

pub const NULL_FOR_UNDEFINED: &str = "JsonKey.nullForUndefinedEnumValue";

impl Class<'_, '_> {
    /// `jsonKeyForField`.
    pub fn key(&self, field: &Field) -> Result<Key> {
        self.read_key(field)
            .with_context(|| format!("field {}", field.name))
    }

    fn read_key(&self, field: &Field) -> Result<Key> {
        let config = &self.config;
        let ctor_default = self.param_default(&field.name);
        let excluded = config.ignore_unannotated.then_some(false);
        let mut key = Key {
            default_value: ctor_default.clone(),
            disallow_null_value: false,
            include_from_json: excluded,
            include_to_json: excluded,
            include_if_null: config.include_if_null,
            name: config.field_rename.apply(&field.name),
            required: false,
            unknown_enum_value: None,
            read_value: None,
        };
        let Some(annotation) = self.json_key_value(field)? else {
            return Ok(key);
        };
        let flag = |name: &str| peek(&annotation, name).and_then(|v| v.to_bool_value());

        key.default_value = self
            .annotation_value(field, &annotation, "defaultValue", false)?
            .or(ctor_default);
        if let Some(read_value) = peek(&annotation, "readValue") {
            let function = read_value
                .to_function_value()
                .context("`readValue` is not a function")?;
            key.read_value = Some(self.qualified_name(function.raw()));
        }
        let ignore = flag("ignore");
        key.include_from_json = flag("includeFromJson");
        key.include_to_json = flag("includeToJson");
        if let Some(ignore) = ignore {
            if key.include_from_json.is_some() || key.include_to_json.is_some() {
                bail!("Cannot use both `ignore` and `includeFromJson` or `includeToJson`");
            }
            key.include_from_json = Some(!ignore);
            key.include_to_json = Some(!ignore);
        }
        key.disallow_null_value = flag("disallowNullValue") == Some(true);
        let include_if_null = flag("includeIfNull");
        if key.disallow_null_value && include_if_null == Some(true) {
            bail!("Cannot set both `disallowNullValue` and `includeIfNull` to `true`");
        }
        key.include_if_null =
            !key.disallow_null_value && include_if_null.unwrap_or(config.include_if_null);
        if let Some(name) = peek_string(&annotation, "name")? {
            key.name = name;
        }
        key.required = flag("required") == Some(true);
        key.unknown_enum_value =
            self.annotation_value(field, &annotation, "unknownEnumValue", true)?;
        Ok(key)
    }

    /// `createAnnotationValue`: the code of the value of `@JsonKey`.
    fn annotation_value(
        &self,
        field: &Field,
        annotation: &Value,
        name: &str,
        must_be_enum: bool,
    ) -> Result<Option<String>> {
        let ctx = self.types.ctx;
        let Some(value) = peek(annotation, name) else {
            return Ok(None);
        };
        if let Some(function) = value.to_function_value() {
            let function = function.raw();
            let is_const = function.tag() == Tag::Constructor && dump::is_const(ctx, function);
            let prefix = if is_const { "const " } else { "" };
            return Ok(Some(format!("{prefix}{}()", self.qualified_name(function))));
        }
        if self.types.is_enum(value.ty) {
            let null_for_undefined = self.is_null_for_undefined(value);
            if must_be_enum {
                let target = if self.types.is_enum(field.ty) {
                    field.ty
                } else if let Some(args) = self.types.args_of(field.ty, "Iterable") {
                    args.first().copied().context("no element type")?
                } else {
                    bail!(
                        "`{name}` can only be set on fields of type enum or on Iterable, \
                         List, or Set instances of an enum type."
                    );
                };
                if null_for_undefined {
                    return Ok(Some(NULL_FOR_UNDEFINED.to_owned()));
                }
                if drr_core::element::interface_of(ctx, value.ty)
                    != drr_core::element::interface_of(ctx, target)
                {
                    bail!(
                        "`{name}` has type `{}`, but the provided value is of type `{}`.",
                        self.types.plain(target),
                        self.types.plain(value.ty)
                    );
                }
            }
            if null_for_undefined {
                bail!("`{NULL_FOR_UNDEFINED}` cannot be used with `JsonKey.defaultValue`.");
            }
            let class = drr_core::element::interface_of(ctx, value.ty).context("no enum")?;
            let index = peek(value, "index")
                .and_then(|v| v.to_int_value())
                .context("an enum value has no index")?;
            let constant = crate::enums::constants_of(ctx, class)
                .into_iter()
                .nth(usize::try_from(index)?)
                .context("no enum value")?;
            return Ok(Some(format!(
                "{}.{}",
                self.types.name(class.raw()),
                self.types.name(constant.raw())
            )));
        }
        let literal = self
            .literal(value)
            .with_context(|| format!("`{name}` of `@JsonKey` must be a literal"))?;
        if literal == Literal::Null {
            return Ok(None);
        }
        if must_be_enum {
            bail!("The value provided for `{name}` must be a matching enum.");
        }
        literal.to_dart().map(Some)
    }

    fn is_null_for_undefined(&self, value: &Value) -> bool {
        let ctx = self.types.ctx;
        drr_core::element::interface_of(ctx, value.ty).is_some_and(|c| {
            let library = ctx.element_data(c.raw()).and_then(|d| d.library);
            self.types.name(c.raw()).starts_with("_NullAs")
                && library.is_some_and(|l| {
                    dump::library_uri(ctx, l).starts_with("package:json_annotation/")
                })
        })
    }

    /// `literalForObject`.
    fn literal(&self, value: &Value) -> Result<Literal> {
        use dartr_constant::InstanceState as State;
        let items = |items: Vec<&Value>| -> Result<Vec<Literal>> {
            items.into_iter().map(|v| self.literal(v)).collect()
        };
        Ok(match &value.state {
            State::Null(_) => Literal::Null,
            State::Bool(_) => Literal::Bool(value.to_bool_value().context("unknown")?),
            State::Int(_) => Literal::Int(value.to_int_value().context("unknown")?),
            State::Double(_) => Literal::Double(value.to_double_value().context("unknown")?),
            State::String(_) => {
                Literal::String(value.to_string_value().context("unknown")?.to_owned())
            }
            State::List(_) => {
                let list = value.to_list_value().context("unknown")?;
                Literal::List(items(list.iter().collect())?)
            }
            State::Set(_) => {
                let set = value.to_set_value().context("unknown")?;
                Literal::Set(items(set.iter().collect())?)
            }
            State::Map(_) => {
                let map = value.to_map_value().context("unknown")?;
                Literal::Map(
                    map.iter()
                        .map(|(k, v)| Ok((self.literal(k)?, self.literal(v)?)))
                        .collect::<Result<_>>()?,
                )
            }
            _ => bail!("`{}` is not a literal", self.types.display(value.ty)),
        })
    }

    /// `qualifiedName`.
    pub fn qualified_name(&self, function: ElementId) -> String {
        let ctx = self.types.ctx;
        let name = self.types.name(function).to_owned();
        let enclosing = ctx.element_data(function).and_then(|d| d.enclosing);
        match (function.tag(), enclosing) {
            (Tag::Method, Some(class)) => format!("{}.{name}", self.types.name(class)),
            (Tag::Constructor, Some(class)) => {
                let class = self.types.name(class);
                match name.as_str() {
                    "" | "new" => class.to_owned(),
                    name => format!("{class}.{name}"),
                }
            }
            _ => name,
        }
    }
}
