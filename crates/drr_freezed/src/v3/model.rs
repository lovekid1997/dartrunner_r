//! Ported from freezed 3.0.0: `lib/src/models.dart`,
//! `lib/src/templates/parameter_template.dart` and
//! `lib/src/templates/properties.dart`.

use std::fmt;

use dartr_element::TypeId;

use crate::Version;
pub use crate::model::{
    Assert, DeepCloneableProperty, GenericsDefinition, GenericsParameter, GlobalData, MapConfig,
    TypeFlags, WhenConfig, join,
};

/// `StringX.public`.
pub fn public(name: &str) -> &str {
    name.strip_prefix('_').unwrap_or(name)
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Form {
    Normal,
    /// `LocalParameter`: `this.x`.
    Local,
    /// `SuperParameter`: `super.x`.
    Super,
}

#[derive(Clone, Debug)]
pub struct Parameter {
    pub ty: TypeId,
    /// `None` is written as `dynamic`.
    pub text: Option<String>,
    pub name: String,
    pub default_value_source: Option<String>,
    pub is_required: bool,
    pub is_final: bool,
    pub flags: TypeFlags,
    pub decorators: Vec<String>,
    pub show_default_value: bool,
    pub doc: String,
    pub form: Form,
    /// The type as declared: `ty` can be an equal type with another alias.
    pub raw_ty: TypeId,
    /// Before 4.0.0, `final` is written.
    pub writes_final: bool,
}

impl fmt::Display for Parameter {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        if !self.decorators.is_empty() {
            write!(f, "{} ", self.decorators.concat())?;
        }
        if self.is_required {
            f.write_str("required ")?;
        }
        match self.form {
            Form::Local => write!(f, "this.{}", self.name)?,
            Form::Super => write!(f, "super.{}", self.name)?,
            Form::Normal => {
                if self.is_final && self.writes_final {
                    f.write_str("final ")?;
                }
                let text = self.text.as_deref().unwrap_or("dynamic");
                write!(f, " {text} {}", self.name)?;
            }
        }
        if let (true, Some(default)) = (self.show_default_value, &self.default_value_source) {
            write!(f, " = {default}")?;
        }
        Ok(())
    }
}

/// `ParametersTemplate`.
#[derive(Clone, Debug, Default)]
pub struct Parameters {
    pub required_positional: Vec<Parameter>,
    pub optional_positional: Vec<Parameter>,
    pub named: Vec<Parameter>,
}

impl Parameters {
    /// `allParameters`.
    pub fn all(&self) -> impl Iterator<Item = &Parameter> {
        self.required_positional
            .iter()
            .chain(&self.optional_positional)
            .chain(&self.named)
    }

    pub fn map(&self, f: impl Fn(&Parameter, bool) -> Parameter) -> Parameters {
        let map = |list: &[Parameter], is_named| list.iter().map(|p| f(p, is_named)).collect();
        Parameters {
            required_positional: map(&self.required_positional, false),
            optional_positional: map(&self.optional_positional, false),
            named: map(&self.named, true),
        }
    }
}

impl fmt::Display for Parameters {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        f.write_str(&join(&self.required_positional, ", "))?;
        let has_others = !self.optional_positional.is_empty() || !self.named.is_empty();
        if !self.required_positional.is_empty() && has_others {
            f.write_str(", ")?;
        }
        if !self.optional_positional.is_empty() {
            write!(f, "[{}]", join(&self.optional_positional, ", "))?;
        }
        if !self.named.is_empty() {
            write!(f, "{{{}}}", join(&self.named, ", "))?;
        }
        Ok(())
    }
}

#[derive(Clone, Debug)]
pub struct Property {
    pub ty: TypeId,
    pub text: String,
    pub name: String,
    /// Whether freezed writes the field.
    pub is_synthetic: bool,
    pub is_final: bool,
    pub flags: TypeFlags,
    pub decorators: Vec<String>,
    pub default_value_source: Option<String>,
    pub has_json_key: bool,
    pub doc: String,
}

impl Property {
    /// `Property.fromParameter`.
    pub fn from_parameter(p: &Parameter, is_synthetic: bool) -> Property {
        Property {
            ty: p.ty,
            text: p.text.clone().unwrap_or_else(|| "dynamic".to_owned()),
            name: p.name.clone(),
            is_synthetic,
            is_final: p.is_final,
            flags: p.flags,
            decorators: p.decorators.clone(),
            default_value_source: p.default_value_source.clone(),
            has_json_key: false,
            doc: p.doc.clone(),
        }
    }

    /// `asGetter(body)` / `Getter.toString`.
    pub fn getter(&self, body: &str) -> String {
        let decorators = self.decorators.concat();
        format!(
            "{}{decorators} {} get {}{body}",
            self.doc, self.text, self.name
        )
    }

    /// `abstractSetter`.
    pub fn abstract_setter(&self) -> String {
        let decorators = self.decorators.concat();
        format!(
            "{}{decorators} set {}({} value);",
            self.doc, self.name, self.text
        )
    }
}

impl fmt::Display for Property {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        let leading = if self.is_final { "final " } else { "" };
        let decorators = self.decorators.concat();
        write!(
            f,
            "{}{decorators} {leading} {} {};",
            self.doc, self.text, self.name
        )
    }
}

#[derive(Clone, Debug)]
pub struct ConstructorDetails {
    pub name: String,
    pub union_value: String,
    pub is_const: bool,
    pub redirected_name: String,
    pub parameters: Parameters,
    pub properties: Vec<Property>,
    pub is_default: bool,
    pub is_fallback: bool,
    pub has_json_serializable: bool,
    pub escaped_name: String,
    pub with_decorators: Vec<String>,
    pub implements_decorators: Vec<String>,
    pub decorators: Vec<String>,
    pub deep_cloneable_properties: Vec<DeepCloneableProperty>,
    pub asserts: Vec<Assert>,
    /// Whether freezed writes the class.
    pub is_synthetic: bool,
}

impl ConstructorDetails {
    /// `constructorNameToCallbackName`.
    pub fn callback_name(&self) -> &str {
        if self.name.is_empty() {
            "$default"
        } else {
            &self.name
        }
    }
}

/// `ConstructorInvocation`: the name and the parameters of `MyClass._(...)`, or of
/// the primary constructor.
#[derive(Clone, Debug)]
pub struct SuperCall {
    pub name: String,
    pub positional: Vec<String>,
    pub named: Vec<String>,
}

/// `CopyWithTarget`: the constructor that `copyWith` calls in a class without
/// factory constructors.
#[derive(Clone, Debug)]
pub struct CopyWithTarget {
    pub parameters: Parameters,
    pub name: Option<String>,
}

/// `Class` with its `ClassConfig`.
#[derive(Clone, Debug)]
pub struct Class {
    pub version: Version,
    pub name: String,
    pub is_sealed: bool,
    pub union_key: String,
    pub copy_with: Option<bool>,
    pub equal: bool,
    pub as_string: bool,
    pub from_json: bool,
    pub to_json: bool,
    pub as_unmodifiable_collections: bool,
    pub generic_argument_factories: bool,
    pub map: MapConfig,
    pub when: WhenConfig,
    pub constructors: Vec<ConstructorDetails>,
    pub generics_definition: GenericsDefinition,
    pub generics_parameter: GenericsParameter,
    pub super_call: Option<SuperCall>,
    pub copy_with_target: Option<CopyWithTarget>,
    /// Since 4.0.2, a class without factories has the deep copies of the target.
    pub target_deep_cloneable: Vec<DeepCloneableProperty>,
    /// Properties that have a getter in the mixin.
    pub readable_properties: Vec<Property>,
    /// Properties that are visible on `copyWith`.
    pub cloneable_properties: Vec<Property>,
    /// The names of the classes whose `copyWith` this one also implements.
    pub parents: Vec<String>,
    /// The names behind `extends`, `implements` and `with`.
    pub super_types: Vec<String>,
    pub has_super_equal: bool,
    pub has_super_hash_code: bool,
}

impl Class {
    /// `escapedName`.
    pub fn escaped_name(&self) -> String {
        let mut out = self.name.replace('$', "\\$");
        if !self.generics_parameter.0.is_empty() {
            let names = self.generics_parameter.0.iter().map(|e| format!("${e}"));
            out.push_str(&format!("<{}>", join(names, ", ")));
        }
        out
    }

    pub fn uses_json(&self) -> bool {
        self.from_json || self.to_json
    }
}
