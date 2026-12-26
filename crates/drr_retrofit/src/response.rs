//! Reads the response. Ported from the second half of `_generateRequest` and
//! `_getInnerJsonSerializableMapperFn` of
//! `retrofit_generator/lib/src/generator.dart`.

use anyhow::{Result, bail};
use dartr_element::TypeId;
use drr_core::emit::call;

use crate::Version::*;
use crate::parse::{Method, Parser};
use crate::types::Types;

/// The name of the variable with the parsed response.
fn variable(types: Types<'_, '_, '_>) -> &'static str {
    if types.version >= V8_1_1 {
        "_value"
    } else {
        "value"
    }
}

/// Assigns [code] to the value. From 8.2.0 in `try`, which logs the error.
fn assign(
    types: Types<'_, '_, '_>,
    keyword: &str,
    ty: TypeId,
    code: &str,
    blocks: &mut Vec<String>,
) {
    let name = variable(types);
    if types.version < V8_2_0 {
        blocks.push(format!("{keyword} {name} = {code};"));
        return;
    }
    blocks.push(format!("late {} {name};", types.full(ty)));
    blocks.push("try {".to_owned());
    blocks.push(format!("{name} = {code};"));
    blocks.push("} on Object catch (e, s) {".to_owned());
    let result = if types.version >= V10_2_1 {
        ", response: _result"
    } else if types.version >= V10_2_0 {
        ", _result"
    } else {
        ""
    };
    blocks.push(format!("errorLogger?.logError(e, s, _options{result});"));
    blocks.push("rethrow;".to_owned());
    blocks.push("}".to_owned());
}

/// The response of `@DioResponseType(ResponseType.stream)`, since 10.2.3.
pub fn stream(
    types: Types<'_, '_, '_>,
    m: &Method,
    result: TypeId,
    request: &str,
    give: &str,
    blocks: &mut Vec<String>,
) -> Result<()> {
    let item = types.first_arg(m.returns);
    let item = item.filter(|_| types.is(m.returns, "dart:async", "Stream"));
    let is_text = item.is_some_and(|t| types.is(t, "dart:core", "String"));
    if !is_text && !item.is_some_and(|t| types.is_uint8_list(t)) || types.is_void(result) {
        bail!(
            "When using @DioResponseType(ResponseType.stream), the return type must be \
             Stream<Uint8List> or Stream<String>. Got: {}",
            types.plain(m.returns)
        );
    }
    let is_lazy = types.version >= V10_2_8;
    let wait = if is_lazy { "" } else { "await " };
    blocks.push(format!(
        "final _result = {wait}_dio.fetch<ResponseBody>({request});"
    ));
    let data = if is_lazy {
        "response.data!.stream"
    } else {
        "_result.data!.stream"
    };
    let value = match is_text {
        false => data.to_owned(),
        true if types.version >= V10_2_9 => format!("utf8.decoder.bind({data})"),
        true => format!("{data}.map(utf8.decode)"),
    };
    blocks.push(if is_lazy {
        format!("final _value = _result.asStream().asyncExpand((response) => {value},);")
    } else {
        format!("final _value = {value};")
    });
    blocks.push(format!("{give}* _value;"));
    Ok(())
}

/// Adds the statements after the request body. [result] is the type argument
/// of the returned `Future` or `Stream`, [request] the argument of `fetch`,
/// [give] is `return` or `yield`.
pub fn generate(
    types: Types<'_, '_, '_>,
    parser: Parser,
    give: &str,
    result: TypeId,
    request: &str,
    blocks: &mut Vec<String>,
) -> Result<()> {
    if types.is_void(result) {
        blocks.push(format!("await _dio.fetch<void>({request});"));
        if types.version < V5_0_0 {
            blocks.push(format!("{give} null;"));
        }
        return Ok(());
    }
    let is_wrapped = types.is(result, "package:retrofit/dio.dart", "HttpResponse");
    let ty = if is_wrapped {
        types.first_arg(result)
    } else {
        Some(result)
    };
    let Some(ty) = ty.filter(|&t| !types.is_void(t)) else {
        blocks.push(format!(
            "final _result = await _dio.fetch<void>({request});"
        ));
        blocks.push(format!(
            "      final httpResponse = HttpResponse(null, _result);\n      {give} httpResponse;\n      "
        ));
        return Ok(());
    };
    let fetch = |t: &str| format!("final _result = await _dio.fetch{t}({request});");
    // `propertyIf`
    let data = if types.nullable(ty) {
        "_result.data?"
    } else {
        "_result.data!"
    };
    let is_object = types.version >= V8_0_2 && types.is(ty, "dart:core", "Object");
    if types.version >= V10_1_1 && types.is_uint8_list(ty) {
        blocks.push(fetch("<Uint8List>"));
        assign(types, "final", ty, data.trim_end_matches('?'), blocks);
    } else if types.is_list(ty) {
        blocks.push(fetch("<List<dynamic>>"));
        list(types, parser, ty, data, blocks)?;
    } else if types.is_map(ty) {
        blocks.push(fetch("<Map<String,dynamic>>"));
        map(types, parser, ty, data, blocks)?;
    } else if types.is_basic(ty) {
        blocks.push(fetch(&format!("<{}>", types.plain(ty))));
        assign(types, "final", ty, data.trim_end_matches('?'), blocks);
    } else if types.is_dynamic(ty) || is_object {
        blocks.push(fetch(""));
        blocks.push(format!("final {} = _result.data;", variable(types)));
    } else if types.version >= V10_1_1 && types.is_type_parameter(ty) {
        blocks.push(fetch(""));
        blocks.push(format!(
            "final _value = _result.data as {};",
            types.full(ty)
        ));
    } else if types.is_message_type(ty)? {
        blocks.push(fetch("<List<int>>"));
        let (name, value) = (types.plain(ty), variable(types));
        blocks.push(if types.version >= V10_2_5 {
            format!("final {value} = {name}.fromBuffer(_result.data!);")
        } else {
            format!("final {value} = await compute({name}.fromBuffer, _result.data!);")
        });
    } else {
        // Since 10.1.0, what `fromJson` takes.
        let source = (types.json_input(ty)).filter(|_| types.version >= V10_1_0);
        let mut source = match source {
            Some(source) => types.plain(source),
            None if types.version >= V10_1_0 && types.is_enum(ty) => "String".to_owned(),
            None => "Map<String,dynamic>".to_owned(),
        };
        if types.nullable(ty) {
            source.push('?');
        }
        blocks.push(fetch(&format!("<{source}>")));
        let mut value = object(types, parser, ty)?;
        if types.nullable(ty) {
            value = format!("_result.data == null ? null : {value}");
        }
        assign(types, "final", ty, &value, blocks);
    }
    blocks.push(if is_wrapped {
        format!(
            "      final httpResponse = HttpResponse({}, _result);\n      {give} httpResponse;\n      ",
            variable(types)
        )
    } else {
        format!("{give} {};", variable(types))
    });
    Ok(())
}

/// `_getResponseInnerType`.
fn inner_type(types: Types<'_, '_, '_>, ty: TypeId) -> Option<TypeId> {
    let Some(first) = types.first_arg(ty).filter(|_| !types.is_map(ty)) else {
        return Some(ty);
    };
    if types.is_dynamic(first) {
        None
    } else if types.is_list(ty) {
        Some(first)
    } else {
        inner_type(types, first)
    }
}

fn list(
    types: Types<'_, '_, '_>,
    parser: Parser,
    ty: TypeId,
    data: &str,
    blocks: &mut Vec<String>,
) -> Result<()> {
    let Some(inner) = inner_type(types, ty) else {
        // The original crashes here.
        bail!("the return type List<dynamic> is not supported");
    };
    let is_nullable = types.nullable(inner);
    let name = types.plain(inner);
    if types.is_basic(inner) {
        let name = if is_nullable { types.full(inner) } else { name };
        assign(
            types,
            "final",
            ty,
            &format!("{data}.cast<{name}>()"),
            blocks,
        );
        return Ok(());
    }
    if parser == Parser::FlutterCompute {
        let mut value = call(
            "await compute",
            &[],
            &[
                &format!("deserialize{name}List"),
                "_result.data!.cast<Map<String,dynamic>>()",
            ],
            &[],
        );
        if types.nullable(ty) {
            value = format!("_result.data == null ? null : {value}");
        }
        assign(types, "var", ty, &value, blocks);
        return Ok(());
    }
    let item = if types.version >= V8_2_0 && types.is_enum(inner) {
        "i as String"
    } else {
        "i as Map<String,dynamic>"
    };
    let mapper = match parser {
        Parser::MapSerializable => format!("{name}.fromMap({item})"),
        Parser::DartJsonMapper => format!("JsonMapper.fromMap<{name}>({item})!"),
        Parser::DartMappable => mappable(types, &name, item),
        _ if is_nullable => format!("i == null ? null : {name}.fromJson({item})"),
        _ => format!("{name}.fromJson({item})"),
    };
    let value = format!("{data}.map((dynamic i) => {mapper}).toList()");
    assign(types, "var", ty, &value, blocks);
    Ok(())
}

fn map(
    types: Types<'_, '_, '_>,
    parser: Parser,
    ty: TypeId,
    data: &str,
    blocks: &mut Vec<String>,
) -> Result<()> {
    let args = types.args(ty);
    let &[key, value] = args.as_slice() else {
        bail!("a map without type arguments");
    };
    // `Parser.FlutterCompute` parses the entries one by one.
    let entries = |mapper: String| {
        format!("Map.fromEntries(await Future.wait(_result.data!.entries.map({mapper})))")
    };
    if types.is_list(value) {
        let Some(item) = types.first_arg(value) else {
            bail!("a list without a type argument");
        };
        let name = types.plain(item);
        let factories = factories(types, item)?;
        let source = "i as Map<String,dynamic>";
        let from = match parser {
            Parser::MapSerializable => format!("{name}.fromMap({source}{factories})"),
            Parser::JsonSerializable => format!("{name}.fromJson({source}{factories})"),
            Parser::DartMappable => mappable(types, &name, source),
            Parser::DartJsonMapper => {
                format!("JsonMapper.fromMap<{name}>(i as Map<String,dynamic>)!")
            }
            Parser::FlutterCompute => {
                let mapper = format!(
                    "
                (e) async => MapEntry(
                    e.key,
                    await compute(deserialize{name}List,
                        (e.value as List).cast<Map<String, dynamic>>()))
            "
                );
                assign(types, "var", ty, &entries(mapper), blocks);
                return Ok(());
            }
        };
        let code = format!(
            "{data}.map(            (k, dynamic v) =>
                MapEntry(
                  k, (v as List)
                    .map((i) => {from})
                    .toList()
                )
            )"
        );
        assign(types, "var", ty, &code, blocks);
        return Ok(());
    }
    let name = types.plain(value);
    if types.is_basic(value) {
        let code = if types.version >= V10_1_4 {
            let (key, value) = (types.full(key), types.full(value));
            format!("{data}.cast<{key}, {value}>()")
        } else {
            format!("{data}.cast<{}, {name}>()", types.plain(key))
        };
        assign(types, "final", ty, &code, blocks);
        return Ok(());
    }
    let factories = factories(types, value)?;
    let source = "v as Map<String, dynamic>";
    let from = match parser {
        Parser::MapSerializable => format!("{name}.fromMap({source}{factories})"),
        Parser::JsonSerializable => format!("{name}.fromJson({source}{factories})"),
        Parser::DartMappable => mappable(types, &name, source),
        Parser::DartJsonMapper => {
            format!("JsonMapper.fromMap<{name}>(v as Map<String, dynamic>)!")
        }
        Parser::FlutterCompute => {
            let mapper = format!(
                "
                (e) async => MapEntry(
                    e.key, await compute(deserialize{name}, e.value as Map<String, dynamic>))
            "
            );
            let mut code = entries(mapper);
            if types.nullable(ty) {
                code = format!("_result.data == null ? null : {code}");
            }
            assign(types, "var", ty, &code, blocks);
            return Ok(());
        }
    };
    let code = format!("{data}.map((k, dynamic v) => MapEntry(k, {from}))");
    assign(types, "var", ty, &code, blocks);
    Ok(())
}

/// The functions for the type arguments of a value of a map, since 10.1.0.
fn factories(types: Types<'_, '_, '_>, ty: TypeId) -> Result<String> {
    if types.version < V10_1_0 || types.args(ty).is_empty() || !types.has_argument_factories(ty)? {
        return Ok(String::new());
    }
    Ok(format!(", {}", from_json(types, ty)?))
}

/// `_dartMappableFromMap`.
fn mappable(types: Types<'_, '_, '_>, name: &str, source: &str) -> String {
    match name.split_once('<') {
        Some((class, args)) if types.version >= V10_3_2 && name.ends_with('>') => {
            format!("{class}Mapper.fromMap<{args}({source})")
        }
        _ => format!("{name}Mapper.fromMap({source})"),
    }
}

/// The parsed response of a class.
fn object(types: Types<'_, '_, '_>, parser: Parser, ty: TypeId) -> Result<String> {
    let name = types.plain(ty);
    Ok(match parser {
        Parser::MapSerializable => format!("{name}.fromMap(_result.data!)"),
        Parser::DartJsonMapper => format!("JsonMapper.fromMap<{name}>(_result.data!)!"),
        Parser::DartMappable => mappable(types, &name, "_result.data!"),
        Parser::FlutterCompute => {
            let name = if types.version >= V8_0_5 {
                name.replacen('<', "", 1).replacen('>', "", 1)
            } else {
                name
            };
            format!("await compute(deserialize{name}, _result.data!)")
        }
        Parser::JsonSerializable
            if !types.args(ty).is_empty() && types.has_argument_factories(ty)? =>
        {
            let is_inner_nullable = inner_type(types, ty).is_some_and(|t| types.nullable(t));
            let name = if is_inner_nullable {
                let full = types.full(ty);
                full.strip_suffix('?').unwrap_or(&full).to_owned()
            } else {
                name
            };
            format!("{name}.fromJson(_result.data!,{})", from_json(types, ty)?)
        }
        Parser::JsonSerializable => {
            let is_enum = types.version >= V7_0_7
                && types.is_enum(ty)
                && !(types.version >= V7_0_8 && types.has_from_json(ty));
            if is_enum {
                format!(
                    "{name}.values.firstWhere((e) => e.name == _result.data,orElse: () => throw ArgumentError('{name} does not contain value ${{_result.data}}',),)"
                )
            } else {
                format!("{name}.fromJson(_result.data!)")
            }
        }
    })
}

/// `_getInnerJsonSerializableMapperFn`.
fn from_json(types: Types<'_, '_, '_>, ty: TypeId) -> Result<String> {
    let args = types.args(ty);
    let name = types.plain(ty);
    if args.is_empty() {
        let is_cast = types.is_dynamic(ty)
            || types.is_basic(ty)
            || types.version >= V10_2_7 && types.is_type_parameter(ty);
        return Ok(if is_cast {
            format!("(json)=>json as {},", types.full(ty))
        } else if types.version >= V9_1_8 && types.is_void(ty) {
            "(json)=> (){}(),".to_owned()
        } else if types.nullable(ty) {
            format!("(json)=> json == null ? null : {name}.fromJson(json as Map<String, dynamic>),")
        } else {
            format!("(json)=>{name}.fromJson(json as Map<String, dynamic>),")
        });
    }
    if types.is_list(ty) {
        let item = args[0];
        let name = types.plain(item);
        let convert = if !types.args(item).is_empty() && types.has_argument_factories(item)? {
            format!(
                "(i) => {name}.fromJson(
                  i as Map<String, dynamic>,{}
                )",
                from_json(types, item)?
            )
        } else if types.is_basic(item) {
            format!(
                "(i) => 
                  i as {name}
                "
            )
        } else if types.is_dynamic(item) {
            let ty = if types.version >= V10_1_0 {
                ""
            } else {
                " as Map<String, dynamic>"
            };
            format!("(i) => i{ty}")
        } else {
            format!(
                "(i) =>
            {name}.fromJson(  i as Map<String, dynamic> )  
    "
            )
        };
        return Ok(if types.version < V6_0_0P1 {
            format!(
                "    (json)=> (json as List<dynamic>)
            .map<{name}>({convert})
            .toList(),
    "
            )
        } else {
            format!(
                "    (json)=> json is List<dynamic>
          ? json
            .map<{name}>({convert})
            .toList()
          : List.empty(),
    "
            )
        });
    }
    let mut out = String::new();
    for arg in args {
        let name = types.plain(arg);
        if types.args(arg).is_empty() || types.is_list(arg) {
            out.push_str(&from_json(types, arg)?);
        } else if types.has_argument_factories(arg)? {
            out.push_str(&format!(
                "(json)=>{name}.fromJson(json as Map<String, dynamic>,{}),",
                from_json(types, arg)?
            ));
        } else {
            out.push_str(&format!(
                "(json)=>{name}.fromJson(json as Map<String, dynamic>),"
            ));
        }
    }
    Ok(out)
}
