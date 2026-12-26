//! Ported from freezed 3.0.0: `lib/src/templates/copy_with.dart`.

use anyhow::{Context, Result};

use super::model::*;
use crate::Version;

pub const IGNORE_JSON_KEY: &str = "@JsonKey(includeFromJson: false, includeToJson: false)";

pub struct CopyWith<'a> {
    pub cloned_class_name: String,
    pub cloneable_properties: Vec<&'a Property>,
    pub readable_properties: Vec<&'a Property>,
    pub deep_cloneable_properties: Vec<DeepCloneableProperty>,
    pub parents: &'a [String],
    pub data: &'a Class,
    pub parent: Option<&'a CopyWith<'a>>,
}

/// `interfaceNameFrom`.
fn interface_name_from(name: &str) -> String {
    match name.strip_prefix('_') {
        Some(rest) => format!("_${rest}CopyWith"),
        None => format!("${name}CopyWith"),
    }
}

fn cloner_interface_for(p: &DeepCloneableProperty) -> String {
    let name = interface_name_from(&p.type_name);
    format!("{name}{}", p.generic_parameters.append("$Res"))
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

    /// `_copyWithDocs`.
    fn docs(&self) -> String {
        format!(
            "/// Create a copy of {}\n/// with the given fields replaced by the non-null parameter values.",
            self.data.name
        )
    }

    /// The cloned class with its type arguments.
    fn cloned(&self) -> String {
        format!("{}{}", self.cloned_class_name, self.data.generics_parameter)
    }

    /// `_maybeOverride`.
    fn maybe_override(&self, text: &str, doc: &str) -> String {
        let is_override = self.parent.is_some_and(|p| {
            self.data.version < Version::V3_0_2 || !p.cloneable_properties.is_empty()
        });
        let annotation = if is_override { "@override " } else { "" };
        format!("{doc}{annotation}{text}")
    }

    /// `_deepCopyInterface`.
    pub fn interface(&self) -> String {
        let g = &self.data.generics_parameter;
        let (cloned, name) = (self.cloned(), self.abstract_class_name());
        let parent = self.parent.map(CopyWith::abstract_class_name);
        let parents = self.parents.iter().map(|p| interface_name_from(p));
        let implements = parent.into_iter().chain(parents);
        let implements = join(implements.map(|p| format!("{p}{}", g.append("$Res"))), ", ");
        let implements = if implements.is_empty() {
            implements
        } else {
            format!("implements {implements}")
        };
        let callable = format!(
            "  factory {name}({cloned} value, $Res Function({cloned}) _then) = {};\n{}\n\n{}",
            self.impl_class_name(),
            self.copy_with_prototype(),
            self.abstract_deep_copy_methods()
        );
        let (leading, body) = if self.data.version < Version::V3_0_2 {
            ("abstract mixin ", callable)
        } else if !self.cloneable_properties.is_empty() {
            ("abstract mixin ", format!("{callable}\n"))
        } else {
            let constructor = format!("{name}({cloned} _, $Res Function({cloned}) __);");
            ("", constructor)
        };
        format!(
            "/// @nodoc\n{leading}class {name}{} {implements} {{\n{body}\n}}",
            self.data.generics_definition.append("$Res"),
        )
    }

    pub fn getter(&self, needs_cast: bool) -> String {
        if self.cloneable_properties.is_empty() {
            return String::new();
        }
        let cloned = self.cloned();
        let cast = if needs_cast {
            format!(" as {cloned}")
        } else {
            String::new()
        };
        let generics = self.data.generics_parameter.append(&cloned);
        self.maybe_override(
            &format!(
                "{IGNORE_JSON_KEY}\n@pragma('vm:prefer-inline')\n{}{generics} get copyWith => {}{generics}(this{cast}, _$identity);\n",
                self.abstract_class_name(),
                self.impl_class_name(),
            ),
            &format!("{}\n", self.docs()),
        )
    }

    /// The start of the class behind `copyWith`, until its fields.
    fn impl_head(&self) -> String {
        let (cloned, name) = (self.cloned(), self.impl_class_name());
        format!(
            "/// @nodoc\nclass {name}{}\n    implements {}{} {{\n  {name}(this._self, this._then);\n\n  final {cloned} _self;\n  final $Res Function({cloned}) _then;\n\n",
            self.data.generics_definition.append("$Res"),
            self.abstract_class_name(),
            self.data.generics_parameter.append("$Res"),
        )
    }

    pub fn common_concrete_impl(&self) -> Result<String> {
        let data = self.data;
        if data.version >= Version::V3_0_2 && self.cloneable_properties.is_empty() {
            return Ok(String::new());
        }
        let mut copy_with = String::new();
        if !self.cloneable_properties.is_empty() || data.copy_with_target.is_some() {
            let body = if let Some(target) = &data.copy_with_target {
                let name = match &target.name {
                    Some(name) => format!("{}.{name}", data.name),
                    None => data.name.clone(),
                };
                self.copy_with_method_body(&target.parameters, &name)?
            } else {
                let named = self.cloneable_properties.iter().map(|e| Parameter {
                    ty: e.ty,
                    text: Some(e.text.clone()),
                    name: e.name.clone(),
                    default_value_source: None,
                    is_required: false,
                    is_final: false,
                    flags: e.flags,
                    decorators: e.decorators.clone(),
                    show_default_value: false,
                    doc: e.doc.clone(),
                    form: Form::Normal,
                    raw_ty: e.ty,
                    writes_final: false,
                });
                let parameters = Parameters {
                    named: named.collect(),
                    ..Parameters::default()
                };
                self.copy_with_method_body(&parameters, "_self.copyWith")?
            };
            copy_with = format!(
                "@pragma('vm:prefer-inline') @override {} {body}",
                self.concrete_copy_with_prototype()
            );
        }
        Ok(format!(
            "{}{}\n{copy_with}\n{}\n}}\n",
            self.impl_head(),
            self.docs(),
            self.deep_copy_methods()
        ))
    }

    /// The class with the `copyWith` and the cloneable properties.
    pub fn concrete_impl(&self, parameters: &Parameters) -> Result<String> {
        let copy_with = if self.cloneable_properties.is_empty() {
            String::new()
        } else {
            let body = self.copy_with_method_body(parameters, &self.cloned())?;
            let prototype = self.concrete_copy_with_prototype();
            self.maybe_override(
                &format!("@pragma('vm:prefer-inline') {prototype} {body}"),
                &format!("{}\n", self.docs()),
            )
        };
        Ok(format!(
            "{}{copy_with}\n\n{}\n}}",
            self.impl_head(),
            self.deep_copy_methods()
        ))
    }

    fn abstract_deep_copy_methods(&self) -> String {
        let mut out = String::new();
        for p in &self.deep_cloneable_properties {
            let is_override = self
                .parent
                .is_some_and(|s| s.deep_cloneable_properties.iter().any(|c| c.name == p.name));
            let leading = if is_override { "@override " } else { "" };
            let suffix = if p.nullable { "?" } else { "" };
            let interface = cloner_interface_for(p);
            out.push_str(&format!("{leading}{interface}{suffix} get {};", p.name));
        }
        out
    }

    /// `_copyWithPrototype('call')`.
    fn copy_with_prototype(&self) -> String {
        if self.cloneable_properties.is_empty() {
            return String::new();
        }
        let parameters = (self.cloneable_properties.iter())
            .map(|p| format!("{} {} {}", p.decorators.concat(), p.text, p.name));
        let parameters = join(parameters, ",");
        self.maybe_override(
            &format!("@useResult\n$Res call({{\n{parameters}\n}});\n"),
            "",
        )
    }

    fn concrete_copy_with_prototype(&self) -> String {
        let parameters = self.cloneable_properties.iter().map(|p| {
            let default = default_value(p.flags.is_nullable);
            format!("Object? {} = {default},", p.name)
        });
        format!("$Res call({{{}}})", join(parameters, ""))
    }

    fn copy_with_method_body(&self, parameters: &Parameters, return_type: &str) -> Result<String> {
        let mut arguments = String::new();
        for p in (parameters.required_positional.iter()).chain(&parameters.optional_positional) {
            arguments.push_str(&self.parameter_to_value(p)?);
        }
        for p in &parameters.named {
            arguments.push_str(&format!("{}: {}", p.name, self.parameter_to_value(p)?));
        }
        Ok(format!(
            "{{\n  return _then({return_type}(\n{arguments}\n  ));\n}}"
        ))
    }

    fn parameter_to_value(&self, p: &Parameter) -> Result<String> {
        // Omitting an unstored positional parameter would shift the others.
        if self.data.version >= Version::V4_0_2
            && !(self.cloneable_properties.iter()).any(|e| e.name == p.name)
        {
            return Ok(format!(
                "{},",
                p.default_value_source.as_deref().unwrap_or("null")
            ));
        }
        let compares_types = self.data.version >= Version::V3_0_5;
        let getter = (self.readable_properties.iter())
            .chain(&self.cloneable_properties)
            .find(|e| e.name == p.name)
            .with_context(|| format!("`copyWith` cannot read `{}`", p.name))?;
        // Only the class itself sees the raw collection.
        let is_raw = self.parent.is_some()
            && p.flags.is_list_map_or_set()
            && self.data.as_unmodifiable_collections
            && (self.data.version < Version::V4_0_0 || getter.is_synthetic);
        let underscore = if is_raw { "_" } else { "" };
        let differs = if compares_types {
            getter.ty != p.ty
        } else {
            Some(getter.text.as_str()) != p.text.as_deref()
        };
        let bang = if differs { "!" } else { "" };
        let text = p.text.as_deref();
        let needs_cast = if compares_types {
            !p.flags.is_dart_object
        } else {
            !matches!(text, None | Some("Object?" | "Object"))
        };
        let cast = if needs_cast {
            let text = text.unwrap_or("dynamic");
            format!("// ignore: cast_nullable_to_non_nullable\nas {text}")
        } else {
            String::new()
        };
        let name = &p.name;
        let default = default_value(p.flags.is_nullable);
        Ok(format!(
            "{default} == {name} ? _self.{underscore}{name}{bang} : {name} {cast},"
        ))
    }

    fn deep_copy_methods(&self) -> String {
        let mut out = String::new();
        for p in &self.deep_cloneable_properties {
            let name = &p.name;
            let interface = cloner_interface_for(p);
            let (question, bang, early_return) = if p.nullable {
                let early = format!("  if (_self.{name} == null) {{\n    return null;\n  }}\n");
                ("?", "!", early)
            } else {
                ("", "", String::new())
            };
            out.push_str(&format!(
                "{}\n@override\n@pragma('vm:prefer-inline')\n{interface}{question} get {name} {{\n  {early_return}\n  return {interface}(_self.{name}{bang}, (value) {{\n    return _then(_self.copyWith({name}: value));\n  }});\n}}",
                self.docs()
            ));
        }
        out
    }
}
