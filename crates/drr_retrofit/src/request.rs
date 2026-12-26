//! The statements of a method. Ported from `_generateRequest`,
//! `_generateExtra`, `_generateQueries`, `_generateHeaders` and
//! `_parseOptions` of `retrofit_generator/lib/src/generator.dart`.

use anyhow::{Context, Result, bail};
use dartr_element::TypeId;
use dartr_typesystem::TypeExt;
use drr_core::constants::{class_of, peek, peek_string};
use drr_core::element::display;
use drr_core::emit::{call, map, string, string_or_null};

use crate::Config;
use crate::Version::*;
use crate::parse::{Method, Parameter, Parser, RestApi, is_retrofit};
use crate::types::Types;
use crate::{body, literal, response};

/// A `LinkedHashMap`: a new value for a key keeps its place.
#[derive(Default)]
struct Entries(Vec<(String, String)>);

impl Entries {
    fn insert(&mut self, key: String, value: String) {
        match self.0.iter_mut().find(|e| e.0 == key) {
            Some(entry) => entry.1 = value,
            None => self.0.push((key, value)),
        }
    }

    /// Removes a header, without regard to case.
    fn remove_header(&mut self, name: &str) {
        self.0.retain(|e| !e.0.eq_ignore_ascii_case(name));
    }
}

pub fn generate(
    types: Types<'_, '_, '_>,
    api: &RestApi,
    m: &Method,
    config: &Config,
) -> Result<Vec<String>> {
    let path = path(types, m)?;
    let mut blocks = Vec::new();
    extra(types, api.parser, m, &mut blocks)?;
    queries(types, api.parser, m, &mut blocks)?;

    let headers = headers(types, api, m)?;
    let entries = headers
        .0
        .iter()
        .map(|(k, v)| Ok((types.style.raw_string(k)?, v.clone())))
        .collect::<Result<Vec<_>>>()?;
    blocks.push(format!(
        "final _headers = {};",
        map("<String, dynamic>", &entries)
    ));
    if !keeps_null(types, m) && !headers.0.is_empty() {
        blocks.push("_headers.removeWhere((k, v) => v == null);".to_owned());
    }
    body::generate(types, api.parser, m, config, &mut blocks)?;

    let result = types
        .first_arg(m.returns)
        .context("the return type has no type argument")?;
    let options = options(types, m, &headers, &path, result, &mut blocks)?;
    let options = if types.version >= V8_2_0 {
        blocks.push(format!("final _options = {options};"));
        "_options".to_owned()
    } else {
        options
    };
    // With an adapter, the private method returns something else.
    let returns = m.adapter.as_ref().map_or(m.returns, |a| a.original);
    let is_future = if types.version >= V9_1_8 && m.adapter.is_some() {
        display(types.ctx, returns).starts_with("Future<")
    } else {
        m.is_future
    };
    let give = if is_future { "return" } else { "yield" };
    let result = types.first_arg(returns);
    let result = result.context("the return type has no type argument")?;
    if types.version >= V10_2_3 && has_stream(types, m) {
        response::stream(types, m, result, &options, give, &mut blocks)?;
    } else {
        response::generate(types, api.parser, give, result, &options, &mut blocks)?;
    }
    Ok(blocks)
}

/// Whether the method has `@DioResponseType(ResponseType.stream)`.
fn has_stream(types: Types<'_, '_, '_>, m: &Method) -> bool {
    let annotation = m.annotation(types.ctx, "DioResponseType");
    let value = annotation.and_then(|a| peek(a, "responseType"));
    let index = value.and_then(|v| v.get_field("index")?.to_int_value());
    index == Some(1)
}

/// Whether the method has `@PreventNullToAbsent`.
pub fn keeps_null(types: Types<'_, '_, '_>, m: &Method) -> bool {
    types.version >= V8_0_0 && m.annotation(types.ctx, "PreventNullToAbsent").is_some()
}

/// `_generatePath`.
fn path(types: Types<'_, '_, '_>, m: &Method) -> Result<String> {
    let mut path = m.path.clone();
    for (p, annotation) in m.annotated(types.ctx, "Path") {
        let value = peek_string(annotation, "value")?.unwrap_or_else(|| p.name.clone());
        let suffix = if !types.is_enum(p.ty) {
            ""
        } else if types.version >= V8_0_4 && types.declares_to_json(p.ty) {
            ".toJson()"
        } else if types.version >= V9_6_0 {
            ""
        } else {
            ".name"
        };
        path = path.map(|path| {
            let count = if types.version >= V9_1_8 {
                usize::MAX
            } else {
                1
            };
            path.replacen(
                &format!("{{{value}}}"),
                &format!("${{{}{suffix}}}", p.name),
                count,
            )
        });
    }
    Ok(string_or_null(path.as_deref()))
}

/// `name.member`, or `name?.member` for a nullable parameter.
fn member(types: Types<'_, '_, '_>, p: &Parameter, member: &str) -> String {
    let dot = if types.nullable(p.ty) { "?." } else { "." };
    format!("{}{dot}{member}", p.name)
}

/// The value of a `@Query` or `@Queries`, or of `@Extras`, that is not a
/// basic type, list or map.
fn serialized(types: Types<'_, '_, '_>, parser: Parser, p: &Parameter) -> String {
    match parser {
        Parser::JsonSerializable => member(types, p, "toJson()"),
        Parser::MapSerializable | Parser::DartMappable => member(types, p, "toMap()"),
        Parser::DartJsonMapper => p.name.clone(),
        Parser::FlutterCompute => {
            format!("await compute(serialize{}, {})", types.plain(p.ty), p.name)
        }
    }
}

fn is_plain(types: Types<'_, '_, '_>, ty: TypeId) -> bool {
    types.is_basic(ty) || types.is_core_list(ty) || types.is_core_map(ty)
}

/// The value of a `@Query` or `@Queries` of an extension type.
fn extension_value(types: Types<'_, '_, '_>, parser: Parser, p: &Parameter) -> Option<String> {
    let representation = types.representation(p.ty)?;
    Some(if types.declares_to_json(p.ty) {
        member(types, p, "toJson()")
    } else if is_plain(types, representation) {
        p.name.clone()
    } else {
        serialized(types, parser, p)
    })
}

/// `target.addAll(value)` for each parameter with [annotation].
fn add_all(
    types: Types<'_, '_, '_>,
    parser: Parser,
    m: &Method,
    annotation: &str,
    target: &str,
    blocks: &mut Vec<String>,
) -> Result<()> {
    for (p, _) in m.annotated(types.ctx, annotation) {
        let extension = extension_value(types, parser, p).filter(|_| annotation == "Queries");
        let mut value = if let Some(value) = extension {
            value
        } else if is_plain(types, p.ty) {
            p.name.clone()
        } else {
            types.require_superclass(p.ty)?;
            if types.is_proto_enum(p.ty) {
                member(types, p, "value")
            } else {
                serialized(types, parser, p)
            }
        };
        if types.nullable(p.ty) {
            value.push_str("?? <String,dynamic>{}");
        }
        blocks.push(format!("{target}.addAll({value});"));
    }
    Ok(())
}

/// `_generateExtra`.
fn extra(
    types: Types<'_, '_, '_>,
    parser: Parser,
    m: &Method,
    blocks: &mut Vec<String>,
) -> Result<()> {
    let ctx = types.ctx;
    let mut entries = Entries::default();
    let sources = types.constants.annotation_sources(m.element);
    for (annotation, source) in m.annotations.iter().zip(sources) {
        if !is_retrofit(ctx, annotation, "Extra") {
            continue;
        }
        let Some(data) = peek(annotation, "data").and_then(|d| d.to_map_value()) else {
            continue;
        };
        // The argument is the map, except in a subclass.
        let is_extra =
            class_of(ctx, annotation).is_some_and(|c| ctx.element_name(c.raw()) == Some("Extra"));
        let sources = (source.arguments().filter(|a| is_extra && a.len() == 1))
            .and_then(|a| a[0].1.map_values())
            .filter(|s| s.len() == data.len());
        for (i, (key, value)) in data.iter().enumerate() {
            let source = sources.as_ref().map(|s| &s[i]);
            let key = key
                .to_string_value()
                .context("a key of @Extra is not a string")?;
            entries.insert(string(key), literal::extra(types, value, source)?);
        }
    }
    if types.version >= V9_1_0 {
        let mut typed = m.all(ctx, "TypedExtras");
        // Before 9.1.3 only the first one counts.
        if types.version < V9_1_3 {
            typed.truncate(1);
        }
        for annotation in typed {
            let class = class_of(ctx, annotation).context("@TypedExtras is not a class")?;
            for &field in &ctx.interface(class).fields {
                if let Some((name, Some(value))) = literal::field_value(types, annotation, field)? {
                    entries.insert(string(&name), value);
                }
            }
        }
    }
    let keyword = if types.version >= V8_1_0 {
        "final"
    } else {
        "const"
    };
    blocks.push(format!(
        "{keyword} _extra = {};",
        map("<String, dynamic>", &entries.0)
    ));
    if types.version >= V8_1_0 {
        add_all(types, parser, m, "Extras", "_extra", blocks)?;
    }
    Ok(())
}

/// The value of a `@Query`.
fn query(types: Types<'_, '_, '_>, parser: Parser, p: &Parameter) -> Result<String> {
    types.check_sent(p.ty, false)?;
    if let Some(value) = extension_value(types, parser, p) {
        return Ok(value);
    }
    if is_plain(types, p.ty) {
        return Ok(p.name.clone());
    }
    types.require_superclass(p.ty)?;
    if types.is_proto_enum(p.ty) {
        return Ok(member(types, p, "value"));
    }
    if parser == Parser::JsonSerializable {
        if types.version >= V7_0_2 && types.is(p.ty, "dart:core", "DateTime") {
            // 7.0.2 and 7.0.3 forget to call it.
            let call = if types.version >= V7_0_5 { "()" } else { "" };
            return Ok(member(types, p, &format!("toIso8601String{call}")));
        }
        if types.version >= V7_0_7
            && types.is_enum(p.ty)
            && !(types.version >= V7_0_8 && types.declares_to_json(p.ty))
        {
            return Ok(if types.version >= V9_6_0 {
                p.name.clone()
            } else {
                member(types, p, "name")
            });
        }
    }
    Ok(serialized(types, parser, p))
}

/// `_generateQueries`.
fn queries(
    types: Types<'_, '_, '_>,
    parser: Parser,
    m: &Method,
    blocks: &mut Vec<String>,
) -> Result<()> {
    let mut entries = Vec::new();
    for (p, annotation) in m.annotated(types.ctx, "Query") {
        let key = peek_string(annotation, "value")?.unwrap_or_else(|| p.name.clone());
        entries.push((types.style.raw_string(&key)?, query(types, parser, p)?));
    }
    let entries = map("<String, dynamic>", &entries);
    blocks.push(format!("final queryParameters = {entries};"));
    add_all(types, parser, m, "Queries", "queryParameters", blocks)?;
    if !keeps_null(types, m) && m.parameters.iter().any(|p| types.nullable(p.ty)) {
        blocks.push("queryParameters.removeWhere((k, v) => v == null);".to_owned());
    }
    Ok(())
}

/// The content type of a protobuf message, `of` is the code of the message.
fn protobuf_content_type(of: &str) -> String {
    let name = format!("{of}.info_.qualifiedMessageName");
    string(&format!(
        "application/x-protobuf; ${{{name} == \"\" ? \"\" :\"messageType=${{{name}}}\"}}"
    ))
}

/// The first parameter with `@Body`, when it is a protobuf message.
fn message_body<'m>(types: Types<'_, '_, '_>, m: &'m Method) -> Option<&'m Parameter> {
    let body = m.annotated(types.ctx, "Body").first().map(|b| b.0);
    body.filter(|p| types.is_message_or_base(p.ty))
}

/// `_generateHeaders` and `_generateCache`.
fn headers(types: Types<'_, '_, '_>, api: &RestApi, m: &Method) -> Result<Entries> {
    let ctx = types.ctx;
    let mut headers = Entries(api.headers.clone());
    for annotation in m.all(ctx, "Headers") {
        let value = peek(annotation, "value").and_then(|v| v.to_map_value());
        for (key, value) in value.into_iter().flat_map(|v| v.iter()) {
            let key = key.to_string_value().unwrap_or("null").to_owned();
            headers.insert(key, literal::header(types, value)?);
        }
    }
    for (p, annotation) in m.annotated(ctx, "Header") {
        let key = peek_string(annotation, "value")?.unwrap_or_else(|| p.name.clone());
        headers.insert(key, p.name.clone());
    }
    if let Some(value) = cache_control(types, m)? {
        headers.insert("cache-control".to_owned(), string(&value));
    }
    let returned = types.first_arg(m.returns);
    if let Some(returned) = returned.filter(|&t| types.is_message_or_base(t)) {
        headers.remove_header("accept");
        let value = if types.version >= V8_0_1 {
            protobuf_content_type(&format!("{}.getDefault()", types.plain(returned)))
        } else {
            string("application/x-protobuf")
        };
        headers.insert("accept".to_owned(), value);
    }
    if types.version < V8_0_1 && message_body(types, m).is_some() {
        headers.remove_header("content-type");
        headers.insert("content-type".to_owned(), string("application/x-protobuf"));
    }
    Ok(headers)
}

/// The value of the header of `@CacheControl`.
fn cache_control(types: Types<'_, '_, '_>, m: &Method) -> Result<Option<String>> {
    let Some(cache) = m.annotation(types.ctx, "CacheControl") else {
        return Ok(None);
    };
    let mut values = Vec::new();
    for (field, name) in [
        ("maxAge", "max-age"),
        ("maxStale", "max-stale"),
        ("minFresh", "max-fresh"),
    ] {
        if let Some(seconds) = peek(cache, field).and_then(|v| v.to_int_value()) {
            values.push(format!("{name}={seconds}"));
        }
    }
    for (field, name) in [
        ("noCache", "no-cache"),
        ("noStore", "no-store"),
        ("noTransform", "no-transform"),
        ("onlyIfCached", "only-if-cached"),
    ] {
        if peek(cache, field).and_then(|v| v.to_bool_value()) == Some(true) {
            values.push(name.to_owned());
        }
    }
    let other = peek(cache, "other").and_then(|v| v.to_list_value());
    for value in other.unwrap_or_default() {
        values.extend(value.to_string_value().map(str::to_owned));
    }
    values.retain(|v| !v.is_empty());
    Ok(Some(values.join(", ")))
}

/// The name of the first parameter with [annotation].
fn argument(types: Types<'_, '_, '_>, m: &Method, annotation: &str) -> Option<String> {
    let found = m.annotated(types.ctx, annotation);
    found.first().map(|(p, _)| p.name.clone())
}

/// `_parseOptions`: the argument of `fetch`.
fn options(
    types: Types<'_, '_, '_>,
    m: &Method,
    headers: &Entries,
    path: &str,
    result: TypeId,
    blocks: &mut Vec<String>,
) -> Result<String> {
    let ctx = types.ctx;
    let multipart = m.annotation(ctx, "MultiPart");
    let form = m.annotation(ctx, "FormUrlEncoded");
    if multipart.is_some() && form.is_some() {
        bail!("@MultiPart and @FormUrlEncoded on one method");
    }
    let mut content_type = headers
        .0
        .iter()
        .find(|e| e.0.eq_ignore_ascii_case("content-type"))
        .map(|e| e.1.clone());
    if let Some(annotation) = multipart.or(form) {
        content_type = Some(string_or_null(peek_string(annotation, "mime")?.as_deref()));
    }
    if types.version >= V8_0_1
        && let Some(p) = message_body(types, m)
    {
        content_type = Some(protobuf_content_type(&p.name));
    }
    let response_type = match m.annotation(ctx, "DioResponseType") {
        Some(annotation) => {
            let value = peek(annotation, "responseType");
            let name = value.map(|v| peek_string(v, "_name")).transpose()?;
            let name = name.flatten().unwrap_or_else(|| "json".to_owned());
            Some(format!("ResponseType.{name}"))
        }
        None => None,
    };
    let method = string_or_null(m.http_method.as_deref());
    let combined = || {
        call(
            "_combineBaseUrls",
            &[],
            &["_dio.options.baseUrl", "baseUrl"],
            &[],
        )
    };
    let fallback = || "baseUrl ?? _dio.options.baseUrl".to_owned();

    if let Some(custom) = argument(types, m, "DioOptions") {
        let base_url = if types.version >= V9_0_0 {
            combined()
        } else {
            fallback()
        };
        blocks.push(format!("final newOptions = newRequestOptions({custom});"));
        blocks.push("newOptions.extra.addAll(_extra);".to_owned());
        blocks.push("newOptions.headers.addAll(_dio.options.headers);".to_owned());
        blocks.push("newOptions.headers.addAll(_headers);".to_owned());
        let mut named = vec![("method", method)];
        named.extend(content_type.map(|c| ("contentType", c)));
        named.push(("baseUrl", base_url));
        named.extend(response_type.map(|r| ("responseType", r)));
        named.push(("queryParameters", "queryParameters".to_owned()));
        named.push(("path", path.to_owned()));
        let copy = call("newOptions.copyWith", &[], &[], &named);
        return Ok(format!("{copy}..data = _data"));
    }

    let mut arguments = vec![
        ("method", method),
        ("headers", "_headers".to_owned()),
        ("extra", "_extra".to_owned()),
    ];
    arguments.extend(content_type.map(|c| ("contentType", c)));
    arguments.extend(response_type.map(|r| ("responseType", r)));
    let mut composed = vec![
        ("queryParameters", "queryParameters".to_owned()),
        ("data", "_data".to_owned()),
    ];
    for (annotation, name) in [
        ("CancelRequest", "cancelToken"),
        ("SendProgress", "onSendProgress"),
        ("ReceiveProgress", "onReceiveProgress"),
    ] {
        composed.extend(argument(types, m, annotation).map(|value| (name, value)));
    }
    let compose = call(
        &format!("{}.compose", call("Options", &[], &[], &arguments)),
        &[],
        &["_dio.options", path],
        &composed,
    );
    let base_url = if types.version >= V7_0_1P1 {
        combined()
    } else {
        fallback()
    };
    let request = call(
        &format!("{compose}.copyWith"),
        &[],
        &[],
        &[("baseUrl", base_url)],
    );
    Ok(call(
        "_setStreamType",
        &[&if types.version >= V10_1_1 {
            types.full(result)
        } else {
            types.plain(result)
        }],
        &[&request],
        &[],
    ))
}
