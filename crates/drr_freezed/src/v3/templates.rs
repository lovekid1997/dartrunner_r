//! Ported from freezed 3.0.0: `lib/src/templates/abstract_template.dart`,
//! `lib/src/templates/concrete_template.dart`,
//! `lib/src/templates/from_json_template.dart` and `_generateForData` of
//! `lib/src/freezed_generator.dart`.

use anyhow::{Result, bail};

use super::copy_with::{CopyWith, IGNORE_JSON_KEY};
use super::model::*;
use super::patterns::patterns;
use crate::Version;
use crate::prototypes::{
    from_json_arguments, from_json_parameters, to_json_arguments, to_json_parameters,
    wrap_class_field,
};

/// `_generateForData`.
pub fn generate_for_data(global: GlobalData, data: &Class, out: &mut Vec<String>) -> Result<()> {
    if data.from_json {
        out.push(from_json(data)?);
    }
    let has_common = data.copy_with.unwrap_or_else(|| {
        data.version >= Version::V3_0_2 || !data.cloneable_properties.is_empty()
    });
    let common = has_common.then(|| CopyWith {
        cloned_class_name: data.name.clone(),
        readable_properties: data.readable_properties.iter().collect(),
        cloneable_properties: data.cloneable_properties.iter().collect(),
        deep_cloneable_properties: common_deep_cloneable_properties(data),
        parents: &data.parents,
        data,
        parent: None,
    });
    out.push(abstract_class(global, data, common.as_ref())?);
    if data.version >= Version::V3_1_0 {
        out.push(patterns(data));
    }
    for constructor in &data.constructors {
        let has_copy_with =
            (data.copy_with).unwrap_or(constructor.parameters.all().next().is_some());
        let copy_with = has_copy_with.then(|| CopyWith {
            cloned_class_name: constructor.redirected_name.clone(),
            cloneable_properties: constructor.properties.iter().collect(),
            readable_properties: (constructor.properties.iter())
                .filter(|e| e.is_synthetic)
                .collect(),
            deep_cloneable_properties: constructor.deep_cloneable_properties.clone(),
            parents: &[],
            data,
            parent: common.as_ref(),
        });
        let concrete = Concrete {
            constructor,
            data,
            global,
            copy_with: copy_with.as_ref(),
        };
        out.push(concrete.render()?);
    }
    Ok(())
}

/// `_getCommonDeepCloneableProperties`.
fn common_deep_cloneable_properties(data: &Class) -> Vec<DeepCloneableProperty> {
    let first = match data.constructors.first() {
        Some(first) => &first.deep_cloneable_properties,
        None => &data.target_deep_cloneable,
    };
    let deep = data.cloneable_properties.iter().filter_map(|common| {
        let mut getters = data.readable_properties.iter();
        let getter = getters.find(|e| e.name == common.name)?;
        let mut deep = first.iter();
        let deep = deep.find(|e| e.name == common.name)?;
        Some(DeepCloneableProperty {
            nullable: deep.nullable || common.flags.is_nullable || getter.flags.is_nullable,
            ..deep.clone()
        })
    });
    deep.collect()
}

/// `Abstract.toString`.
fn abstract_class(
    global: GlobalData,
    data: &Class,
    copy_with: Option<&CopyWith<'_>>,
) -> Result<String> {
    let needs_getters = data.to_json || copy_with.is_some() || data.as_string || data.equal;
    let mut properties = String::new();
    let readable = data.readable_properties.iter();
    let needs_getters = needs_getters && data.version < Version::V4_0_1;
    for p in readable.filter(|e| needs_getters || e.is_synthetic) {
        properties.push_str(&p.getter(";"));
        if !p.is_final {
            properties.push_str(&p.abstract_setter());
        }
    }
    let is_diagnosticable = global.has_diagnostics
        && data.version >= Version::V3_0_1
        && (data.as_string || data.version < Version::V3_0_5);
    let interfaces = if is_diagnosticable {
        " implements DiagnosticableTreeMixin"
    } else {
        ""
    };
    let methods = Methods {
        data,
        global,
        properties: data.readable_properties.iter().collect(),
        name: &data.name,
        escaped_name: &data.escaped_name(),
        is_mixin: true,
    };
    let (interface, concrete) = match copy_with {
        Some(c) => (c.interface(), c.common_concrete_impl()?),
        None => Default::default(),
    };
    Ok(format!(
        "/// @nodoc\nmixin _${}{}{interfaces} {{\n\n{properties}\n{}\n{}\n}}\n\n{interface}\n{concrete}\n",
        public(&data.name),
        data.generics_definition,
        copy_with.map(|c| c.getter(true)).unwrap_or_default(),
        methods.render(),
    ))
}

/// `Concrete`.
struct Concrete<'a> {
    constructor: &'a ConstructorDetails,
    data: &'a Class,
    global: GlobalData,
    copy_with: Option<&'a CopyWith<'a>>,
}

impl Concrete<'_> {
    fn has_union_key_property(&self) -> bool {
        let mut properties = self.constructor.properties.iter();
        self.data.uses_json()
            && self.data.constructors.len() > 1
            && properties.all(|e| e.name != self.data.union_key)
    }

    fn is_unmodifiable(&self, flags: TypeFlags) -> bool {
        self.data.as_unmodifiable_collections && flags.is_list_map_or_set()
    }

    fn render(&self) -> Result<String> {
        let (c, data) = (self.constructor, self.data);
        if !c.is_synthetic {
            return Ok(String::new());
        }
        let name = &c.redirected_name;
        let methods = Methods {
            data,
            global: self.global,
            properties: c.properties.iter().collect(),
            name,
            escaped_name: &c.escaped_name,
            is_mixin: false,
        };
        let (interface, concrete) = match self.copy_with {
            Some(x) => (x.interface(), x.concrete_impl(&c.parameters)?),
            None => Default::default(),
        };
        Ok(format!(
            "/// @nodoc\n{}\n{}\nclass {name}{} {} {{\n  {}\n  {}\n\n{}\n\n{}\n{}\n}}\n\n{interface}\n{concrete}\n",
            self.json_serializable(),
            c.decorators.join("\n"),
            data.generics_definition,
            self.super_clauses(),
            self.concrete_constructor(),
            self.json_constructor(),
            self.properties(),
            self.copy_with.map(|c| c.getter(false)).unwrap_or_default(),
            methods.render(),
        ))
    }

    fn json_serializable(&self) -> String {
        let data = self.data;
        if self.constructor.has_json_serializable || !data.uses_json() {
            return String::new();
        }
        let mut params = Vec::new();
        if !data.to_json {
            params.push("createToJson: false");
        }
        if !data.from_json {
            params.push("createFactory: false");
        }
        if !data.generics_parameter.0.is_empty() && data.generic_argument_factories {
            params.push("genericArgumentFactories: true");
        }
        format!("@JsonSerializable({})", params.join(","))
    }

    fn is_const(&self) -> &'static str {
        if self.constructor.is_const {
            "const"
        } else {
            ""
        }
    }

    fn concrete_constructor(&self) -> String {
        let c = self.constructor;
        // A named parameter with the name of a positional one of `._()`.
        let as_super = |p: &Parameter, is_named: bool| {
            let call = self.data.super_call.as_ref();
            is_named && call.is_some_and(|s| s.positional.contains(&p.name))
        };
        let is_synthetic =
            |name: &str| (c.properties.iter()).any(|e| e.name == name && e.is_synthetic);
        let form = |p: &Parameter, is_named: bool| {
            if self.is_unmodifiable(p.flags) {
                Form::Normal
            } else if is_synthetic(&p.name) {
                Form::Local
            } else if as_super(p, is_named) {
                Form::Super
            } else {
                Form::Normal
            }
        };
        let mut parameters = c.parameters.map(|p, is_named| Parameter {
            form: form(p, is_named),
            ..p.clone()
        });
        let named = parameters.named.iter();
        let already_set: Vec<&str> = named
            .filter(|p| p.form == Form::Super)
            .map(|p| p.name.as_str())
            .collect();

        let mut trailing: Vec<String> = c.asserts.iter().map(Assert::to_string).collect();
        let collections = c.properties.iter().filter(|e| e.is_synthetic);
        let collections = collections.filter(|e| self.is_unmodifiable(e.flags));
        trailing.extend(collections.map(|e| format!("_{0} = {0}", e.name)));
        if self.has_union_key_property() {
            trailing.push(format!("$type = $type ?? '{}'", c.union_value));
        }
        if let Some(call) = &self.data.super_call {
            let is_new = |name: &&String| !already_set.contains(&name.as_str());
            let positional = call.positional.iter().filter(is_new).cloned();
            let named = call.named.iter().filter(is_new);
            let named = named.filter(|name| c.parameters.all().any(|p| p.name == **name));
            let params = positional.chain(named.map(|p| format!("{p}: {p}")));
            let dot = if call.name.is_empty() { "" } else { "." };
            trailing.push(format!("super{dot}{}({})", call.name, join(params, ", ")));
        }
        if self.has_union_key_property() {
            let ty = Parameter {
                ty: dartr_element::TypeId::DYNAMIC,
                text: Some("String?".to_owned()),
                name: "$type".to_owned(),
                default_value_source: None,
                is_required: false,
                is_final: true,
                flags: TypeFlags::default(),
                decorators: Vec::new(),
                show_default_value: false,
                doc: String::new(),
                form: Form::Normal,
                raw_ty: dartr_element::TypeId::DYNAMIC,
                writes_final: self.data.version < Version::V4_0_0,
            };
            if parameters.optional_positional.is_empty() {
                parameters.named.push(ty);
            } else {
                parameters.optional_positional.push(ty);
            }
        }
        let trailing = if trailing.is_empty() {
            String::new()
        } else {
            format!(": {}", trailing.join(","))
        };
        format!(
            "{} {}({parameters}){trailing};",
            self.is_const(),
            c.redirected_name
        )
    }

    /// `_concreteSuper`.
    fn super_clauses(&self) -> String {
        let (c, data) = (self.constructor, self.data);
        let class = format!("{}{}", data.name, data.generics_parameter);
        let mut mixins: Vec<&str> = Vec::new();
        if self.global.has_diagnostics && data.as_string {
            mixins.push("DiagnosticableTreeMixin");
        }
        mixins.extend(c.with_decorators.iter().map(String::as_str));
        let mut interfaces: Vec<&str> = Vec::new();
        let mut clauses = Vec::new();
        if data.super_call.is_some() {
            clauses.push(format!("extends {class}"));
        } else {
            interfaces.push(&class);
        }
        interfaces.extend(c.implements_decorators.iter().map(String::as_str));
        if !mixins.is_empty() {
            clauses.push(format!("with {}", mixins.join(", ")));
        }
        if !interfaces.is_empty() {
            clauses.push(format!("implements {}", interfaces.join(", ")));
        }
        clauses.join(" ")
    }

    fn properties(&self) -> String {
        let mut lines: Vec<String> = Vec::new();
        for p in self
            .constructor
            .properties
            .iter()
            .filter(|e| e.is_synthetic)
        {
            let mut annotated = p.clone();
            annotated.decorators.clear();
            let mut common = self.data.readable_properties.iter();
            if common.any(|e| e.name == p.name) {
                annotated.decorators.push("@override".to_owned());
            }
            if p.default_value_source.is_some() && !p.has_json_key {
                annotated.decorators.push("@JsonKey()".to_owned());
            }
            annotated.decorators.extend(p.decorators.iter().cloned());
            if !self.is_unmodifiable(p.flags) {
                lines.push(annotated.to_string());
                continue;
            }
            let view = if p.flags.is_dart_list {
                "EqualUnmodifiableListView"
            } else if p.flags.is_dart_map {
                "EqualUnmodifiableMapView"
            } else {
                "EqualUnmodifiableSetView"
            };
            let name = &p.name;
            let raw = Property {
                name: format!("_{name}"),
                decorators: Vec::new(),
                ..p.clone()
            };
            lines.push(raw.to_string());
            let check = format!(
                "if (_{name} is {view}) return _{name};\n  // ignore: implicit_dynamic_type"
            );
            lines.push(annotated.getter(&if p.flags.is_nullable {
                format!(
                    " {{\n  final value = _{name};\n  if (value == null) return null;\n  {check}\n  return {view}(value);\n}}\n"
                )
            } else {
                format!(" {{\n  {check}\n  return {view}(_{name});\n}}\n")
            }));
        }
        let properties = lines.join("\n");
        if self.has_union_key_property() {
            return format!(
                "{properties}\n\n@JsonKey(name: '{}')\nfinal String $type;\n",
                self.data.union_key
            );
        }
        properties
    }

    fn json_constructor(&self) -> String {
        let data = self.data;
        if !data.from_json {
            return String::new();
        }
        let (name, g) = (&self.constructor.redirected_name, &data.generics_parameter);
        format!(
            "factory {name}.fromJson(Map<String, dynamic> json{}) => _${}FromJson(json{});",
            from_json_parameters(g, data.generic_argument_factories),
            public(name),
            from_json_arguments(g, data.generic_argument_factories),
        )
    }
}

/// `methods`: what the mixin and the generated classes both have.
struct Methods<'a> {
    data: &'a Class,
    global: GlobalData,
    properties: Vec<&'a Property>,
    name: &'a str,
    escaped_name: &'a str,
    is_mixin: bool,
}

impl Methods<'_> {
    fn render(&self) -> String {
        format!(
            "{}\n{}\n{}\n{}\n{}\n",
            self.to_json(),
            self.debug_fill_properties(),
            self.operator_equal(),
            self.hash_code(),
            self.to_string_method()
        )
    }

    fn to_json(&self) -> String {
        let data = self.data;
        if !data.to_json || (self.is_mixin && data.constructors.is_empty()) {
            return String::new();
        }
        let g = &data.generics_parameter;
        let parameters = to_json_parameters(g, data.generic_argument_factories);
        if self.is_mixin {
            return format!(
                "  /// Serializes this {} to a JSON map.\n  Map<String, dynamic> toJson({parameters});\n",
                data.name
            );
        }
        format!(
            "@override\nMap<String, dynamic> toJson({parameters}) {{\n  return _${}ToJson{g}(this, {});\n}}",
            public(self.name),
            to_json_arguments(g, data.generic_argument_factories),
        )
    }

    fn debug_fill_properties(&self) -> String {
        if !self.global.has_diagnostics || !self.data.as_string {
            return String::new();
        }
        let properties = self.properties.iter();
        let this = self.this();
        let diagnostics =
            properties.map(|e| format!("..add(DiagnosticsProperty('{0}', {this}{0}))", e.name));
        let super_call = if self.data.version < Version::V3_0_1 {
            "  super.debugFillProperties(properties);\n"
        } else {
            ""
        };
        format!(
            "@override\nvoid debugFillProperties(DiagnosticPropertiesBuilder properties) {{\n{super_call}  {}properties\n    ..add(DiagnosticsProperty('type', '{}'))\n    {};\n}}\n",
            self.this_declaration(),
            self.escaped_name,
            join(diagnostics, "")
        )
    }

    /// Since 4.0.1, the mixin reads its properties through a local `_this`.
    fn uses_this(&self) -> bool {
        self.is_mixin && self.data.version >= Version::V4_0_1
    }

    fn this(&self) -> &'static str {
        if self.uses_this() { "_this." } else { "" }
    }

    /// `_thisDeclaration` and the two spaces behind it.
    fn this_declaration(&self) -> String {
        if self.data.version < Version::V4_0_1 {
            return String::new();
        }
        if !self.uses_this() || self.properties.is_empty() {
            return "  ".to_owned();
        }
        format!(
            "final _this = this as {}{};\n  ",
            self.data.name, self.data.generics_parameter
        )
    }

    /// The field that holds the raw value of [p].
    fn stored_name(&self, p: &Property) -> String {
        let is_raw = self.data.as_unmodifiable_collections
            && !self.is_mixin
            && (self.data.version < Version::V4_0_0 || p.is_synthetic);
        let underscore = if is_raw && p.flags.is_list_map_or_set() {
            "_"
        } else {
            ""
        };
        format!("{underscore}{}", p.name)
    }

    fn operator_equal(&self) -> String {
        if !self.data.equal {
            return String::new();
        }
        let mut comparisons = vec![
            "other.runtimeType == runtimeType".to_owned(),
            format!("other is {}{}", self.name, self.data.generics_parameter),
        ];
        if self.data.has_super_equal {
            comparisons.push("super == other".to_owned());
        }
        for p in &self.properties {
            let target = if self.uses_this() {
                "_this."
            } else if p.name == "other" {
                "this."
            } else {
                ""
            };
            let name = self.stored_name(p);
            // Since 4.0.1, `other` is read through its getters.
            let other = if self.data.version >= Version::V4_0_1 {
                &p.name
            } else {
                &name
            };
            comparisons.push(if p.flags.is_possibly_dart_collection {
                format!("const DeepCollectionEquality().equals(other.{other}, {target}{name})")
            } else {
                format!(
                    "(identical(other.{other}, {target}{name}) || other.{other} == {target}{name})"
                )
            });
        }
        format!(
            "@override\nbool operator ==(Object other) {{\n  {}return identical(this, other) || ({});\n}}\n",
            self.this_declaration(),
            comparisons.join("&&")
        )
    }

    fn hash_code(&self) -> String {
        if !self.data.equal {
            return String::new();
        }
        let json_key = if self.data.uses_json() {
            IGNORE_JSON_KEY
        } else {
            ""
        };
        let mut hashed = vec!["runtimeType".to_owned()];
        if self.data.has_super_hash_code {
            hashed.push("super.hashCode".to_owned());
        }
        hashed.extend(self.properties.iter().map(|p| {
            if p.flags.is_possibly_dart_collection {
                let name = self.stored_name(p);
                format!("const DeepCollectionEquality().hash({}{name})", self.this())
            } else {
                format!("{}{}", self.this(), p.name)
            }
        }));
        let value = match hashed.len() {
            1 => "runtimeType.hashCode".to_owned(),
            2..20 => format!("Object.hash({})", hashed.join(",")),
            _ => format!("Object.hashAll([{}])", hashed.join(",")),
        };
        if self.data.version >= Version::V4_0_1 && hashed.len() > 1 {
            let this = self.this_declaration();
            return format!(
                "{json_key}\n@override\nint get hashCode {{\n  {this}return {value};\n}}\n"
            );
        }
        format!("{json_key}\n@override\nint get hashCode => {value};\n")
    }

    fn to_string_method(&self) -> String {
        if !self.data.as_string {
            return String::new();
        }
        let parameters = if self.global.has_diagnostics {
            "{ DiagnosticLevel minLevel = DiagnosticLevel.info }"
        } else {
            ""
        };
        let properties = self.properties.iter().map(|p| {
            let label = p.name.replace('$', "\\$");
            if self.uses_this() {
                format!("{label}: ${{_this.{}}}", p.name)
            } else {
                format!("{label}: {}", wrap_class_field(&p.name))
            }
        });
        format!(
            "@override\nString toString({parameters}) {{\n  {}return '{}({})';\n}}\n",
            self.this_declaration(),
            self.escaped_name,
            join(properties, ", ")
        )
    }
}

/// `FromJson.toString`.
fn from_json(data: &Class) -> Result<String> {
    let name = &data.name;
    // A part cannot annotate a class of the user.
    if data.constructors.is_empty() {
        return Ok(String::new());
    }
    let mut constructors = data.constructors.iter();
    let conflict = constructors.find(|c| public(&c.redirected_name) == public(name));
    if let Some(conflict) = conflict {
        if data.constructors.len() == 1 {
            return Ok(String::new());
        }
        bail!(
            "Could not generate _${name}FromJson because both {name} and {} would want to generate it.",
            conflict.redirected_name
        );
    }
    let g = &data.generics_parameter;
    let args = from_json_arguments(g, data.generic_argument_factories);
    let key = &data.union_key;
    let content = if let [only] = data.constructors.as_slice() {
        format!(
            "    return {}{g}.fromJson(\n      json{args}\n    );",
            only.redirected_name
        )
    } else {
        let mut cases = String::new();
        for c in data.constructors.iter().filter(|c| !c.is_fallback) {
            cases.push_str(&format!(
                "        case '{}':\n          return {}{g}.fromJson(\n            json{args}\n          );\n        ",
                c.union_value, c.redirected_name
            ));
        }
        // `singleWhereOrNull`: no fallback when several constructors match.
        let mut fallbacks = data.constructors.iter().filter(|c| c.is_fallback);
        let default_case = match (fallbacks.next(), fallbacks.next()) {
            (Some(c), None) => format!(
                "return {}{g}.fromJson(\n  json{args}\n);",
                c.redirected_name
            ),
            _ => format!(
                "throw CheckedFromJsonException(\n  json,\n  '{key}',\n  '{name}',\n  'Invalid union type \"${{json['{key}']}}\"!'\n);"
            ),
        };
        format!(
            "        switch (json['{key}']) {{\n          {cases}\n          default:\n            {default_case}\n        }}\n      "
        )
    };
    Ok(format!(
        "{name}{g} _${}FromJson{}(\n  Map<String, dynamic> json{}\n) {{\n{content}\n}}\n",
        public(name),
        data.generics_definition,
        from_json_parameters(g, data.generic_argument_factories),
    ))
}
