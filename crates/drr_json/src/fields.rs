//! The fields of a class and their `@JsonKey`. Ported from
//! `lib/src/field_helpers.dart` and `json_key_utils.dart`.

use std::cell::Cell;
use std::cmp::Ordering;

use anyhow::{Context, Result, bail};
use dartr_element::diagnostics::declaring_formal_parameter;
use dartr_element::{Ctx, EId, ElementId, FieldElement, InterfaceElement, Tag, TypeId};
use dartr_link::dump;
use dartr_typesystem::inheritance_manager3::InheritanceManager3;
use dartr_typesystem::{TypeExt, member};
use drr_core::constants::{Value, peek};
use drr_core::element::{all_supertypes, is_dart_core};

use crate::Version;
use crate::class::Class;
use crate::literal::Literal;
use crate::meta;

#[derive(Clone)]
pub struct Field {
    pub id: EId<FieldElement>,
    pub name: String,
    pub ty: TypeId,
    /// The field and those that it overrides, since 6.15.0.
    pub hierarchy: Vec<EId<FieldElement>>,
}

impl Field {
    pub fn read(ctx: &Ctx<'_>, id: EId<FieldElement>) -> Field {
        Field {
            id,
            name: ctx.element_name(id.raw()).unwrap_or_default().to_owned(),
            ty: dump::variable_type(ctx, id.upcast()),
            hierarchy: vec![id],
        }
    }

    pub fn getter(&self, ctx: &Ctx<'_>) -> Option<ElementId> {
        ctx.property_inducing(self.id.upcast())
            .getter
            .map(|g| g.raw())
    }

    pub fn setter(&self, ctx: &Ctx<'_>) -> Option<ElementId> {
        ctx.property_inducing(self.id.upcast())
            .setter
            .map(|s| s.raw())
    }

    fn enclosing(&self, ctx: &Ctx<'_>) -> Option<EId<InterfaceElement>> {
        ctx.element_data(self.id.raw())?.enclosing?.cast()
    }

    /// Whether the field is in the Dart SDK. build_runner reads that from a
    /// summary, which has no offsets.
    fn is_in_sdk(&self, ctx: &Ctx<'_>) -> bool {
        let library = ctx.element_data(self.id.raw()).and_then(|d| d.library);
        library.is_some_and(|l| dump::library_uri(ctx, l).starts_with("dart:"))
    }

    /// The offset of the field, or of the getter, setter or parameter of a primary
    /// constructor that makes it.
    fn offset(&self, ctx: &Ctx<'_>, version: Version) -> i64 {
        if self.is_in_sdk(ctx) {
            return 0;
        }
        if dump::is_origin_declaring_formal_parameter(ctx, self.id.raw()) {
            // Before 6.15.0, they have no place.
            let parameter = declaring_formal_parameter(ctx, self.id.raw());
            return match parameter.filter(|_| version >= Version::V6_15_0) {
                Some(p) => dump::fragment_offset(ctx, dump::first_fragment(ctx, p)),
                None => 0,
            };
        }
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
fn compare(ctx: &Ctx<'_>, version: Version, a: &Field, b: &Field) -> (Ordering, bool) {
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
    (a.offset(ctx, version).cmp(&b.offset(ctx, version)), true)
}

impl Class<'_, '_> {
    /// `jsonKeyAnnotation`: of the field, else of its getter; since 6.15.0
    /// also of those that it overrides.
    pub fn json_key_value(&self, field: &Field) -> Result<Option<Value>> {
        let find = |e| meta::first(self.constants, e, "json_key", "JsonKey");
        for &id in &field.hierarchy {
            if let Some(value) = find(id.raw())? {
                return Ok(Some(value));
            }
            let getter = self.types.ctx.property_inducing(id.upcast()).getter;
            if let Some(value) = getter.map(|g| find(g.raw())).transpose()?.flatten() {
                return Ok(Some(value));
            }
        }
        Ok(None)
    }

    /// `_isUnannotatedObjectGetter`, new in 6.15.0.
    fn is_object_getter(&self, field: &Field) -> Result<bool> {
        Ok(self.types.is_6_15()
            && matches!(field.name.as_str(), "hashCode" | "runtimeType")
            && self.json_key_value(field)?.is_none())
    }

    /// `jsonKeyAnnotationForCtorParam`, new in 6.11.0.
    pub fn param_json_key(&self, name: &str) -> Result<Option<Value>> {
        if self.types.version < Version::V6_11_0 {
            return Ok(None);
        }
        let mut params = self.params.iter().map(|p| p.raw());
        let param = params.find(|&p| self.types.name(p) == name);
        let value = param.map(|p| meta::first(self.constants, p, "json_key", "JsonKey"));
        value.transpose().map(Option::flatten)
    }

    /// `createSortedFieldSet`.
    pub fn sorted_fields(&self) -> Result<Vec<Field>> {
        let ctx = self.types.ctx;
        let mut own: Vec<Field> = Vec::new();
        for &f in &ctx.interface(self.element).fields {
            if dump::is_static(ctx, f.raw()) {
                continue;
            }
            let field = Field::read(ctx, f);
            if !self.is_object_getter(&field)? {
                own.push(field);
            }
        }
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
            if !self.is_object_getter(&field)? {
                inherited.push(field);
            }
        }

        // The field that is sorted, and the one that is used.
        let mut all: Vec<(Field, Field)> = Vec::new();
        if self.types.is_6_15() {
            self.merge_hierarchy(&own, &inherited, &mut all)?;
        }
        for field in own.iter().filter(|_| !self.types.is_6_15()) {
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
        for field in inherited.iter().filter(|_| !self.types.is_6_15()) {
            if !own.iter().any(|f| f.name == field.name) {
                all.push((field.clone(), field.clone()));
            }
        }
        // The order is not always transitive, so the algorithm matters.
        let own_library = ctx.element_data(self.element.raw()).and_then(|d| d.library);
        let is_unknown = Cell::new(false);
        drr_core::sort::sort(&mut all, &|a, b| {
            let (order, by_place) = compare(ctx, self.types.version, &a.0, &b.0);
            let is_own =
                |f: &Field| ctx.element_data(f.id.raw()).and_then(|d| d.library) == own_library;
            if by_place && !(is_own(&a.0) && is_own(&b.0)) {
                self.constants.reads_more();
            }
            if by_place && (a.0.is_in_sdk(ctx) || b.0.is_in_sdk(ctx)) {
                is_unknown.set(true);
            }
            order as i32
        });
        if is_unknown.get() && self.types.version == Version::V6_10_0 {
            bail!("json_serializable 6.10.0 fails for the fields of a class of the Dart SDK");
        }
        Ok(all.into_iter().map(|(_, used)| used).collect())
    }

    /// `_FieldSet` since 6.15.0: the field that gives the getter is used, and
    /// annotations come from all that it overrides.
    fn merge_hierarchy(
        &self,
        own: &[Field],
        inherited: &[Field],
        all: &mut Vec<(Field, Field)>,
    ) -> Result<()> {
        let ctx = self.types.ctx;
        let mut overridden: Vec<(String, Vec<Field>)> = Vec::new();
        for field in inherited {
            match overridden.iter_mut().find(|o| o.0 == field.name) {
                Some(found) => found.1.push(field.clone()),
                None => overridden.push((field.name.clone(), vec![field.clone()])),
            }
        }
        for supertype in drr_core::element::all_supertypes(ctx, self.element) {
            if is_dart_core(ctx, supertype, "Object") {
                continue;
            }
            for &f in &ctx.interface(supertype).fields {
                if dump::is_static(ctx, f.raw()) {
                    continue;
                }
                let field = Field::read(ctx, f);
                if self.is_object_getter(&field)? {
                    continue;
                }
                if let Some(found) = overridden.iter_mut().find(|o| o.0 == field.name)
                    && !found.1.iter().any(|x| x.id == field.id)
                {
                    found.1.push(field);
                }
            }
        }
        let mut names: Vec<&str> = own.iter().map(|f| f.name.as_str()).collect();
        for (name, _) in &overridden {
            if !names.contains(&name.as_str()) {
                names.push(name);
            }
        }
        for name in names {
            let parents = overridden.iter().find(|o| o.0 == name);
            let fields: Vec<&Field> = (own.iter().filter(|f| f.name == name))
                .chain(parents.iter().flat_map(|o| &o.1))
                .collect();
            let Some(&first) = fields.first() else {
                continue;
            };
            let primary = fields.iter().find(|f| f.getter(ctx).is_some());
            let mut used = (*primary.unwrap_or(&first)).clone();
            used.hierarchy = fields.iter().map(|f| f.id).collect();
            all.push((first.clone(), used));
        }
        Ok(())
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
    /// `explicitJsonNullWhenNonNullField`.
    pub is_tri_state: bool,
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
            is_tri_state: false,
        };
        let from_field = self.json_key_value(field)?;
        let from_param = self.param_json_key(&field.name)?;
        if from_field.is_none() && from_param.is_none() {
            return Ok(key);
        }
        // `fallbackObjRead`: the parameter of the constructor comes first.
        let read = |name: &str| {
            let values = from_param.iter().chain(&from_field);
            values.into_iter().find_map(|v| peek(v, name))
        };
        let flag = |name: &str| read(name).and_then(|v| v.to_bool_value());

        key.default_value = self
            .annotation_value(field, read("defaultValue"), "defaultValue", false)?
            .or(ctor_default);
        if let Some(read_value) = read("readValue") {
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
        if let Some(name) = read("name") {
            let name = name.to_string_value().context("`name` is not a string")?;
            key.name = name.to_owned();
        }
        key.required = flag("required") == Some(true);
        key.unknown_enum_value =
            self.annotation_value(field, read("unknownEnumValue"), "unknownEnumValue", true)?;
        if self.types.version >= Version::V6_14_0 {
            key.is_tri_state = flag("explicitJsonNullWhenNonNullField") == Some(true);
        }
        if key.is_tri_state {
            let name = "explicitJsonNullWhenNonNullField";
            let conflict = [
                ("disallowNullValue", key.disallow_null_value),
                ("required", key.required),
                ("defaultValue", key.default_value.is_some()),
                ("readValue", key.read_value.is_some()),
            ];
            if !self.types.is_nullable(field.ty) {
                bail!("Fields with `{name}` must be nullable");
            }
            if let Some((other, _)) = conflict.iter().find(|c| c.1) {
                bail!("Cannot set both `{name}` and `{other}`");
            }
        }
        Ok(key)
    }

    /// `createAnnotationValue`: the code of the value of `@JsonKey`.
    fn annotation_value(
        &self,
        field: &Field,
        value: Option<&Value>,
        name: &str,
        must_be_enum: bool,
    ) -> Result<Option<String>> {
        let ctx = self.types.ctx;
        let Some(value) = value else {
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
                let target = self.enum_target(field.ty, name)?;
                // 6.15.0 also asks for an enum here.
                if null_for_undefined && (!self.types.is_6_15() || self.types.is_enum(target)) {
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

    /// The enum of `unknownEnumValue`: of the field, its elements, and since
    /// 6.15.0 also of the values of a map.
    fn enum_target(&self, t: TypeId, name: &str) -> Result<TypeId> {
        let types = self.types;
        let maps = types.is_6_15();
        let is_collection =
            types.args_of(t, "Iterable").is_some() || maps && types.args_of(t, "Map").is_some();
        if !types.is_enum(t) && !is_collection {
            bail!(
                "`{name}` can only be set on fields of type enum or on Iterable, List, Set or \
                 Map instances of an enum type."
            );
        }
        let mut target = t;
        while !types.is_enum(target) {
            let inner = if let Some(args) = types.args_of(target, "Iterable") {
                args.first().copied()
            } else {
                let args = maps.then(|| types.args_of(target, "Map")).flatten();
                args.and_then(|a| a.get(1).copied())
            };
            match inner {
                Some(inner) => target = inner,
                None => break,
            }
            // Before 6.15.0 only one level is looked at.
            if !maps {
                break;
            }
        }
        Ok(target)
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
                let entries = map
                    .iter()
                    .map(|(k, v)| Ok((self.literal(k)?, self.literal(v)?)))
                    .collect::<Result<Vec<_>>>()?;
                if !self.types.is_6_15()
                    && entries.iter().any(|e| !matches!(e.0, Literal::String(_)))
                {
                    bail!("the keys of a map literal must be strings");
                }
                Literal::Map(entries)
            }
            State::Record(record) if self.types.is_6_15() => Literal::Record(
                items(record.positional_fields.iter().collect())?,
                record
                    .named_fields
                    .iter()
                    .map(|(name, v)| Ok((name.to_string(), self.literal(v)?)))
                    .collect::<Result<_>>()?,
            ),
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
