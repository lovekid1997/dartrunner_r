//! Ported from freezed 2.5.2: `lib/src/templates/abstract_template.dart`,
//! `lib/src/templates/concrete_template.dart` and `generateForData` of
//! `lib/src/freezed_generator.dart`.

use crate::Version;
use crate::copy_with::{CopyWith, ignore_json_key};
use crate::model::*;
use crate::prototypes::*;

/// `generateForAll`.
pub fn generate_for_all(version: Version) -> [String; 2] {
    [
        "T _$identity<T>(T value) => value;".to_owned(),
        format!(
            "\n\nfinal {PRIV_CONST_USED_ERROR_VAR_NAME} = UnsupportedError('{}');\n",
            priv_const_used_error_string(version)
        ),
    ]
}

/// `generateForData`.
pub fn generate_for_data(global: GlobalData, data: &Data) -> Vec<String> {
    let mut out = Vec::new();
    if data.generate_from_json {
        out.push(from_json(data));
    }
    let common = data.generate_copy_with.then(|| CopyWith {
        cloned_class_name: data.name.clone(),
        readable_properties: &data.readable_properties,
        cloneable_properties: &data.cloneable_properties,
        deep_cloneable_properties: common_deep_cloneable_properties(data),
        data,
        parent: None,
    });
    out.push(abstract_class(data, common.as_ref()));
    for constructor in &data.constructors {
        let copy_with = common.as_ref().map(|parent| CopyWith {
            cloned_class_name: format!("_{}", data.concrete_name(&constructor.redirected_name)),
            cloneable_properties: &constructor.implied_properties,
            readable_properties: &constructor.implied_properties,
            deep_cloneable_properties: constructor.cloneable_properties.clone(),
            data,
            parent: Some(parent),
        });
        let concrete = Concrete {
            constructor,
            data,
            global,
            copy_with: copy_with.as_ref(),
        };
        out.push(concrete.render());
    }
    out
}

/// `_getCommonDeepCloneableProperties`.
fn common_deep_cloneable_properties(data: &Data) -> Vec<DeepCloneableProperty> {
    let mut out = Vec::new();
    let Some(first) = data.constructors.first() else {
        return out;
    };
    for common in &data.cloneable_properties {
        let getter = data
            .readable_properties
            .iter()
            .find(|e| e.name == common.name);
        let deep = first
            .cloneable_properties
            .iter()
            .find(|e| e.name == common.name);
        if let (Some(getter), Some(deep)) = (getter, deep) {
            let nullable = match data.version {
                Version::V2_3_1 => common.flags.is_nullable,
                v if v > Version::V2_3_1 => {
                    deep.nullable || common.flags.is_nullable || getter.flags.is_nullable
                }
                _ => deep.nullable,
            };
            out.push(DeepCloneableProperty {
                nullable,
                ..deep.clone()
            });
        }
    }
    out
}

/// `Abstract.toString`.
fn abstract_class(data: &Data, copy_with: Option<&CopyWith<'_>>) -> String {
    let c = &data.constructors;
    let g = &data.generics_parameter;
    let mut properties = String::new();
    for p in &data.readable_properties {
        properties.push_str(&p.unimplemented_getter());
        if !p.is_final {
            properties.push_str(&p.unimplemented_setter());
        }
    }
    let throws = |enabled: bool, prototype: &dyn Fn() -> String| {
        if enabled {
            format!("{} => throw {PRIV_CONST_USED_ERROR_VAR_NAME};", prototype())
        } else {
            String::new()
        }
    };
    let members = [
        throws(data.when.when, &|| when_prototype(c)),
        throws(data.when.when_or_null, &|| when_or_null_prototype(c)),
        throws(data.when.maybe_when, &|| maybe_when_prototype(c)),
        throws(data.map.map, &|| map_prototype(c, g)),
        throws(data.map.map_or_null, &|| map_or_null_prototype(c, g)),
        throws(data.map.maybe_map, &|| maybe_map_prototype(c, g)),
        throws(data.generate_to_json, &|| {
            let doc = if data.version >= Version::V2_5_6 {
                format!("/// Serializes this {} to a JSON map.\n", data.name)
            } else {
                String::new()
            };
            format!(
                "{doc}Map<String, dynamic> toJson({})",
                to_json_parameters(g, data.generic_argument_factories)
            )
        }),
        copy_with
            .map(CopyWith::abstract_copy_with_getter)
            .unwrap_or_default(),
    ]
    .join("\n");
    format!(
        "/// @nodoc\nmixin _${}{} {{\n\n{properties}\n{members}\n}}\n\n{}\n\n{}\n",
        data.public(&data.name),
        data.generics_definition,
        copy_with
            .map(CopyWith::common_interface)
            .unwrap_or_default(),
        copy_with
            .map(CopyWith::common_concrete_impl)
            .unwrap_or_default(),
    )
}

/// `Concrete`.
struct Concrete<'a> {
    constructor: &'a ConstructorDetails,
    data: &'a Data,
    global: GlobalData,
    copy_with: Option<&'a CopyWith<'a>>,
}

impl Concrete<'_> {
    fn name(&self) -> String {
        format!("_{}", self.non_private_name())
    }

    fn non_private_name(&self) -> String {
        self.data.concrete_name(&self.constructor.redirected_name)
    }

    fn uses_json(&self) -> bool {
        self.data.generate_from_json || self.data.generate_to_json
    }

    fn has_diagnostics(&self) -> bool {
        self.global.has_diagnostics && self.data.generate_to_string
    }

    fn has_union_key_property(&self) -> bool {
        self.uses_json()
            && self.data.constructors.len() > 1
            && self
                .constructor
                .implied_properties
                .iter()
                .all(|e| e.name != self.data.union_key)
    }

    fn is_const(&self) -> &'static str {
        if self.constructor.is_const {
            "const"
        } else {
            ""
        }
    }

    fn render(&self) -> String {
        let c = self.constructor;
        let data = self.data;
        let g = &data.generics_parameter;
        let definition = &data.generics_definition;
        let name = self.name();
        let redirected = &c.redirected_name;
        let interface = self.copy_with.map(CopyWith::interface).unwrap_or_default();
        let concrete_impl = self
            .copy_with
            .map(|x| x.concrete_impl(&c.parameters))
            .unwrap_or_default();
        let members = [
            self.to_string_method(),
            self.debug_fill_properties(),
            self.operator_equal_method(),
            self.hash_code_method(),
            self.copy_with
                .map(CopyWith::concrete_copy_with_getter)
                .unwrap_or_default(),
            self.when(),
            self.when_or_null(),
            self.maybe_when(),
            self.map(),
            self.map_or_null(),
            self.maybe_map(),
            self.to_json(),
        ]
        .join("\n");
        let from_json_parameters = from_json_parameters(g, data.generic_argument_factories);
        let from_json_arguments = from_json_arguments(g, data.generic_argument_factories);
        let (concrete_from_json, redirected_from_json) = if data.generate_from_json {
            (
                format!(
                    "factory {name}.fromJson(Map<String, dynamic> json{from_json_parameters}) => _${}FromJson(json{from_json_arguments});",
                    self.non_private_name()
                ),
                format!(
                    "factory {redirected}.fromJson(Map<String, dynamic> json{from_json_parameters}) = {name}{g}.fromJson;"
                ),
            )
        } else {
            (String::new(), String::new())
        };
        let private_constructor = if data.should_use_extends {
            format!("{} {redirected}._(): super._();", self.is_const())
        } else {
            String::new()
        };
        let super_keyword = if data.should_use_extends {
            "extends"
        } else {
            "implements"
        };
        format!(
            "{interface}\n\n{concrete_impl}\n\n/// @nodoc\n{}\n{}\nclass {name}{definition} {} {{\n  {}\n\n  {concrete_from_json}\n\n{}\n\n{members}\n}}\n\n\nabstract class {redirected}{definition} {super_keyword} {}{g}{} {{\n  {} factory {redirected}({}) = {name}{g};\n  {private_constructor}\n\n  {redirected_from_json}\n\n{}\n{}\n}}\n",
            self.json_serializable(),
            c.decorators.join("\n"),
            self.concrete_super(),
            self.concrete_constructor(),
            self.properties(),
            data.name,
            self.interfaces(),
            self.is_const(),
            c.parameters.as_expanded_definition(),
            self.abstract_properties(),
            self.copy_with
                .map(CopyWith::abstract_copy_with_getter)
                .unwrap_or_default(),
        )
    }

    fn json_serializable(&self) -> String {
        let data = self.data;
        if self.constructor.has_json_serializable || !self.uses_json() {
            return String::new();
        }
        let mut params = Vec::new();
        if !data.generate_to_json {
            params.push("createToJson: false");
        }
        if !data.generate_from_json {
            params.push("createFactory: false");
        }
        if !data.generics_parameter.0.is_empty() && data.generic_argument_factories {
            params.push("genericArgumentFactories: true");
        }
        format!("@JsonSerializable({})", params.join(","))
    }

    fn concrete_constructor(&self) -> String {
        let c = self.constructor;
        let immutable = self.data.make_collections_immutable;
        let mut trailing: Vec<String> = c.asserts.iter().map(Assert::to_string).collect();
        if immutable {
            let collections = c
                .implied_properties
                .iter()
                .filter(|e| e.flags.is_list_map_or_set());
            trailing.extend(collections.map(|e| format!("_{} = {}", e.name, e.name)));
        }
        if self.has_union_key_property() {
            trailing.push(format!("$type = $type ?? '{}'", c.union_value));
        }
        if self.data.should_use_extends {
            trailing.push("super._()".to_owned());
        }
        let mut parameters = c.parameters.map(|p| {
            if immutable && p.flags.is_list_map_or_set() {
                p.clone()
            } else {
                p.to_local()
            }
        });
        if self.has_union_key_property() {
            let ty = Parameter {
                ty: Some("String?".to_owned()),
                name: "$type".to_owned(),
                default_value_source: None,
                is_required: false,
                is_final: true,
                flags: TypeFlags {
                    is_nullable: true,
                    ..TypeFlags::default()
                },
                decorators: Vec::new(),
                show_default_value: false,
                doc: String::new(),
                is_local: false,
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
            self.name()
        )
    }

    fn interfaces(&self) -> String {
        let c = self.constructor;
        let all = join(
            c.implements_decorators.iter().chain(&c.with_decorators),
            ", ",
        );
        if all.is_empty() {
            return String::new();
        }
        let separator = if self.data.should_use_extends {
            " implements "
        } else {
            ", "
        };
        format!("{separator}{all}")
    }

    fn concrete_super(&self) -> String {
        let mut mixins: Vec<&str> = Vec::new();
        if self.has_diagnostics() {
            mixins.push("DiagnosticableTreeMixin");
        }
        mixins.extend(self.constructor.with_decorators.iter().map(String::as_str));
        let mixins = if mixins.is_empty() {
            String::new()
        } else {
            format!(" with {}", mixins.join(","))
        };
        let target = format!(
            "{}{}",
            self.constructor.redirected_name, self.data.generics_parameter
        );
        if self.data.should_use_extends {
            format!("extends {target} {mixins}")
        } else {
            format!("{mixins} implements {target}")
        }
    }

    fn properties(&self) -> String {
        let mut lines: Vec<String> = Vec::new();
        for p in &self.constructor.implied_properties {
            let mut annotated = p.clone();
            annotated.decorators = vec!["@override".to_owned()];
            if p.default_value_source.is_some() && !p.has_json_key {
                annotated.decorators.push("@JsonKey()".to_owned());
            }
            annotated.decorators.extend(p.decorators.iter().cloned());
            let view = match p.flags {
                TypeFlags {
                    is_dart_list: true, ..
                } => "EqualUnmodifiableListView",
                TypeFlags {
                    is_dart_map: true, ..
                } => "EqualUnmodifiableMapView",
                TypeFlags {
                    is_dart_set: true, ..
                } => "EqualUnmodifiableSetView",
                _ => "",
            };
            if !self.data.make_collections_immutable || view.is_empty() {
                lines.push(annotated.to_string());
                continue;
            }
            let name = &p.name;
            let raw = Property {
                name: format!("_{name}"),
                decorators: Vec::new(),
                ..p.clone()
            };
            lines.push(raw.to_string());
            let check = if self.data.version >= Version::V2_3_0 {
                format!("if (_{name} is {view}) return _{name};\n  ")
            } else {
                String::new()
            };
            let ignore = "// ignore: implicit_dynamic_type";
            lines.push(annotated.getter(&if p.flags.is_nullable {
                format!(
                    " {{\n  final value = _{name};\n  if (value == null) return null;\n  {check}{ignore}\n  return {view}(value);\n}}\n"
                )
            } else {
                format!(" {{\n  {check}{ignore}\n  return {view}(_{name});\n}}\n")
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

    fn abstract_properties(&self) -> String {
        let mut out = String::new();
        for p in &self.constructor.implied_properties {
            let overrides = self
                .data
                .readable_properties
                .iter()
                .any(|e| e.name == p.name);
            if !overrides {
                out.push_str(&p.abstract_getter());
            } else if self.data.version >= Version::V2_5_6 {
                // The doc comment comes before `@override`.
                let mut annotated = p.clone();
                annotated.decorators.insert(0, "@override".to_owned());
                out.push_str(&annotated.abstract_getter());
            } else {
                out.push_str("@override ");
                out.push_str(&p.abstract_getter());
            }
            if !p.is_final {
                out.push_str(&p.abstract_setter());
            }
        }
        out
    }

    fn to_json(&self) -> String {
        let data = self.data;
        if !data.generate_to_json {
            return String::new();
        }
        let g = &data.generics_parameter;
        format!(
            "@override\nMap<String, dynamic> toJson({}) {{\n  return _${}ToJson{g}(this, {});\n}}",
            to_json_parameters(g, data.generic_argument_factories),
            self.non_private_name(),
            to_json_arguments(g, data.generic_argument_factories),
        )
    }

    fn debug_fill_properties(&self) -> String {
        if !self.has_diagnostics() {
            return String::new();
        }
        let ty = format!(
            "add(DiagnosticsProperty('type', '{}'))",
            self.constructor.escaped_name
        );
        let others = join(
            self.constructor
                .implied_properties
                .iter()
                .map(|e| format!("..add(DiagnosticsProperty('{0}', {0}))", e.name)),
            "",
        );
        // Before source_gen 2, `StyleFix.singleCascadeStatements` makes a
        // method call of a cascade with one section.
        let is_fixed = others.is_empty() && self.data.version < Version::V2_5_8;
        let dots = if is_fixed { "." } else { ".." };
        format!(
            "@override\nvoid debugFillProperties(DiagnosticPropertiesBuilder properties) {{\n  super.debugFillProperties(properties);\n  properties\n    {dots}{ty}\n    {others};\n}}\n"
        )
    }

    fn map(&self) -> String {
        if !self.data.map.map {
            return String::new();
        }
        format!(
            "@override\n{} {{\n  return {}(this);\n}}",
            map_prototype(&self.data.constructors, &self.data.generics_parameter),
            self.constructor.callback_name()
        )
    }

    fn map_or_null(&self) -> String {
        if !self.data.map.map_or_null {
            return String::new();
        }
        format!(
            "@override\n{} {{\n  return {}?.call(this);\n}}",
            map_or_null_prototype(&self.data.constructors, &self.data.generics_parameter),
            self.constructor.callback_name()
        )
    }

    fn maybe_map(&self) -> String {
        if !self.data.map.maybe_map {
            return String::new();
        }
        let callback = self.constructor.callback_name();
        format!(
            "@override\n{} {{\n  if ({callback} != null) {{\n    return {callback}(this);\n  }}\n  return orElse();\n}}",
            maybe_map_prototype(&self.data.constructors, &self.data.generics_parameter),
        )
    }

    /// A property hidden by a callback of the same name needs `this.`.
    fn callback_arguments(&self) -> String {
        let shadowed = |name: &str| {
            self.data
                .constructors
                .iter()
                .any(|c| c.callback_name() == name)
        };
        join(
            self.constructor.implied_properties.iter().map(|e| {
                if shadowed(&e.name) {
                    format!("this.{}", e.name)
                } else {
                    e.name.clone()
                }
            }),
            ",",
        )
    }

    fn when(&self) -> String {
        if !self.data.when.when {
            return String::new();
        }
        format!(
            "@override\n{} {{\n  return {}({});\n}}",
            when_prototype(&self.data.constructors),
            self.constructor.callback_name(),
            self.callback_arguments()
        )
    }

    fn when_or_null(&self) -> String {
        if !self.data.when.when_or_null {
            return String::new();
        }
        format!(
            "@override\n{} {{\n  return {}?.call({});\n}}",
            when_or_null_prototype(&self.data.constructors),
            self.constructor.callback_name(),
            self.callback_arguments()
        )
    }

    fn maybe_when(&self) -> String {
        if !self.data.when.maybe_when {
            return String::new();
        }
        let callback = self.constructor.callback_name();
        format!(
            "@override\n{} {{\n  if ({callback} != null) {{\n    return {callback}({});\n  }}\n  return orElse();\n}}",
            maybe_when_prototype(&self.data.constructors),
            self.callback_arguments()
        )
    }

    fn to_string_method(&self) -> String {
        if !self.data.generate_to_string {
            return String::new();
        }
        let parameters = if self.global.has_diagnostics {
            "{ DiagnosticLevel minLevel = DiagnosticLevel.info }"
        } else {
            ""
        };
        let properties = join(
            self.constructor.implied_properties.iter().map(|p| {
                if self.data.version >= Version::V2_3_3 {
                    let label = p.name.replace('$', "\\$");
                    format!("{label}: {}", wrap_class_field(&p.name))
                } else {
                    format!("{0}: ${0}", p.name)
                }
            }),
            ", ",
        );
        format!(
            "@override\nString toString({parameters}) {{\n  return '{}({properties})';\n}}\n",
            self.constructor.escaped_name
        )
    }

    fn operator_equal_method(&self) -> String {
        if !self.data.generate_equal {
            return String::new();
        }
        let mut comparisons = vec![
            "other.runtimeType == runtimeType".to_owned(),
            format!("other is {}{}", self.name(), self.data.generics_parameter),
        ];
        for p in &self.constructor.implied_properties {
            let target = if p.name == "other" { "this." } else { "" };
            let name = self.stored_name(p);
            comparisons.push(if p.flags.is_possibly_dart_collection {
                format!("const DeepCollectionEquality().equals(other.{name}, {target}{name})")
            } else {
                format!(
                    "(identical(other.{0}, {target}{name}) || other.{name} == {target}{name})",
                    p.name
                )
            });
        }
        format!(
            "@override\nbool operator ==({other} other) {{\n  return identical(this, other) || ({});\n}}\n",
            comparisons.join("&&"),
            other = if self.data.version >= Version::V2_4_6 {
                "Object"
            } else {
                "dynamic"
            },
        )
    }

    /// The field that holds the raw value of [p].
    fn stored_name(&self, p: &Property) -> String {
        if self.data.make_collections_immutable && p.flags.is_list_map_or_set() {
            format!("_{}", p.name)
        } else {
            p.name.clone()
        }
    }

    fn hash_code_method(&self) -> String {
        if !self.data.generate_equal {
            return String::new();
        }
        let json_key = if self.uses_json() {
            ignore_json_key(self.data.version)
        } else {
            ""
        };
        let mut hashed = vec!["runtimeType".to_owned()];
        hashed.extend(self.constructor.implied_properties.iter().map(|p| {
            if p.flags.is_possibly_dart_collection {
                format!(
                    "const DeepCollectionEquality().hash({})",
                    self.stored_name(p)
                )
            } else {
                p.name.clone()
            }
        }));
        let value = match hashed.len() {
            1 => "runtimeType.hashCode".to_owned(),
            2..20 => format!("Object.hash({})", hashed.join(",")),
            _ => format!("Object.hashAll([{}])", hashed.join(",")),
        };
        format!("{json_key}\n@override\nint get hashCode => {value};\n")
    }
}
