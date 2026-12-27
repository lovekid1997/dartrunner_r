//! `lib/src/json_generator.dart`.

use anyhow::{Result, ensure};
use dartr_element::{Nullability, TypeId, TypeKind};
use drr_core::element::{display, interface_of, is_dart_core};

use super::parse::{Parser, Provider};
use super::templates::argument;
use crate::public;

/// `decode`.
fn decode(parser: &Parser<'_, '_>, ty: TypeId, name: &str) -> Result<String> {
    let ctx = &parser.constants.ctx();
    let class = interface_of(ctx, ty);
    let is = |name: &str| class.is_some_and(|c| is_dart_core(ctx, c, name));
    let args = match *ctx.ty(ty) {
        TypeKind::Interface { args, .. } => ctx.list(args),
        _ => &[],
    };
    let simple = ["bool", "int", "double", "num", "String"];
    let mut out = if let Some(simple) = simple.into_iter().find(|s| is(s)) {
        format!("{name} as {simple}")
    } else if let (true, [item]) = (is("Set"), args) {
        let item = decode(parser, *item, "e")?;
        format!("({name} as List).map((e) => {item}).toSet()")
    } else if let (true, [item]) = (is("List"), args) {
        let item = decode(parser, *item, "e")?;
        format!("({name} as List).map((e) => {item}).toList()")
    } else if let (true, [key, value]) = (is("Map"), args) {
        let (key, value) = (decode(parser, *key, "k")?, decode(parser, *value, "v")?);
        format!("({name} as Map).map((k, v) => MapEntry({key}, {value}))")
    } else {
        let text = display(ctx, ty);
        format!("{text}.fromJson({name} as Map<String, Object?>)")
    };
    let nullability = match *ctx.ty(ty) {
        TypeKind::Interface { nullability, .. }
        | TypeKind::Record { nullability, .. }
        | TypeKind::TypeParameter { nullability, .. } => nullability,
        TypeKind::Function(f) => f.nullability,
        _ => Nullability::None,
    };
    if nullability == Nullability::Question {
        out = format!("{name} == null ? null : {out}");
    }
    Ok(out)
}

/// `_generateNotifier`.
pub fn notifier(parser: &Parser<'_, '_>, provider: &Provider) -> Result<String> {
    ensure!(
        provider.generics.is_empty(),
        "Encoding generic notifiers is currently not supported"
    );
    let name = provider.name();
    let class = format!("_${}", public(name));
    let value = &provider.value;
    let key = if provider.element.is_family {
        format!(
            "    late final args = {};\n    late final resolvedKey = '{name}($args)';\n",
            argument(&provider.parameters)
        )
    } else {
        format!("const resolvedKey = \"{name}\";")
    };
    let decoded = decode(parser, provider.value_type, "e")?;
    Ok(format!(
        "abstract class {class}{} extends {class}Base {{
  /// The default key used by [persist].
  String get key {{
    {key}
    return resolvedKey;
  }}

  /// A variant of [persist], for JSON-specific encoding.
  ///
  /// You can override [key] to customize the key used for storage.
  \u{e000}PersistResult\u{e001} persist(
    \u{e003}FutureOr\u{e001}<\u{e000}Storage\u{e001}<String, String>> storage, {{
    String? key,
    String Function({value} state)? encode,
    {value} Function(String encoded)? decode,
    \u{e000}StorageOptions\u{e001} options = const \u{e000}StorageOptions\u{e001}(),
  }}) {{
    return \u{e000}NotifierPersistX\u{e001}(this).persist<String, String>(
      storage,
      key: key ?? this.key,
      encode: encode ?? \u{e002}$jsonCodex\u{e001}.encode,
      decode: decode ?? (encoded) {{
        final e = \u{e002}$jsonCodex\u{e001}.decode(encoded);
        return {decoded};
      }},
      options: options,
    );
  }}
}}
",
        provider.generics_definition
    ))
}
