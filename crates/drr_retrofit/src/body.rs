//! The request body. Ported from `_generateRequestBody` and
//! `_getInnerJsonDeSerializableMapperFn` of
//! `retrofit_generator/lib/src/generator.dart`.

use anyhow::{Context, Result, bail};
use dartr_element::TypeId;
use drr_core::constants::{Value, peek, peek_string};
use drr_core::emit::{map, string};

use crate::Config;
use crate::Version::*;
use crate::parse::{Method, Parameter, Parser};
use crate::part;
use crate::request::keeps_null;
use crate::types::Types;

const REMOVE_NULLS: &str = "_data.removeWhere((k, v) => v == null);";
const EMPTY: &str = "final _data = <String, dynamic>{};";

/// Adds the statements that declare `_data`.
pub fn generate(
    types: Types<'_, '_, '_>,
    parser: Parser,
    m: &Method,
    config: &Config,
    blocks: &mut Vec<String>,
) -> Result<()> {
    let ctx = types.ctx;
    if m.annotation(ctx, "NoBody").is_some() {
        blocks.push("final String? _data = null;".to_owned());
        return Ok(());
    }
    let extras = Extras::read(types, m)?;
    if let Some(&(p, annotation)) = m.annotated(ctx, "Body").first() {
        let null_to_absent = peek(annotation, "nullToAbsent")
            .and_then(|v| v.to_bool_value())
            .unwrap_or(false);
        let remove = null_to_absent && !keeps_null(types, m);
        return body(types, parser, m, p, &extras, remove, blocks);
    }
    if !extras.entries.is_empty() || !extras.expanded.is_empty() {
        blocks.push(extras.declaration());
        blocks.extend(extras.additions.iter().cloned());
        if !keeps_null(types, m) && extras.is_nullable {
            blocks.push(REMOVE_NULLS.to_owned());
        }
        return Ok(());
    }
    let fields = m.annotated(ctx, "Field");
    if !fields.is_empty() {
        self::fields(types, &fields, blocks)?;
        if !keeps_null(types, m) && fields.iter().any(|(p, _)| types.nullable(p.ty)) {
            blocks.push(REMOVE_NULLS.to_owned());
        }
        return Ok(());
    }
    let parts = m.annotated(ctx, "Part");
    if !parts.is_empty() {
        // A map that is the only part, before 8.0.3 the only or second
        // parameter, is the whole form.
        let only_map = if types.version >= V8_0_3 {
            match parts.as_slice() {
                [(p, _)] => Some(*p),
                _ => None,
            }
        } else {
            match m.parameters.as_slice() {
                [p] | [_, p] => Some(p),
                _ => None,
            }
        };
        if let Some(p) = only_map.filter(|p| types.is_core_map(p.ty)) {
            if let Some(code) = part::files_of_map(types, p) {
                blocks.push("final _data = FormData();".to_owned());
                blocks.push(code);
                return Ok(());
            }
            blocks.push(format!("final _data = FormData.fromMap({});", p.name));
            return Ok(());
        }
        blocks.push("final _data = FormData();".to_owned());
        let overrides = if types.version >= V10_1_2 {
            m.annotated(ctx, "PartMap")
                .first()
                .map(|o| o.0.name.as_str())
        } else {
            None
        };
        for (p, annotation) in parts {
            part::generate(types, parser, p, annotation, overrides, blocks)
                .with_context(|| format!("parameter {}", p.name))?;
        }
        return Ok(());
    }
    blocks.push(if config.empty_request_body {
        EMPTY.to_owned()
    } else {
        let keyword = if types.version >= V8_1_0 {
            "const"
        } else {
            "final"
        };
        format!("{keyword} Map<String, dynamic>? _data = null;")
    });
    Ok(())
}

/// Whether a class needs `toJson` for this parser and has none.
pub fn misses_to_json(types: Types<'_, '_, '_>, parser: Parser, ty: TypeId) -> bool {
    matches!(parser, Parser::JsonSerializable | Parser::DartJsonMapper) && types.lacks_to_json(ty)
}

/// The parameters with `@BodyExtra`, since 9.3.0.
#[derive(Default)]
struct Extras<'m> {
    entries: Vec<(String, String)>,
    expanded: Vec<&'m Parameter>,
    /// The statements that add [Extras::expanded].
    additions: Vec<String>,
    is_nullable: bool,
}

impl<'m> Extras<'m> {
    fn read(types: Types<'_, '_, '_>, m: &'m Method) -> Result<Extras<'m>> {
        let mut out = Extras::default();
        if types.version < V9_3_0 {
            return Ok(out);
        }
        for (p, annotation) in m.annotated(types.ctx, "BodyExtra") {
            out.is_nullable |= types.nullable(p.ty);
            let expand = peek(annotation, "expand").and_then(|v| v.to_bool_value());
            if expand == Some(true) {
                let argument =
                    if !types.args(p.ty).is_empty() && types.has_argument_factories(p.ty)? {
                        to_json(types, p.ty)?
                    } else {
                        String::new()
                    };
                let value = json_of(types, p, &argument);
                out.additions.push(format!("_data.addAll({value});"));
                out.expanded.push(p);
            } else {
                let name = peek_string(annotation, "value")?.unwrap_or_else(|| p.name.clone());
                // The keys are expressions, which are never equal.
                out.entries.push((string(&name), p.name.clone()));
            }
        }
        Ok(out)
    }

    fn declaration(&self) -> String {
        format!("final _data = {};", map("<String, dynamic>", &self.entries))
    }
}

/// `name.toJson()`, with a map in place of `null`.
fn json_of(types: Types<'_, '_, '_>, p: &Parameter, argument: &str) -> String {
    if types.nullable(p.ty) {
        format!("{}?.toJson({argument}) ?? <String,dynamic>{{}}", p.name)
    } else {
        format!("{}.toJson({argument})", p.name)
    }
}

fn body(
    types: Types<'_, '_, '_>,
    parser: Parser,
    m: &Method,
    p: &Parameter,
    extras: &Extras<'_>,
    remove_nulls: bool,
    blocks: &mut Vec<String>,
) -> Result<()> {
    types.check_sent(p.ty, false)?;
    let name = &p.name;
    let message = format!("final _data = {name}.writeToBuffer();");
    let is_nullable = types.nullable(p.ty);
    let add_all = |value: &str, blocks: &mut Vec<String>| {
        blocks.push(extras.declaration());
        blocks.extend(extras.additions.iter().cloned());
        blocks.push(format!("_data.addAll({value});"));
    };
    let as_it_is = format!("final _data = {name};");
    if types.is_a(p.ty, "dart:core", "Map") {
        // A nullable map is passed as it is: the original looks at the
        // nullability of the method instead of the parameter.
        // Since 10.1.0 that is correct. `expand` of `@BodyExtra` is ignored.
        blocks.push(extras.declaration());
        blocks.push(if types.version >= V10_1_0 && is_nullable {
            format!("if ({name} != null) {{ _data.addAll({name}!); }}")
        } else {
            format!("_data.addAll({name});")
        });
        if remove_nulls {
            blocks.push(REMOVE_NULLS.to_owned());
        }
    } else if types.version >= V8_0_4 && types.is_message_type(p.ty)? {
        blocks.push(message);
    } else if let Some(item) = types
        .first_arg(p.ty)
        .filter(|&t| types.is_list(p.ty) && !types.is_basic(t))
    {
        let dot = if types.version >= V9_3_0 && is_nullable {
            "?."
        } else {
            "."
        };
        blocks.push(match parser {
            Parser::JsonSerializable | Parser::DartJsonMapper => {
                format!("final _data = {name}{dot}map((e) => e.toJson()).toList();")
            }
            Parser::MapSerializable | Parser::DartMappable => {
                format!("final _data = {name}{dot}map((e) => e.toMap()).toList();")
            }
            Parser::FlutterCompute => {
                let item = types.plain(item);
                let compute = format!("await compute(serialize{item}List, {name})");
                if types.version >= V9_3_0 && is_nullable {
                    format!("final _data = {name} == null ? null: {compute};")
                } else {
                    format!("final _data = {compute};")
                }
            }
        });
    } else if types.is(p.ty, "dart:io", "File") {
        blocks.push(if types.version >= V8_1_2 {
            format!("final _data = {name}.openRead();")
        } else {
            format!("final _data = Stream.fromIterable({name}.readAsBytesSync().map((i)=>[i]));")
        });
    } else if types.version >= V10_2_11 && types.is_record(p.ty) {
        if parser != Parser::DartMappable {
            bail!("Record types are not supported with the selected parser: {parser:?}.");
        }
        blocks.push(if is_nullable {
            format!("final _data = {name}?.toMap() ?? <String, dynamic>{{}};")
        } else {
            format!("final _data = {name}.toMap();")
        });
    } else if !types.is_class(p.ty) {
        blocks.push(as_it_is);
    } else if parser == Parser::MapSerializable {
        if types.has_method(p.ty, "toMap") {
            add_all(&format!("{name}?.toMap() ?? <String,dynamic>{{}}"), blocks);
        } else {
            blocks.push(as_it_is);
        }
    } else if types.is_message_type(p.ty)? {
        // From 8.0.0 to 8.0.3: after `File` and `MapSerializable`.
        blocks.push(message);
    } else if misses_to_json(types, parser, p.ty) {
        blocks.push(as_it_is);
    } else if parser == Parser::FlutterCompute
        && !types.has_serializer(p.ty, &format!("serialize{}", types.plain(p.ty)), m.element)
    {
        if types.version < V10_2_9 || types.lacks_to_json(p.ty) {
            blocks.push(as_it_is);
            return Ok(());
        }
        let json = json_of(types, p, "");
        if extras.entries.is_empty() && extras.expanded.is_empty() {
            blocks.push(format!("final _data = {json};"));
        } else {
            add_all(&json, blocks);
        }
        if remove_nulls {
            blocks.push(REMOVE_NULLS.to_owned());
        }
    } else {
        let value = match parser {
            Parser::FlutterCompute => {
                let compute = format!("await compute(serialize{}, {name})", types.plain(p.ty));
                if is_nullable {
                    format!("{name} == null ? <String, dynamic>{{}} : {compute}")
                } else {
                    compute
                }
            }
            Parser::DartMappable if is_nullable => {
                format!("{name}?.toMap() ?? <String, dynamic>{{}}")
            }
            Parser::DartMappable => format!("{name}.toMap()"),
            _ => {
                let has_argument =
                    !types.args(p.ty).is_empty() && types.has_argument_factories(p.ty)?;
                let argument = if has_argument {
                    to_json(types, p.ty)?
                } else {
                    String::new()
                };
                json_of(types, p, &argument)
            }
        };
        add_all(&value, blocks);
        if remove_nulls {
            blocks.push(REMOVE_NULLS.to_owned());
        }
    }
    Ok(())
}

fn fields(
    types: Types<'_, '_, '_>,
    fields: &[(&Parameter, &Value)],
    blocks: &mut Vec<String>,
) -> Result<()> {
    let mut entries = Vec::new();
    for (p, annotation) in fields {
        types.check_sent(p.ty, true)?;
        if types.is_a(p.ty, "dart:io", "File") {
            bail!("File is not support by @Field(). Please use @Part() instead.");
        }
        let name = peek_string(annotation, "value")?.unwrap_or_else(|| p.name.clone());
        entries.push((string(&name), p.name.clone()));
    }
    blocks.push(format!("final _data = {};", map("", &entries)));
    Ok(())
}

/// `_getInnerJsonDeSerializableMapperFn`: the last type argument wins.
fn to_json(types: Types<'_, '_, '_>, ty: TypeId) -> Result<String> {
    let args = types.args(ty);
    if args.is_empty() {
        return Ok(if types.is_dynamic(ty) || types.is_basic(ty) {
            "(value) => value"
        } else {
            "(value) => value.toJson()"
        }
        .to_owned());
    }
    if types.is_list(ty) {
        let item = args[0];
        return Ok(
            if !types.args(item).is_empty() && types.has_argument_factories(item)? {
                format!(
                    "(value) => value.map((value) => {}).toList()",
                    to_json(types, item)?
                )
            } else if types.is_basic(item) {
                "(value) => value".to_owned()
            } else {
                "(value) => value.map((value) => value.toJson()).toList()".to_owned()
            },
        );
    }
    let mut out = String::new();
    for arg in args {
        out = if types.args(arg).is_empty() || types.is_list(arg) {
            to_json(types, arg)?
        } else if types.has_argument_factories(arg)? {
            format!("(value) => value.toJson({})", to_json(types, arg)?)
        } else {
            "(value) => value".to_owned()
        };
    }
    Ok(out)
}
