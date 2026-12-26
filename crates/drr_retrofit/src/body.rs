//! The request body. Ported from `_generateRequestBody` and
//! `_getInnerJsonDeSerializableMapperFn` of
//! `retrofit_generator/lib/src/generator.dart`.

use anyhow::{Context, Result, bail};
use dartr_element::TypeId;
use drr_core::constants::{Value, peek, peek_string};
use drr_core::emit::{call, map, string, string_or_null};

use crate::Config;
use crate::Version::*;
use crate::parse::{Method, Parameter, Parser};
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
    if let Some(&(p, annotation)) = m.annotated(ctx, "Body").first() {
        let null_to_absent = peek(annotation, "nullToAbsent")
            .and_then(|v| v.to_bool_value())
            .unwrap_or(false);
        let remove = null_to_absent && !keeps_null(types, m);
        return body(types, parser, p, remove, blocks);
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
            blocks.push(format!("final _data = FormData.fromMap({});", p.name));
            return Ok(());
        }
        blocks.push("final _data = FormData();".to_owned());
        for (p, annotation) in parts {
            part(types, parser, p, annotation, blocks)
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
fn misses_to_json(types: Types<'_, '_, '_>, parser: Parser, ty: TypeId) -> bool {
    matches!(parser, Parser::JsonSerializable | Parser::DartJsonMapper)
        && !types.has_method(ty, "toJson")
}

fn body(
    types: Types<'_, '_, '_>,
    parser: Parser,
    p: &Parameter,
    remove_nulls: bool,
    blocks: &mut Vec<String>,
) -> Result<()> {
    types.check_sent(p.ty, false)?;
    let name = &p.name;
    let message = format!("final _data = {name}.writeToBuffer();");
    let add_all = |value: &str, blocks: &mut Vec<String>| {
        blocks.push(EMPTY.to_owned());
        blocks.push(format!("_data.addAll({value});"));
    };
    let as_it_is = format!("final _data = {name};");
    if types.is_a(p.ty, "dart:core", "Map") {
        // A nullable map is passed as it is: the original looks at the
        // nullability of the method instead of the parameter.
        add_all(name, blocks);
        if remove_nulls {
            blocks.push(REMOVE_NULLS.to_owned());
        }
    } else if types.version >= V8_0_4 && types.is_message_type(p.ty)? {
        blocks.push(message);
    } else if let Some(item) = types
        .first_arg(p.ty)
        .filter(|&t| types.is_list(p.ty) && !types.is_basic(t))
    {
        blocks.push(match parser {
            Parser::JsonSerializable | Parser::DartJsonMapper => {
                format!("final _data = {name}.map((e) => e.toJson()).toList();")
            }
            Parser::MapSerializable => {
                format!("final _data = {name}.map((e) => e.toMap()).toList();")
            }
            Parser::FlutterCompute => format!(
                "final _data = await compute(serialize{}List, {name});",
                types.plain(item)
            ),
        });
    } else if types.is(p.ty, "dart:io", "File") {
        blocks.push(if types.version >= V8_1_2 {
            format!("final _data = {name}.openRead();")
        } else {
            format!("final _data = Stream.fromIterable({name}.readAsBytesSync().map((i)=>[i]));")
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
    } else if misses_to_json(types, parser, p.ty)
        || parser == Parser::FlutterCompute
            && !types.has_serializer(p.ty, &format!("serialize{}", types.plain(p.ty)))
    {
        blocks.push(as_it_is);
    } else {
        let argument = if !types.args(p.ty).is_empty() && types.has_argument_factories(p.ty)? {
            to_json(types, p.ty)?
        } else {
            String::new()
        };
        let nullable = types.nullable(p.ty);
        let value = if parser == Parser::FlutterCompute {
            let compute = format!("await compute(serialize{}, {name})", types.plain(p.ty));
            if nullable {
                format!("{name} == null ? <String, dynamic>{{}} : {compute}")
            } else {
                compute
            }
        } else if nullable {
            format!("{name}?.toJson({argument}) ?? <String,dynamic>{{}}")
        } else {
            format!("{name}.toJson({argument})")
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

/// Adds [code] below `if (name != null)` when [condition] holds.
fn guarded(condition: bool, name: &str, code: String, blocks: &mut Vec<String>) {
    if condition {
        blocks.push(format!("if ({name} != null) {{"));
        blocks.push(code);
        blocks.push("}".to_owned());
    } else {
        blocks.push(code);
    }
}

fn part(
    types: Types<'_, '_, '_>,
    parser: Parser,
    p: &Parameter,
    annotation: &Value,
    blocks: &mut Vec<String>,
) -> Result<()> {
    types.check_sent(p.ty, true)?;
    let name = &p.name;
    let field = match peek_string(annotation, "name")? {
        Some(field) => field,
        None => peek_string(annotation, "value")?.unwrap_or_else(|| name.clone()),
    };
    let content_type = peek_string(annotation, "contentType")?;
    let file_name = peek_string(annotation, "fileName")?;
    let media_type = content_type
        .as_deref()
        .map(|t| format!("MediaType.parse({})", string(t)));
    let content_type_argument = media_type
        .as_deref()
        .map_or_else(String::new, |t| format!("contentType: {t},"));
    let entry = |value: &str| call("MapEntry", &[], &[&string(&field), value], &[]);
    let add_field = |value: &str| format!("_data.fields.add({});", entry(value));
    let add_file = |value: &str| format!("_data.files.add({});", entry(value));
    // A `DateTime` passes the check for `toJson`, but from 8.1.1 the original
    // then writes nothing at all.
    let without_to_json = |ty: TypeId| {
        if types.version >= V8_1_1 && types.is(p.ty, "dart:core", "DateTime") && ty == p.ty {
            return Ok(());
        }
        bail!("toJson() method have to add to {}", types.plain(p.ty))
    };

    if types.is_a(p.ty, "dart:io", "File") {
        let file_name = file_name.as_deref().map_or_else(
            || format!("{name}.path.split(Platform.pathSeparator).last"),
            string,
        );
        let mut named = vec![("filename", file_name)];
        named.extend(media_type.clone().map(|t| ("contentType", t)));
        let path = format!("{name}.path");
        let file = call("MultipartFile.fromFileSync", &[], &[&path], &named);
        // From 9.1.4 a nullable file has a check of its own.
        let checked = types.version >= V9_1_4 && types.nullable(p.ty);
        if checked {
            blocks.push(format!("if ({name} != null) {{"));
        }
        guarded(p.is_optional(), name, add_file(&file), blocks);
        if checked {
            blocks.push("}".to_owned());
        }
    } else if types.plain(p.ty) == "List<int>" {
        let code = format!(
            "_data.files.add(                  MapEntry(
                '{field}',
                MultipartFile.fromBytes({name},

                filename:{},
                    {content_type_argument}
                    ))
                  );",
            string_or_null(file_name.as_deref())
        );
        guarded(p.is_optional(), name, code, blocks);
    } else if types.is_list(p.ty) {
        let Some(item) = types.first_arg(p.ty) else {
            bail!("a list without a type argument");
        };
        let add_files = |entry: String| {
            format!(
                "_data.files.addAll(                  {name}.map((i) => {entry})\n                  );"
            )
        };
        if types.plain(item) == "List<int>" {
            blocks.push(add_files(format!(
                "MapEntry(
                '{field}',
                MultipartFile.fromBytes(i,
                    filename:{},
                    {content_type_argument}
                    ))",
                string_or_null(file_name.as_deref())
            )));
        } else if types.is_basic(item) || types.is_map(item) || types.is_list(item) {
            let value = if types.is_basic(item) {
                "i"
            } else {
                "jsonEncode(i)"
            };
            let dot = if types.nullable(p.ty) { "?" } else { "" };
            blocks.push(format!(
                "            {name}{dot}.forEach((i){{
                  _data.fields.add(MapEntry({},{value}));
                }})
                ;",
                string(&field)
            ));
        } else if types.is(item, "dart:io", "File")
            || types.is(item, "package:dio/src/multipart_file.dart", "MultipartFile")
        {
            let code = add_files(if types.is(item, "dart:io", "File") {
                format!(
                    "MapEntry(
                '{field}',
                MultipartFile.fromFileSync(i.path,
                    filename: i.path.split(Platform.pathSeparator).last,
                    {content_type_argument}
                    ))"
                )
            } else {
                format!("MapEntry(\n                '{field}',\n                i)")
            });
            guarded(types.nullable(p.ty), name, code, blocks);
        } else if types.is_class(item) {
            if misses_to_json(types, parser, item) {
                without_to_json(item)?;
            } else {
                blocks.push(add_field(&format!("jsonEncode({name})")));
            }
        } else {
            bail!("a part of type {} is not supported", types.plain(p.ty));
        }
    } else if types.is_basic(p.ty) || types.version >= V8_2_0 && types.is_enum(p.ty) {
        let value = if types.is(p.ty, "dart:core", "String") {
            name.clone()
        } else if types.is_enum(p.ty) {
            format!("{name}.name")
        } else {
            format!("{name}.toString()")
        };
        guarded(types.nullable(p.ty), name, add_field(&value), blocks);
    } else if types.is_map(p.ty) {
        blocks.push(add_field(&format!("jsonEncode({name})")));
    } else if types.is_class(p.ty) {
        if misses_to_json(types, parser, p.ty) {
            return without_to_json(p.ty);
        }
        let fallback = if types.nullable(p.ty) {
            " ?? <String,dynamic>{}"
        } else {
            ""
        };
        let json = format!("jsonEncode({name}{fallback})");
        match media_type.filter(|_| types.version >= V8_1_1) {
            Some(media_type) => {
                let file = call(
                    "MultipartFile.fromString",
                    &[],
                    &[&json],
                    &[("contentType", media_type)],
                );
                guarded(p.is_optional(), name, add_file(&file), blocks);
            }
            None => blocks.push(add_field(&json)),
        }
    } else {
        blocks.push(add_field(name));
    }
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
