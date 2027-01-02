//! `lib/src/code_builder/`: the code for the routes of a router.

use anyhow::{Result, bail};
use drr_core::emit::{self, CodeBuilder, call, link, parameters, reference, string};
use regress::Regex;

use crate::Version;
use crate::model::{Function, Parameter, Route, Router, Source, Type};

const AUTO_ROUTE: &str = "package:auto_route/auto_route.dart";
const COLLECTION: &str = "package:collection/collection.dart";

/// Between what the original writes before the body, to give prefixes, and the
/// body. Not a character of any text.
const START: char = '\u{fdd1}';

type Import = String;

/// `generateLibrary`.
pub struct Emitter<'e> {
    pub version: Version,
    pub router: &'e Router,
    /// The name of the file with the annotation.
    pub file: &'e str,
    /// The option `ignore_for_file`.
    pub ignored: &'e [String],
    pub style: CodeBuilder,
}

fn capitalize(text: &str) -> String {
    let mut chars = text.chars();
    let first = chars.next().map(|c| c.to_uppercase().to_string());
    first.unwrap_or_default() + chars.as_str()
}

/// A `final` variable.
fn variable(name: &str, value: &str) -> String {
    format!("final {name} = {value};")
}

/// An entry for the named arguments of [call].
type Named<'n> = (&'n str, String);

/// Whether the original compares it with a class of `package:collection`.
fn equality(ty: &Type<Import>) -> Option<&'static str> {
    Some(match ty.name.as_str() {
        "List" => "ListEquality",
        "Set" => "SetEquality",
        "Map" => "MapEquality",
        "Iterable" => "IterableEquality",
        _ => return None,
    })
}

/// `getterMethodName`.
fn getter(ty: &Type<Import>) -> String {
    let kind = match ty.name.as_str() {
        "String" => "String",
        "int" => "Int",
        "double" => "Double",
        "num" => "Num",
        "bool" => "Bool",
        "List" => "List",
        _ => return "get".to_owned(),
    };
    format!("{}{kind}", if ty.is_nullable { "opt" } else { "get" })
}

/// `_getUrlPartAssignment`.
fn url_part(p: &Parameter<Import>) -> String {
    let target = match p.source {
        Source::Path | Source::InheritedPath => "pathParams",
        Source::Query => "queryParams",
        Source::Fragment | Source::Arguments => return "data.fragment".to_owned(),
    };
    let name = string(&p.alias);
    let arguments: Vec<&str> = std::iter::once(name.as_str())
        .chain(p.default.as_deref())
        .collect();
    call(&format!("{target}.{}", getter(&p.ty)), &[], &arguments, &[])
}

/// `getSafeName`.
fn safe_name(p: &Parameter<Import>) -> String {
    match p.name.as_str() {
        "children" => "children0".to_owned(),
        name => name.to_owned(),
    }
}

impl Emitter<'_> {
    /// `Reference(symbol, url)`. A part has the imports of its library.
    fn reference(&self, symbol: &str, url: Option<&str>) -> String {
        match url.filter(|_| !self.router.is_part) {
            Some(url) => reference(symbol, url),
            None => symbol.to_owned(),
        }
    }

    fn auto_route(&self, symbol: &str) -> String {
        self.reference(symbol, Some(AUTO_ROUTE))
    }

    /// `ResolvedType.refer`.
    fn ty(&self, ty: &Type<Import>) -> String {
        let question = if ty.is_nullable { "?" } else { "" };
        if !ty.is_record {
            let name = self.reference(&ty.name, ty.element.as_deref());
            return format!("{name}{}{question}", self.arguments(&ty.arguments));
        }
        let (named, positional): (Vec<_>, Vec<_>) =
            { ty.arguments.iter() }.partition(|t| t.name_in_record.is_some());
        let mut fields: Vec<String> = positional.iter().map(|t| self.ty(t)).collect();
        if !named.is_empty() {
            let named = named.iter().map(|t| {
                let name = t.name_in_record.as_deref().unwrap_or_default();
                format!("{} {name}", self.ty(t))
            });
            fields.push(format!("{{{}}}", named.collect::<Vec<_>>().join(", ")));
        }
        let is_single = positional.len() == 1 && named.is_empty();
        let comma = if is_single { "," } else { "" };
        format!("({}{comma}){question}", fields.join(", "))
    }

    fn arguments(&self, types: &[Type<Import>]) -> String {
        if types.is_empty() {
            return String::new();
        }
        let types: Vec<String> = types.iter().map(|t| self.ty(t)).collect();
        format!("<{}>", types.join(", "))
    }

    /// `funRefer`.
    fn function(&self, function: &Function<Import>, is_nullable: bool) -> String {
        let all = &function.parameters;
        let pick = |is_positional: bool, is_optional: bool| {
            all.iter()
                .filter(move |p| p.is_positional == is_positional && p.is_optional == is_optional)
        };
        let required: Vec<String> = pick(true, false).map(|p| self.ty(&p.ty)).collect();
        let mut optional: Vec<String> = pick(true, true).map(|p| self.ty(&p.ty)).collect();
        let is_named = optional.is_empty();
        if is_named {
            let named = |p: &Parameter<Import>| format!("{} {}", self.ty(&p.ty), p.name);
            if self.version < Version::V10_0_0 {
                // In their order, and without the keyword.
                optional.extend(all.iter().filter(|p| !p.is_positional).map(named));
            } else {
                optional.extend(pick(false, false).map(|p| format!("required {}", named(p))));
                optional.extend(pick(false, true).map(named));
            }
        }
        let question = if is_nullable { "?" } else { "" };
        let parameters = parameters(&required, &optional, is_named);
        format!(
            "{} Function({parameters}){question}",
            self.ty(&function.returns)
        )
    }

    fn type_of(&self, p: &Parameter<Import>) -> String {
        match &p.function {
            Some(function) => self.function(function, p.ty.is_nullable),
            None => self.ty(&p.ty),
        }
    }

    /// The name of the route class.
    fn name(&self, route: &Route<Import>) -> Result<String> {
        if let Some(name) = &route.name {
            return Ok(capitalize(name));
        }
        let parts: Vec<&str> = (self.router.replace.iter())
            .flat_map(|r| r.split(','))
            .collect();
        let [pattern, replacement] = parts.as_slice() else {
            return Ok(capitalize(&format!("{}Route", route.class)));
        };
        let Ok(pattern) = Regex::new(pattern) else {
            bail!("`replaceInRouteName` is not a valid regular expression: {pattern}");
        };
        let (mut out, mut from) = (String::new(), 0);
        for found in pattern.find_iter(&route.class) {
            out.push_str(&route.class[from..found.start()]);
            out.push_str(replacement);
            from = found.end();
        }
        out.push_str(&route.class[from..]);
        Ok(capitalize(&out))
    }

    fn is_deferred(&self, route: &Route<Import>) -> bool {
        route.is_deferred.unwrap_or(self.router.is_deferred)
    }

    /// The file before formatting, without header. [routes] are sorted.
    pub fn library(&self, mut routes: Vec<Route<Import>>) -> Result<String> {
        let deferred = |r: &&Route<Import>| r.is_deferred == Some(true);
        if self.router.is_part && (self.router.is_deferred || routes.iter().any(|r| deferred(&r))) {
            bail!("deferred loading does not work with a part: import the generated file instead");
        }
        // One page that is deferred makes all routes to it deferred.
        let pages: Vec<(Option<Import>, String)> = { routes.iter().filter(deferred) }
            .map(|r| (r.page.element.clone(), r.page.name.clone()))
            .collect();
        for route in &mut routes {
            if pages
                .iter()
                .any(|(import, name)| *import == route.page.element && *name == route.page.name)
            {
                route.is_deferred = Some(true);
            }
        }
        // The last one with a name counts, at the place of the first one.
        let mut named: Vec<(String, &Route<Import>)> = Vec::new();
        for route in &routes {
            let name = self.name(route)?;
            match named.iter_mut().find(|n| n.0 == name) {
                Some(found) => found.1 = route,
                None => named.push((name, route)),
            }
        }
        let (mut first, mut body) = (String::new(), String::new());
        for (name, route) in &named {
            self.route(name, route, &mut first, &mut body);
        }
        let (imports, body) = link(&format!("{first}{START}{body}"), &[], &|_, i| {
            format!("_i{}", i + 1)
        });
        let body = body.split_once(START).map_or("", |b| b.1);

        let mut out = "// ignore_for_file: type=lint\n// coverage:ignore-file\n".to_owned();
        for ignored in self.ignored {
            out.push_str(&format!("// ignore_for_file: {ignored}\n"));
        }
        out.push('\n');
        if self.router.is_part {
            out.push_str(&format!("part of '{}';", self.file));
        } else if !imports.is_empty() {
            let end = self.style.end_of_ignores();
            out.push_str("// ignore_for_file: no_leading_underscores_for_library_prefixes");
            out.push_str(end);
            out.push_str(&self.defer(&imports, &routes));
        }
        Ok(out + body)
    }

    /// `DeferredPagesAllocator.imports`: the first page of a library decides.
    fn defer(&self, imports: &str, routes: &[Route<Import>]) -> String {
        let mut out = imports.to_owned();
        let mut seen: Vec<&str> = Vec::new();
        for route in routes {
            let Some(import) = route.page.element.as_deref().filter(|i| !seen.contains(i)) else {
                continue;
            };
            seen.push(import);
            if self.is_deferred(route) {
                let directive = format!("import '{import}' as ");
                out = out.replace(&directive, &format!("import '{import}' deferred as "));
            }
        }
        out
    }

    /// `buildRouteInfoAndArgs`. [first] gets what the original writes before all
    /// other code.
    fn route(&self, name: &str, route: &Route<Import>, first: &mut String, body: &mut String) {
        let page = self.ty(&route.page);
        first.push_str(&page);
        let own: Vec<&Parameter<Import>> = { route.parameters.iter() }
            .filter(|p| p.source != Source::InheritedPath)
            .collect();
        let arguments = format!("{name}Args");
        let base = if own.is_empty() { "void" } else { &arguments };
        body.push_str(&format!(
            "/// generated route for \n/// [{page}]\nclass {name} extends {}<{base}> {{",
            self.auto_route("PageRouteInfo")
        ));
        let mut declared = self.parameters(&own, false, true, first);
        declared.push(format!(
            "List<{}>? children",
            self.auto_route("PageRouteInfo")
        ));
        let prefix = if route.parameters.is_empty() {
            "const "
        } else {
            ""
        };
        body.push_str(&format!(
            "{prefix}{name}({}) : {};\n\n",
            parameters(&[], &declared, true),
            self.super_call(name, route, &own)
        ));
        body.push_str(&format!("static const String name = {};\n\n", string(name)));
        let info = self.auto_route("PageInfo");
        let builder = self.builder(name, route, &own);
        body.push_str(&format!(
            "static {info} page = {};\n\n}}\n",
            call(&info, &[], &["name"], &[("builder", builder)])
        ));
        if !own.is_empty() {
            self.arguments_class(name, &own, first, body);
        }
    }

    /// `buildArgParams`.
    fn parameters(
        &self,
        own: &[&Parameter<Import>],
        is_field: bool,
        is_safe: bool,
        first: &mut String,
    ) -> Vec<String> {
        let parameter = |p: &&Parameter<Import>| {
            let mut out = String::new();
            if p.is_required || p.is_positional {
                out.push_str("required ");
            }
            if is_field {
                out.push_str("this.");
            } else {
                out.push_str(&format!("{} ", self.type_of(p)));
            }
            out.push_str(&if is_safe {
                safe_name(p)
            } else {
                p.name.clone()
            });
            if let Some(default) = self.default(p, first) {
                out.push_str(&format!(" = {default}"));
            }
            out
        };
        own.iter().map(parameter).collect()
    }

    fn default(&self, p: &Parameter<Import>, first: &mut String) -> Option<String> {
        let code = p.default.as_deref()?;
        let import = p.ty.element.as_deref();
        if !code.contains("const") {
            return Some(self.reference(code, import));
        }
        if self.version >= Version::V10_0_0 {
            for empty in ["[]", "{}"] {
                if code.contains(empty) {
                    return Some(format!("const {empty}"));
                }
            }
        }
        let code = self.reference(&code.replace("const", ""), import);
        first.push_str(&code);
        Some(format!("const {code}"))
    }

    /// The call of the constructor of `PageRouteInfo`.
    fn super_call(&self, name: &str, route: &Route<Import>, own: &[&Parameter<Import>]) -> String {
        let mut named: Vec<Named<'_>> = Vec::new();
        if !own.is_empty() {
            let value = |p: &Parameter<Import>| {
                if self.version >= Version::V10_0_0 {
                    safe_name(p)
                } else {
                    p.name.clone()
                }
            };
            let values: Vec<Named<'_>> = own.iter().map(|p| (p.name.as_str(), value(p))).collect();
            named.push(("args", call(&format!("{name}Args"), &[], &[], &values)));
        }
        let raw = |source: Source| -> Vec<(String, String)> {
            let all = own.iter().filter(|p| p.source == source);
            // As the keys of a map.
            let mut out: Vec<(String, String)> = Vec::new();
            for p in all {
                let (key, value) = (string(&p.alias), p.name.clone());
                match out.iter_mut().find(|o| o.0 == key) {
                    Some(found) => found.1 = value,
                    None => out.push((key, value)),
                }
            }
            out
        };
        for (key, source) in [
            ("rawPathParams", Source::Path),
            ("rawQueryParams", Source::Query),
        ] {
            let values = raw(source);
            if !values.is_empty() {
                named.push((key, emit::map("", &values)));
            }
        }
        if let Some(p) = route
            .parameters
            .iter()
            .find(|p| p.source == Source::Fragment)
        {
            named.push(("fragment", p.name.clone()));
        }
        named.push(("initialChildren", "children".to_owned()));
        if self.version >= Version::V10_1_0 && !self.router.has_equality {
            named.push(("argsEquality", "false".to_owned()));
        }
        call("super", &[], &[&format!("{name}.name")], &named)
    }

    /// `_buildMethod`.
    fn builder(&self, name: &str, route: &Route<Import>, own: &[&Parameter<Import>]) -> String {
        let all = &route.parameters;
        let is_deferred = self.is_deferred(route);
        let page = self.ty(&route.page);
        let mut value = if route.is_const && !is_deferred {
            format!("const {page}()")
        } else {
            let argument = |p: &Parameter<Import>| format!("args.{}", p.name);
            let positional: Vec<String> = { all.iter() }
                .filter(|p| p.is_positional)
                .map(argument)
                .collect();
            let positional: Vec<&str> = positional.iter().map(String::as_str).collect();
            let named = all.iter().filter(|p| !p.is_positional).map(|p| {
                let is_inherited = p.source == Source::InheritedPath;
                (
                    p.name.as_str(),
                    if is_inherited {
                        url_part(p)
                    } else {
                        argument(p)
                    },
                )
            });
            call(&page, &[], &positional, &named.collect::<Vec<_>>())
        };
        if route.is_wrapped {
            value = call(
                &self.auto_route("WrappedRoute"),
                &[],
                &[],
                &[("child", value)],
            );
        }
        if is_deferred {
            let load = self.reference("loadLibrary", route.page.element.as_deref());
            let page = format!("() => {value}");
            value = call(
                &self.auto_route("DeferredWidget"),
                &[],
                &[&load, &page],
                &[],
            );
        }
        let is_unparsable = all.iter().any(Parameter::is_unparsable);
        let has_inherited = own.len() != all.len();
        let mut out = "(data) {".to_owned();
        if !is_unparsable && all.iter().any(Parameter::is_in_path) || has_inherited {
            out.push_str(&variable("pathParams", "data.inheritedPathParams"));
        }
        if !is_unparsable && all.iter().any(Parameter::is_in_query) {
            out.push_str(&variable("queryParams", "data.queryParams"));
        }
        if !own.is_empty() {
            let arguments = format!("{name}Args");
            let mut named = Vec::new();
            if !is_unparsable {
                let is_plain = !all.iter().any(|p| p.is_in_path() || p.is_in_query());
                let other = if is_plain {
                    format!("const {arguments}()")
                } else {
                    let parts = own.iter().filter(|p| p.source != Source::Arguments);
                    let parts: Vec<Named<'_>> =
                        parts.map(|p| (p.name.as_str(), url_part(p))).collect();
                    call(&arguments, &[], &[], &parts)
                };
                named.push(("orElse", format!("() => {other}")));
            }
            out.push_str(&variable(
                "args",
                &call("data.argsAs", &[&arguments], &[], &named),
            ));
        }
        out + &format!("return {value};}}")
    }

    fn arguments_class(
        &self,
        route: &str,
        own: &[&Parameter<Import>],
        first: &mut String,
        body: &mut String,
    ) {
        let name = format!("{route}Args");
        // Before 10.0.0, `children` has another name here too.
        let is_safe = self.version < Version::V10_0_0;
        let declared = self.parameters(own, true, is_safe, first);
        body.push_str(&format!(
            "class {name} {{const {name}({});\n\n",
            parameters(&[], &declared, true)
        ));
        for p in own {
            body.push_str(&format!("final {} {};\n\n", self.type_of(p), p.name));
        }
        let fields: Vec<String> = own.iter().map(|p| format!("{0}: ${0}", p.name)).collect();
        body.push_str(&format!(
            "@override String toString() {{return {};}}\n",
            string(&format!("{name}{{{}}}", fields.join(", ")))
        ));
        if self.router.has_equality && self.version >= Version::V10_0_0 {
            self.equality(&name, own, body);
        }
        body.push_str("}\n");
    }

    fn equality(&self, name: &str, own: &[&Parameter<Import>], body: &mut String) {
        let own = || own.iter().filter(|p| p.function.is_none());
        let class = |p: &Parameter<Import>| {
            let class = self.reference(equality(&p.ty)?, Some(COLLECTION));
            let has_types = self.version >= Version::V10_2_5;
            let types = if has_types {
                self.arguments(&p.ty.arguments)
            } else {
                String::new()
            };
            Some(format!("const {class}{types}()"))
        };
        let equals = own().map(|p| match class(p) {
            Some(class) => call(
                &format!("{class}.equals"),
                &[],
                &[&p.name, &format!("other.{}", p.name)],
                &[],
            ),
            None => format!("{0} == other.{0}", p.name),
        });
        body.push_str(&format!(
            "\n@override bool operator ==(Object other) {{if (identical(this, other)) return true;\n\
             if (other is! {name}) return false;\nreturn {};}}\n",
            equals.collect::<Vec<_>>().join(" && ")
        ));
        let hashes = own().map(|p| match class(p) {
            Some(class) => format!("{class}.hash({})", p.name),
            None => format!("{}.hashCode", p.name),
        });
        let hashes = hashes.collect::<Vec<_>>().join(" ^ ");
        body.push_str(&format!("\n@override int get hashCode => {hashes};\n"));
        if self.style.end_of_lambda().ends_with("\n\n") {
            body.push('\n');
        }
    }
}
