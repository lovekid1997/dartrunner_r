//! Code as code_builder writes it, with imports that get their prefix last.

pub use drr_core::emit::{link, reference, sequence};

/// `refer(name).call(positional, named, types)`.
pub fn call(
    target: &str,
    types: &[String],
    positional: &[String],
    named: &[(String, String)],
) -> String {
    let types: Vec<&str> = types.iter().map(String::as_str).collect();
    let positional: Vec<&str> = positional.iter().map(String::as_str).collect();
    let named: Vec<(&str, String)> = named.iter().map(|(n, v)| (&**n, v.clone())).collect();
    drr_core::emit::call(target, &types, &positional, &named)
}

/// `TypeReference` with type arguments.
pub fn with_types(name: &str, types: &[String]) -> String {
    if types.is_empty() {
        return name.to_owned();
    }
    format!("{name}<{}>", types.join(", "))
}
