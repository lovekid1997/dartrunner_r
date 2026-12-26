//! `map` and `when`, back since 3.1.0. Ported from freezed 3.1.0:
//! `lib/src/templates/pattern_template.dart`.

use super::model::*;

struct Method<'a> {
    name: &'a str,
    doc: &'a str,
    are_callbacks_required: bool,
    is_return_type_nullable: bool,
    /// `when`, not `map`.
    destructures: bool,
}

const METHODS: [Method<'_>; 6] = [
    Method {
        name: "maybeMap",
        doc: "/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```
",
        are_callbacks_required: false,
        is_return_type_nullable: false,
        destructures: false,
    },
    Method {
        name: "map",
        doc: "/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```
",
        are_callbacks_required: true,
        is_return_type_nullable: false,
        destructures: false,
    },
    Method {
        name: "mapOrNull",
        doc: "/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```
",
        are_callbacks_required: false,
        is_return_type_nullable: true,
        destructures: false,
    },
    Method {
        name: "maybeWhen",
        doc: "/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```
",
        are_callbacks_required: false,
        is_return_type_nullable: false,
        destructures: true,
    },
    Method {
        name: "when",
        doc: "/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```
",
        are_callbacks_required: true,
        is_return_type_nullable: false,
        destructures: true,
    },
    Method {
        name: "whenOrNull",
        doc: "/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```
",
        are_callbacks_required: false,
        is_return_type_nullable: true,
        destructures: true,
    },
];

/// `patterns`.
pub fn patterns(data: &Class) -> String {
    let (map, when) = (data.map, data.when);
    let enabled = [
        map.maybe_map,
        map.map,
        map.map_or_null,
        when.maybe_when,
        when.when,
        when.when_or_null,
    ];
    let mut methods = String::new();
    for (method, _) in METHODS.iter().zip(enabled).filter(|(_, enabled)| *enabled) {
        methods.push_str(&method.render(data));
    }
    if methods.is_empty() {
        return String::new();
    }
    let (name, g) = (&data.name, &data.generics_parameter);
    format!(
        "/// Adds pattern-matching-related methods to [{name}].\nextension {name}Patterns{} on {name}{g} {{\n{methods}\n}}\n",
        data.generics_definition
    )
}

impl Method<'_> {
    /// `_mapImpl` and `_whenImpl`.
    fn render(&self, data: &Class) -> String {
        let mut out = self.prototype(data);
        out.push_str(if self.destructures { " {" } else { "{\n" });
        out.push_str("final _that = this;\nswitch (_that) {\n");
        for c in &data.constructors {
            let callback = c.callback_name();
            out.push_str(&format!("case {}()", c.redirected_name));
            if !self.are_callbacks_required {
                out.push_str(&format!(" when {callback} != null"));
            }
            let arguments = if self.destructures {
                let names = c.properties.iter().map(|e| format!("_that.{}", e.name));
                join(names, ",")
            } else {
                "_that".to_owned()
            };
            out.push_str(&format!(":\nreturn {callback}({arguments});"));
        }
        out.push_str(if self.is_return_type_nullable {
            "case _:\n  return null;\n\n"
        } else if !self.are_callbacks_required {
            "case _:\n  return orElse();\n\n"
        } else if !data.is_sealed {
            "case _:\n  throw StateError('Unexpected subclass');\n\n"
        } else {
            ""
        });
        out.push_str("}\n}\n");
        out
    }

    /// The parameters of the callback for [c].
    fn callback_parameters(&self, data: &Class, c: &ConstructorDetails) -> String {
        if !self.destructures {
            return format!(" {}{} value", c.redirected_name, data.generics_parameter);
        }
        // The original makes all of them positional.
        let p = &c.parameters;
        let required = p.required_positional.iter().cloned();
        let others = p.optional_positional.iter().chain(&p.named);
        let others = others.map(|p| Parameter {
            is_required: false,
            show_default_value: false,
            ..p.clone()
        });
        let parameters = required.chain(others).map(|p| Parameter {
            is_final: false,
            ..p
        });
        join(parameters, ", ")
    }

    /// `_unionPrototype`.
    fn prototype(&self, data: &Class) -> String {
        let return_type = if self.is_return_type_nullable {
            "TResult?"
        } else {
            "TResult"
        };
        let mut out = format!(
            "{}\n@optionalTypeArgs {return_type} {}<TResult extends Object?>(",
            self.doc, self.name
        );
        let mut named = Vec::new();
        for c in &data.constructors {
            let callback = format!(
                "{return_type} Function({}){}  {}",
                self.callback_parameters(data, c),
                if self.are_callbacks_required { "" } else { "?" },
                c.callback_name()
            );
            if c.is_default {
                out.push_str(&format!("{callback},"));
            } else if self.are_callbacks_required {
                named.push(format!("required {callback}"));
            } else {
                named.push(callback);
            }
        }
        let has_or_else = !self.are_callbacks_required && !self.is_return_type_nullable;
        if !named.is_empty() || has_or_else {
            out.push('{');
            if !named.is_empty() {
                out.push_str(&format!("{},", named.join(",")));
            }
            if has_or_else {
                out.push_str(&format!("required {return_type} orElse(),"));
            }
            out.push('}');
        }
        out.push(')');
        out
    }
}
