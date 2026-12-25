//! Ported from freezed 2.5.2: `lib/src/templates/copy_with.dart`.

use crate::Version;
use crate::model::*;

pub struct CopyWith<'a> {
    pub cloned_class_name: String,
    pub cloneable_properties: &'a [Property],
    pub readable_properties: &'a [Property],
    pub deep_cloneable_properties: Vec<DeepCloneableProperty>,
    pub data: &'a Data,
    pub parent: Option<&'a CopyWith<'a>>,
}

/// `interfaceNameFrom`.
fn interface_name_from(name: &str) -> String {
    match name.strip_prefix('_') {
        Some(rest) => format!("_${rest}CopyWith"),
        None => format!("${name}CopyWith"),
    }
}

/// The `@JsonKey` of members that are not part of the JSON.
pub fn ignore_json_key(version: Version) -> &'static str {
    if version >= Version::V2_5_5 {
        "@JsonKey(includeFromJson: false, includeToJson: false)"
    } else {
        "@JsonKey(ignore: true)"
    }
}

fn default_value(is_nullable: bool) -> &'static str {
    if is_nullable { "freezed" } else { "null" }
}

impl CopyWith<'_> {
    fn abstract_class_name(&self) -> String {
        interface_name_from(&self.cloned_class_name)
    }

    fn impl_class_name(&self) -> String {
        format!("_{}Impl", self.abstract_class_name())
    }

    /// `_copyWithDocs`, new in 2.5.6.
    fn docs(&self) -> String {
        if self.data.version < Version::V2_5_6 {
            return String::new();
        }
        format!(
            "/// Create a copy of {}\n/// with the given fields replaced by the non-null parameter values.\n",
            self.data.name
        )
    }

    /// The cloned class with its type arguments.
    fn cloned(&self) -> String {
        format!("{}{}", self.cloned_class_name, self.data.generics_parameter)
    }

    /// The parent, when it has a `copyWith`.
    fn super_class(&self) -> Option<&CopyWith<'_>> {
        self.parent.filter(|p| !p.cloneable_properties.is_empty())
    }

    fn maybe_override(&self, text: &str) -> String {
        if self.super_class().is_some() {
            format!("@override {text}")
        } else {
            text.to_owned()
        }
    }

    pub fn interface(&self) -> String {
        self.deep_copy_interface(false)
    }

    pub fn common_interface(&self) -> String {
        self.deep_copy_interface(true)
    }

    fn deep_copy_interface(&self, append_generic_to_factory: bool) -> String {
        let g = &self.data.generics_parameter;
        let cloned = self.cloned();
        let name = self.abstract_class_name();
        let implements = match self.super_class() {
            Some(p) => format!("implements {}{}", p.abstract_class_name(), g.append("$Res")),
            None => String::new(),
        };
        let mut impl_generics = g.append("$Res");
        if append_generic_to_factory {
            impl_generics = impl_generics.append(&cloned);
        }
        let prototype = self.copy_with_prototype();
        let methods = self.abstract_deep_copy_methods();
        format!(
            "/// @nodoc\nabstract class {name}{} {implements} {{\n  factory {name}({cloned} value, $Res Function({cloned}) then) = {}{impl_generics};\n{prototype}\n\n{methods}\n}}",
            self.data.generics_definition.append("$Res"),
            self.impl_class_name(),
        )
    }

    pub fn abstract_copy_with_getter(&self) -> String {
        if self.cloneable_properties.is_empty() {
            return String::new();
        }
        let cloned = self.cloned();
        let getter = self.maybe_override(&format!(
            "{}\n{}{} get copyWith => throw {PRIV_CONST_USED_ERROR_VAR_NAME};\n",
            ignore_json_key(self.data.version),
            self.abstract_class_name(),
            self.data.generics_parameter.append(&cloned),
        ));
        format!("{}{getter}", self.docs())
    }

    pub fn concrete_copy_with_getter(&self) -> String {
        if self.cloneable_properties.is_empty() {
            return String::new();
        }
        let generics = self.data.generics_parameter.append(&self.cloned());
        format!(
            "{}{}\n@override\n@pragma('vm:prefer-inline')\n{}{generics} get copyWith => {}{generics}(this, _$identity);\n",
            self.docs(),
            ignore_json_key(self.data.version),
            self.abstract_class_name(),
            self.impl_class_name(),
        )
    }

    pub fn common_concrete_impl(&self) -> String {
        let g = &self.data.generics_parameter;
        let name = self.impl_class_name();
        let mut copy_with = String::new();
        if !self.cloneable_properties.is_empty() {
            let named = self.cloneable_properties.iter().map(|e| Parameter {
                decorators: e.decorators.clone(),
                name: e.name.clone(),
                is_final: false,
                // The raw collection is not visible through the interface.
                flags: TypeFlags {
                    is_dart_list: false,
                    is_dart_map: false,
                    is_dart_set: false,
                    ..e.flags
                },
                show_default_value: false,
                is_required: false,
                default_value_source: None,
                ty: Some(e.ty.clone()),
                doc: e.doc.clone(),
                is_local: false,
            });
            let parameters = Parameters {
                named: named.collect(),
                ..Parameters::default()
            };
            let body = self.copy_with_method_body(&parameters, "_value.copyWith", "as $Val");
            copy_with = format!(
                "@pragma('vm:prefer-inline') @override {} {body}",
                self.concrete_copy_with_prototype()
            );
        }
        format!(
            "/// @nodoc\nclass {name}{} implements {}{} {{\n  {name}(this._value, this._then);\n\n  // ignore: unused_field\n  final $Val _value;\n  // ignore: unused_field\n  final $Res Function($Val) _then;\n\n{}{copy_with}\n{}\n}}\n",
            self.data
                .generics_definition
                .append("$Res")
                .append(&format!("$Val extends {}", self.cloned())),
            self.abstract_class_name(),
            g.append("$Res"),
            self.docs(),
            self.deep_copy_methods(false),
        )
    }

    /// The callable class with the `copyWith` and the cloneable properties.
    /// Only for a [`CopyWith`] that has a parent.
    pub fn concrete_impl(&self, parameters: &Parameters) -> String {
        let g = &self.data.generics_parameter;
        let cloned = self.cloned();
        let name = self.impl_class_name();
        let parent = self
            .parent
            .map(CopyWith::impl_class_name)
            .unwrap_or_default();
        format!(
            "/// @nodoc\nclass {name}{} extends {parent}{} implements {}{} {{\n  {name}({cloned} _value, $Res Function({cloned}) _then)\n      : super(_value, _then);\n\n\n{}{}\n\n{}\n}}",
            self.data.generics_definition.append("$Res"),
            g.append("$Res").append(&cloned),
            self.abstract_class_name(),
            g.append("$Res"),
            self.docs(),
            self.copy_with_method(parameters),
            self.deep_copy_methods(true),
        )
    }

    fn abstract_deep_copy_methods(&self) -> String {
        let mut out = String::new();
        for p in &self.deep_cloneable_properties {
            let overrides = self
                .super_class()
                .is_some_and(|s| s.deep_cloneable_properties.iter().any(|c| c.name == p.name));
            let leading = if overrides { "@override " } else { "" };
            let suffix = if p.nullable { "?" } else { "" };
            out.push_str(&format!(
                "{leading}{}{suffix} get {};",
                cloner_interface_for(p),
                p.name
            ));
        }
        out
    }

    /// `_copyWithPrototype('call')`.
    fn copy_with_prototype(&self) -> String {
        if self.cloneable_properties.is_empty() {
            return String::new();
        }
        let parameters = join(
            self.cloneable_properties
                .iter()
                .map(|p| format!("{} {} {}", p.decorators.concat(), p.ty, p.name)),
            ",",
        );
        self.maybe_override(&format!("@useResult\n$Res call({{\n{parameters}\n}});\n"))
    }

    fn concrete_copy_with_prototype(&self) -> String {
        let parameters = join(
            self.cloneable_properties.iter().map(|p| {
                format!(
                    "Object? {} = {},",
                    p.name,
                    default_value(p.flags.is_nullable)
                )
            }),
            "",
        );
        format!("$Res call({{{parameters}}})")
    }

    fn copy_with_method(&self, parameters: &Parameters) -> String {
        if self.cloneable_properties.is_empty() {
            return String::new();
        }
        let body = self.copy_with_method_body(parameters, &self.cloned(), "");
        format!(
            "@pragma('vm:prefer-inline') @override {} {body}",
            self.concrete_copy_with_prototype()
        )
    }

    fn copy_with_method_body(
        &self,
        parameters: &Parameters,
        return_type: &str,
        cast: &str,
    ) -> String {
        let mut arguments = String::new();
        for p in parameters
            .required_positional
            .iter()
            .chain(&parameters.optional_positional)
        {
            arguments.push_str(&self.parameter_to_value(p));
        }
        for p in &parameters.named {
            arguments.push_str(&format!("{}: {}", p.name, self.parameter_to_value(p)));
        }
        format!("{{\n  return _then({return_type}(\n{arguments}\n  ){cast});\n}}")
    }

    fn parameter_to_value(&self, p: &Parameter) -> String {
        let ty = p.ty.as_deref();
        let mut property = p.name.clone();
        if self.parent.is_some()
            && p.flags.is_list_map_or_set()
            && self.data.make_collections_immutable
        {
            property = format!("_{property}");
        }
        // Every cloneable property is also readable.
        let getter = self.readable_properties.iter().find(|e| e.name == p.name);
        let bang = if self.data.version >= Version::V2_3_0
            && getter.is_some_and(|e| Some(e.ty.as_str()) != ty)
        {
            "!"
        } else {
            ""
        };
        let mut assignment = format!("{} ", p.name);
        if let Some(ty) = ty
            && ty != "Object?"
            && ty != "Object"
        {
            assignment.push_str(&format!(
                "// ignore: cast_nullable_to_non_nullable\nas {ty}"
            ));
        }
        format!(
            "{} == {} ? _value.{property}{bang} : {assignment},",
            default_value(p.flags.is_nullable),
            p.name
        )
    }

    fn deep_copy_methods(&self, is_concrete: bool) -> String {
        // A concrete class only overrides what the shared interface does not
        // define, or defines as nullable while this class does not.
        let properties = self.deep_cloneable_properties.iter().filter(|p| {
            let Some(parent) = self.parent else {
                return true;
            };
            parent
                .deep_cloneable_properties
                .iter()
                .find(|s| s.name == p.name)
                .is_none_or(|s| self.data.version >= Version::V2_3_1 && s.nullable && !p.nullable)
        });
        let mut out = String::new();
        for p in properties {
            let name = &p.name;
            let interface = cloner_interface_for(p);
            let (question, bang, early_return) = if p.nullable {
                let early = format!("  if (_value.{name} == null) {{\n    return null;\n  }}\n");
                ("?", "!", early)
            } else {
                ("", "", String::new())
            };
            let cast = if is_concrete { "" } else { "as $Val" };
            out.push_str(&self.docs());
            out.push_str(&format!(
                "@override\n@pragma('vm:prefer-inline')\n{interface}{question} get {name} {{\n  {early_return}\n  return {interface}(_value.{name}{bang}, (value) {{\n    return _then(_value.copyWith({name}: value) {cast});\n  }});\n}}"
            ));
        }
        out
    }
}

fn cloner_interface_for(p: &DeepCloneableProperty) -> String {
    format!(
        "{}{}",
        interface_name_from(&p.type_name),
        p.generic_parameters.append("$Res")
    )
}
