//! Ported from freezed 2.5.2: `lib/src/templates/prototypes.dart` and
//! `lib/src/templates/from_json_template.dart`.

use crate::model::*;

/// `wrapClassField`.
pub fn wrap_class_field(name: &str) -> String {
    if name.contains('$') {
        format!("${{{name}}}")
    } else {
        format!("${name}")
    }
}

#[derive(Clone, Copy)]
struct Union<'a> {
    are_callbacks_required: bool,
    is_return_type_nullable: bool,
    name: &'a str,
}

const fn union(
    name: &str,
    are_callbacks_required: bool,
    is_return_type_nullable: bool,
) -> Union<'_> {
    Union {
        are_callbacks_required,
        is_return_type_nullable,
        name,
    }
}

pub fn when_prototype(c: &[ConstructorDetails]) -> String {
    union_prototype(c, union("when", true, false), when_parameters)
}

pub fn when_or_null_prototype(c: &[ConstructorDetails]) -> String {
    union_prototype(c, union("whenOrNull", false, true), when_parameters)
}

pub fn maybe_when_prototype(c: &[ConstructorDetails]) -> String {
    union_prototype(c, union("maybeWhen", false, false), when_parameters)
}

pub fn map_prototype(c: &[ConstructorDetails], g: &GenericsParameter) -> String {
    union_prototype(c, union("map", true, false), |c| map_parameters(c, g))
}

pub fn map_or_null_prototype(c: &[ConstructorDetails], g: &GenericsParameter) -> String {
    union_prototype(c, union("mapOrNull", false, true), |c| map_parameters(c, g))
}

pub fn maybe_map_prototype(c: &[ConstructorDetails], g: &GenericsParameter) -> String {
    union_prototype(c, union("maybeMap", false, false), |c| map_parameters(c, g))
}

fn map_parameters(constructor: &ConstructorDetails, generics: &GenericsParameter) -> Parameters {
    Parameters {
        required_positional: vec![Parameter {
            name: "value".to_owned(),
            ty: Some(format!("{}{generics}", constructor.redirected_name)),
            default_value_source: None,
            is_required: false,
            is_final: false,
            flags: TypeFlags::default(),
            decorators: Vec::new(),
            show_default_value: false,
            doc: String::new(),
            is_local: false,
        }],
        ..Parameters::default()
    }
}

/// All parameters become positional: a callback takes the values in order.
fn when_parameters(constructor: &ConstructorDetails) -> Parameters {
    let p = &constructor.parameters;
    let required = p.required_positional.iter().map(|e| Parameter {
        is_final: false,
        ..e.clone()
    });
    let optional = p.optional_positional.iter().map(|e| Parameter {
        is_final: false,
        show_default_value: false,
        ..e.clone()
    });
    let named = p.named.iter().map(|e| Parameter {
        is_required: false,
        is_final: false,
        show_default_value: false,
        ..e.clone()
    });
    Parameters {
        required_positional: required.chain(optional).chain(named).collect(),
        ..Parameters::default()
    }
}

fn union_prototype(
    constructors: &[ConstructorDetails],
    union: Union<'_>,
    parameters_of: impl Fn(&ConstructorDetails) -> Parameters,
) -> String {
    let return_type = if union.is_return_type_nullable {
        "TResult?"
    } else {
        "TResult"
    };
    let mut out = format!(
        "@optionalTypeArgs {return_type} {}<TResult extends Object?>(",
        union.name
    );
    let mut named: Vec<String> = Vec::new();
    for c in constructors {
        // `CallbackParameter.toString`.
        let required = if !c.is_default && union.are_callbacks_required {
            "required "
        } else {
            ""
        };
        let nullable = if union.are_callbacks_required {
            ""
        } else {
            "?"
        };
        let callback = format!(
            "{required}{return_type} Function({}){nullable}  {}",
            parameters_of(c),
            c.callback_name()
        );
        if c.is_default {
            out.push_str(&callback);
            out.push(',');
        } else {
            named.push(callback);
        }
    }
    let has_or_else = !union.are_callbacks_required && !union.is_return_type_nullable;
    if !named.is_empty() || has_or_else {
        out.push('{');
        if !named.is_empty() {
            out.push_str(&named.join(","));
            out.push(',');
        }
        if has_or_else {
            out.push_str(&format!("required {return_type} orElse(),"));
        }
        out.push('}');
    }
    out.push(')');
    out
}

fn json_list(
    g: &GenericsParameter,
    enabled: bool,
    prefix: &str,
    f: impl Fn(&str) -> String,
) -> String {
    if !enabled {
        return String::new();
    }
    format!("{prefix}{}", join(g.0.iter().map(|t| f(t)), ","))
}

pub fn to_json_parameters(g: &GenericsParameter, enabled: bool) -> String {
    json_list(g, enabled, "", |t| {
        format!("Object? Function({t}) toJson{t}")
    })
}

pub fn to_json_arguments(g: &GenericsParameter, enabled: bool) -> String {
    json_list(g, enabled, "", |t| format!("toJson{t}"))
}

pub fn from_json_parameters(g: &GenericsParameter, enabled: bool) -> String {
    json_list(g, enabled, ",", |t| {
        format!("{t} Function(Object?) fromJson{t}")
    })
}

pub fn from_json_arguments(g: &GenericsParameter, enabled: bool) -> String {
    json_list(g, enabled, ",", |t| format!("fromJson{t}"))
}

/// `FromJson.toString`.
pub fn from_json(data: &Data) -> String {
    let g = &data.generics_parameter;
    let args = from_json_arguments(g, data.generic_argument_factories);
    let key = &data.union_key;
    let name = &data.name;
    let content = if let [only] = data.constructors.as_slice() {
        format!("return {}{g}.fromJson(json{args});", only.redirected_name)
    } else {
        let mut cases = String::new();
        for c in data.constructors.iter().filter(|c| !c.is_fallback) {
            cases.push_str(&format!(
                "        case '{}':\n          return {}{g}.fromJson(json{args});\n        ",
                c.union_value, c.redirected_name
            ));
        }
        // `singleWhereOrNull`: no fallback when several constructors match.
        let mut fallbacks = data.constructors.iter().filter(|c| c.is_fallback);
        let default_case = match (fallbacks.next(), fallbacks.next()) {
            (Some(c), None) => format!("return {}{g}.fromJson(json{args});", c.redirected_name),
            _ => format!(
                "throw CheckedFromJsonException(json, '{key}', '{name}', 'Invalid union type \"${{json['{key}']}}\"!');"
            ),
        };
        format!(
            "        switch (json['{key}']) {{\n          {cases}\n          default:\n            {default_case}\n        }}\n      "
        )
    };
    format!(
        "{name}{g} _${}FromJson{}(Map<String, dynamic> json{}) {{\n{content}\n}}\n",
        data.public(name),
        data.generics_definition,
        from_json_parameters(g, data.generic_argument_factories),
    )
}
