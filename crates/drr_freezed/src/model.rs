//! Ported from freezed 2.5.2: `lib/src/models.dart`,
//! `lib/src/templates/parameter_template.dart` and
//! `lib/src/templates/properties.dart`.

use std::fmt;

use crate::Version;

/// `privConstUsedErrorString`.
pub fn priv_const_used_error_string(version: Version) -> String {
    let anchor = if version >= Version::V2_4_7 {
        "adding-getters-and-methods-to-our-models"
    } else {
        "custom-getters-and-methods"
    };
    format!("{PRIV_CONST_USED_ERROR_STRING}{anchor}")
}

const PRIV_CONST_USED_ERROR_STRING: &str = "It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#";
pub const PRIV_CONST_USED_ERROR_VAR_NAME: &str = "_privateConstructorUsedError";

/// `StringX.public`.
fn public(name: &str) -> &str {
    name.strip_prefix('_').unwrap_or(name)
}

/// `GenericsDefinitionTemplate` (separator `,`): names with their bounds.
#[derive(Clone, Debug, Default)]
pub struct GenericsDefinition(pub Vec<String>);

/// `GenericsParameterTemplate` (separator `, `): names only.
#[derive(Clone, Debug, Default)]
pub struct GenericsParameter(pub Vec<String>);

impl GenericsDefinition {
    pub fn append(&self, generic: &str) -> Self {
        let mut v = self.0.clone();
        v.push(generic.to_owned());
        Self(v)
    }
}

impl GenericsParameter {
    pub fn append(&self, generic: &str) -> Self {
        let mut v = self.0.clone();
        v.push(generic.to_owned());
        Self(v)
    }
}

impl Data {
    /// `StringX.public`, new in 2.4.3.
    pub fn public<'n>(&self, name: &'n str) -> &'n str {
        if self.version >= Version::V2_4_3 {
            public(name)
        } else {
            name
        }
    }

    /// The class behind [redirected], without the leading `_`.
    pub fn concrete_name(&self, redirected: &str) -> String {
        if self.version >= Version::V2_4_3 {
            format!("${}Impl", public(redirected))
        } else {
            format!("${redirected}")
        }
    }
}

impl fmt::Display for GenericsDefinition {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        if self.0.is_empty() {
            return Ok(());
        }
        write!(f, "<{}>", self.0.join(","))
    }
}

impl fmt::Display for GenericsParameter {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        if self.0.is_empty() {
            return Ok(());
        }
        write!(f, "<{}>", self.0.join(", "))
    }
}

/// What the generator needs to know about a Dart type.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct TypeFlags {
    pub is_nullable: bool,
    pub is_dart_list: bool,
    pub is_dart_map: bool,
    pub is_dart_set: bool,
    pub is_possibly_dart_collection: bool,
    pub is_dart_object: bool,
}

impl TypeFlags {
    pub fn is_list_map_or_set(self) -> bool {
        self.is_dart_list || self.is_dart_map || self.is_dart_set
    }
}

/// `Parameter`; `is_local` marks the subclass `LocalParameter` (`this.x`).
#[derive(Clone, Debug)]
pub struct Parameter {
    /// `None` is written as `dynamic`.
    pub ty: Option<String>,
    pub name: String,
    pub default_value_source: Option<String>,
    pub is_required: bool,
    pub is_final: bool,
    pub flags: TypeFlags,
    pub decorators: Vec<String>,
    pub show_default_value: bool,
    pub doc: String,
    pub is_local: bool,
}

impl Parameter {
    /// `LocalParameter.fromParameter`.
    pub fn to_local(&self) -> Parameter {
        Parameter {
            is_local: true,
            show_default_value: true,
            ..self.clone()
        }
    }
}

impl fmt::Display for Parameter {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        if !self.decorators.is_empty() {
            write!(f, "{} ", self.decorators.concat())?;
        }
        if self.is_required {
            f.write_str("required ")?;
        }
        if self.is_local {
            write!(f, "this.{}", self.name)?;
        } else {
            if self.is_final {
                f.write_str("final ")?;
            }
            write!(
                f,
                " {} {}",
                self.ty.as_deref().unwrap_or("dynamic"),
                self.name
            )?;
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
    pub fn map(&self, f: impl Fn(&Parameter) -> Parameter) -> Parameters {
        Parameters {
            required_positional: self.required_positional.iter().map(&f).collect(),
            optional_positional: self.optional_positional.iter().map(&f).collect(),
            named: self.named.iter().map(&f).collect(),
        }
    }

    /// `asExpandedDefinition`.
    pub fn as_expanded_definition(&self) -> Parameters {
        self.map(|p| Parameter {
            show_default_value: false,
            is_local: false,
            ..p.clone()
        })
    }
}

pub fn join<T: fmt::Display>(items: impl IntoIterator<Item = T>, separator: &str) -> String {
    let mut out = String::new();
    for (i, item) in items.into_iter().enumerate() {
        if i > 0 {
            out.push_str(separator);
        }
        out.push_str(&item.to_string());
    }
    out
}

impl fmt::Display for Parameters {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        f.write_str(&join(&self.required_positional, ", "))?;
        if !self.required_positional.is_empty()
            && (!self.optional_positional.is_empty() || !self.named.is_empty())
        {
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

/// `Property`.
#[derive(Clone, Debug)]
pub struct Property {
    pub ty: String,
    pub name: String,
    pub is_final: bool,
    pub flags: TypeFlags,
    pub decorators: Vec<String>,
    pub default_value_source: Option<String>,
    pub has_json_key: bool,
    pub doc: String,
}

impl Property {
    /// `Property.fromParameter`.
    pub fn from_parameter(p: &Parameter) -> Property {
        Property {
            ty: p.ty.clone().unwrap_or_else(|| "dynamic".to_owned()),
            name: p.name.clone(),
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
            self.doc, self.ty, self.name
        )
    }

    pub fn unimplemented_getter(&self) -> String {
        self.getter(&format!(" => throw {PRIV_CONST_USED_ERROR_VAR_NAME};"))
    }

    pub fn abstract_getter(&self) -> String {
        self.getter(";")
    }

    fn setter(&self, body: &str) -> String {
        let decorators = self.decorators.concat();
        format!(
            "{}{decorators} set {}({} value){body}",
            self.doc, self.name, self.ty
        )
    }

    pub fn unimplemented_setter(&self) -> String {
        self.setter(&format!(" => throw {PRIV_CONST_USED_ERROR_VAR_NAME};"))
    }

    pub fn abstract_setter(&self) -> String {
        self.setter(";")
    }
}

impl fmt::Display for Property {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        let leading = if self.is_final { "final " } else { "" };
        let decorators = self.decorators.concat();
        write!(
            f,
            "{}{decorators} {leading} {} {};",
            self.doc, self.ty, self.name
        )
    }
}

#[derive(Clone, Debug)]
pub struct DeepCloneableProperty {
    pub name: String,
    pub type_name: String,
    pub nullable: bool,
    pub generic_parameters: GenericsParameter,
}

/// `AssertTemplate`.
#[derive(Clone, Debug)]
pub struct Assert {
    pub eval: String,
    pub message: Option<String>,
}

impl fmt::Display for Assert {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match &self.message {
            Some(message) => write!(f, "assert({}, '{message}')", self.eval),
            None => write!(f, "assert({})", self.eval),
        }
    }
}

#[derive(Clone, Debug)]
pub struct ConstructorDetails {
    pub name: String,
    pub union_value: String,
    pub is_const: bool,
    pub redirected_name: String,
    pub parameters: Parameters,
    pub implied_properties: Vec<Property>,
    pub is_default: bool,
    pub is_fallback: bool,
    pub has_json_serializable: bool,
    pub escaped_name: String,
    pub with_decorators: Vec<String>,
    pub implements_decorators: Vec<String>,
    pub decorators: Vec<String>,
    pub cloneable_properties: Vec<DeepCloneableProperty>,
    pub asserts: Vec<Assert>,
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

#[derive(Clone, Copy, Debug)]
pub struct MapConfig {
    pub map: bool,
    pub map_or_null: bool,
    pub maybe_map: bool,
}

#[derive(Clone, Copy, Debug)]
pub struct WhenConfig {
    pub when: bool,
    pub when_or_null: bool,
    pub maybe_when: bool,
}

/// `Data` with the `CommonProperties` of its constructors.
#[derive(Clone, Debug)]
pub struct Data {
    pub version: Version,
    pub name: String,
    pub union_key: String,
    pub generate_copy_with: bool,
    pub generate_equal: bool,
    pub generate_to_string: bool,
    pub map: MapConfig,
    pub when: WhenConfig,
    pub generate_from_json: bool,
    pub generate_to_json: bool,
    pub make_collections_immutable: bool,
    pub constructors: Vec<ConstructorDetails>,
    pub generics_definition: GenericsDefinition,
    pub generics_parameter: GenericsParameter,
    pub should_use_extends: bool,
    pub generic_argument_factories: bool,
    /// Properties that have a getter in the abstract class.
    pub readable_properties: Vec<Property>,
    /// Properties that are visible on `copyWith`.
    pub cloneable_properties: Vec<Property>,
}

#[derive(Clone, Copy, Debug)]
pub struct GlobalData {
    pub has_json: bool,
    pub has_diagnostics: bool,
}
