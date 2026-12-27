//! The implementation class. Ported from `_implementClass`,
//! `_generateConstructor` and `_generateMethod` of
//! `retrofit_generator/lib/src/generator.dart`.

use anyhow::{Context, Result};
use dartr_ast::ParameterKind;
use drr_core::element::display;
use drr_core::emit::{parameters, string};

use crate::Config;
use crate::Version::*;
use crate::parse::{Constructor, Method, Parameter, RestApi};
use crate::request;
use crate::types::Types;

const SET_STREAM_TYPE: &str =
    "RequestOptions _setStreamType<T>(RequestOptions requestOptions) { if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions; } ";

const COMBINE_BASE_URLS: &str = "String _combineBaseUrls(String dioBaseUrl, String? baseUrl, ) {             if (baseUrl == null || baseUrl.trim().isEmpty) {
              return dioBaseUrl;
            }
            
            final url = Uri.parse(baseUrl);
            
            if (url.isAbsolute) {
              return url.toString();
            }
            
            return Uri.parse(dioBaseUrl).resolveUri(url).toString();
           } ";

/// `_generateOptionsCastMethod`.
const NEW_REQUEST_OPTIONS: &str = "RequestOptions newRequestOptions(Object? options) {
         if (options is RequestOptions) {
            return options as RequestOptions;
          }
          if (options is Options) {
            return RequestOptions(
              method: options.method,
              sendTimeout: options.sendTimeout,
              receiveTimeout: options.receiveTimeout,
              extra: options.extra,
              headers: options.headers,
              responseType: options.responseType,
              contentType: options.contentType.toString(),
              validateStatus: options.validateStatus,
              receiveDataWhenStatusError: options.receiveDataWhenStatusError,
              followRedirects: options.followRedirects,
              maxRedirects: options.maxRedirects,
              requestEncoder: options.requestEncoder,
              responseDecoder: options.responseDecoder,
              path: '',
            );
          }
          return RequestOptions(path: '');
        } ";

fn ignores(config: &Config) -> String {
    let mut out = if config.version >= V10_2_11 {
        "// ignore_for_file: type=lint\n".to_owned()
    } else {
        String::new()
    };
    out.push_str("// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers");
    if config.version >= V8_1_1 {
        out.push_str(",unused_element");
    }
    if config.version >= V9_1_4 {
        out.push_str(",unnecessary_string_interpolations");
    }
    if config.version >= V9_3_0 {
        out.push_str(",unused_element_parameter");
    }
    if config.version >= V10_1_0 {
        out.push_str(",avoid_unused_constructor_parameters,unreachable_from_main");
    }
    if config.version >= V10_2_6 {
        out.push_str(",avoid_redundant_argument_values");
    }
    out
}

/// `_implementClass`, before formatting.
pub fn class(
    types: Types<'_, '_, '_>,
    api: &RestApi,
    config: &Config,
    has_custom_options: bool,
) -> Result<String> {
    let generics = |names: &[String]| {
        if names.is_empty() {
            String::new()
        } else {
            format!("<{}>", names.join(","))
        }
    };
    let relation = if api.constructors.is_empty() {
        "implements"
    } else {
        "extends"
    };
    let name = config
        .class_name
        .clone()
        .unwrap_or_else(|| format!("_{}", api.name));
    let mut out = format!(
        "{}\n\nclass {name}{} {relation} {}{} {{",
        ignores(config),
        generics(&api.type_parameters),
        api.name,
        generics(&api.type_parameter_declarations),
    );
    if api.constructors.is_empty() {
        out.push_str(&constructor(types, api, &name, None));
    }
    for c in &api.constructors {
        out.push_str(&constructor(types, api, &name, Some(c)));
    }
    out.push_str("final Dio _dio;\n\nString? baseUrl;\n\n");
    if config.version >= V8_2_0 {
        out.push_str("final ParseErrorLogger? errorLogger;\n\n");
    }
    for m in &api.methods {
        if m.is_abstract {
            let method = method(types, api, m, config);
            out.push_str(&method.with_context(|| format!("method {}", m.name))?);
            out.push('\n');
        }
        if let Some(adapter) = &m.adapter {
            out.push_str(&adapter_method(types, m, &adapter.call));
            out.push('\n');
        }
    }
    if has_custom_options {
        let mut code = NEW_REQUEST_OPTIONS.to_owned();
        if config.version >= V10_0_4 {
            code = code.replace("return options as RequestOptions;", "return options;");
        }
        if config.version >= V10_2_8 {
            code = code.replace(
                "options.contentType.toString()",
                "options.contentType?.toString()",
            );
        }
        out.push_str(&code);
        out.push('\n');
    }
    out.push_str(SET_STREAM_TYPE);
    if config.version >= V7_0_1P1 {
        out.push('\n');
        out.push_str(COMBINE_BASE_URLS);
    }
    out.push_str("\n }\n");
    Ok(out)
}

/// `_generateConstructor`.
fn constructor(
    types: Types<'_, '_, '_>,
    api: &RestApi,
    class_name: &str,
    parent: Option<&Constructor>,
) -> String {
    let mut required = vec!["this._dio".to_owned()];
    let mut optional = vec!["this.baseUrl".to_owned()];
    if types.version >= V8_2_0 {
        optional.push("this.errorLogger".to_owned());
    }
    let mut out = class_name.to_owned();
    let mut initializer = String::new();
    if let Some(parent) = parent {
        let mut target = "super".to_owned();
        if !parent.name.is_empty() {
            target.push_str(&format!(".{}", parent.name));
            out.push_str(&format!(".{}", parent.name));
        }
        for p in &parent.parameters {
            let code = format!("{} {}", types.plain(p.ty), p.name);
            if !p.is_optional() || p.name.starts_with('_') {
                required.push(code);
            } else {
                optional.push(code);
            }
        }
        let arguments: Vec<String> = parent
            .parameters
            .iter()
            .map(|p| match p.is_named() {
                true => format!("{0}: {0}", p.name),
                false => p.name.clone(),
            })
            .collect();
        initializer = format!(" : {target}({})", arguments.join(","));
    }
    let list = parameters(&required, &optional, true);
    out.push_str(&format!("({list}){initializer}"));
    if api.base_url.is_empty() {
        out.push(';');
    } else {
        out.push_str(&format!(" {{ baseUrl ??= {}; }}", string(&api.base_url)));
    }
    out.push_str("\n\n");
    out
}

/// `_generateParameters`: the parameters of a method.
fn method_parameters(types: Types<'_, '_, '_>, m: &Method) -> String {
    let parameter = |p: &Parameter| {
        // Before 6.0.0+3 the types come from the overridden method.
        let ty = if types.version < V6_0_0P3 {
            String::new()
        } else {
            display(types.ctx, p.ty)
        };
        let is_required = if types.version >= V9_3_0 {
            p.kind == ParameterKind::NamedRequired
        } else {
            p.is_named() && !types.nullable(p.ty) && p.default.is_none()
        };
        let required = if is_required { "required " } else { "" };
        // The original adds a default value to optional parameters only.
        match &p.default {
            Some(value) => format!("{required}{ty} {} = {value}", p.name),
            None => format!("{required}{ty} {}", p.name),
        }
    };
    let (optional, required): (Vec<&Parameter>, Vec<&Parameter>) = m
        .parameters
        .iter()
        .partition(|p| p.is_optional() || p.is_named());
    let is_named = optional.iter().any(|p| p.is_named());
    let codes = |list: &[&Parameter]| list.iter().map(|p| parameter(p)).collect::<Vec<_>>();
    parameters(&codes(&required), &codes(&optional), is_named)
}

/// `_generateMethod`, since 9.1.7 `_generateApiCallMethod` and
/// `_generatePrivateApiCallMethod`.
fn method(types: Types<'_, '_, '_>, api: &RestApi, m: &Method, config: &Config) -> Result<String> {
    let generics = match m.type_parameters.as_slice() {
        [] => String::new(),
        names => format!("<{}>", names.join(",")),
    };
    let returns_value = types
        .first_arg(m.returns)
        .is_some_and(|t| !types.is_void(t));
    let use_result = if config.use_result && returns_value {
        "@useResult "
    } else {
        ""
    };
    let (start, returns, name) = match &m.adapter {
        Some(adapter) => ("", types.plain(adapter.original), format!("_{}", m.name)),
        None => ("@override ", types.full(m.returns), m.name.clone()),
    };
    // `returns` has the name of an alias, but not that of a `Future`.
    let is_async = if types.version >= V9_1_7 {
        returns.starts_with("Future<")
    } else {
        m.is_future
    };
    Ok(format!(
        "{start}{use_result}{returns} {name}{generics}({}) {} {{ {} }} ",
        method_parameters(types, m),
        if is_async { "async" } else { "async*" },
        request::generate(types, api, m, config)?.join("\n"),
    ))
}

/// `_generateAdapterMethod`.
fn adapter_method(types: Types<'_, '_, '_>, m: &Method, call: &str) -> String {
    let (named, positional): (Vec<&Parameter>, Vec<&Parameter>) =
        m.parameters.iter().partition(|p| p.is_named());
    let positional = positional.iter().map(|p| format!("{},", p.name));
    let named = named.iter().map(|p| format!("{0}: {0},", p.name));
    let arguments: String = positional.chain(named).collect();
    format!(
        "@override {} {}({}) {{ return {call}().adapt(() => _{}({arguments}),); }} ",
        types.full(m.returns),
        m.name,
        method_parameters(types, m),
        m.name,
    )
}
