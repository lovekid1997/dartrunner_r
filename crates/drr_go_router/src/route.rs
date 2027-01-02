//! `route_config.dart`: the tree of routes of an annotation, and its code.

use std::cell::RefCell;
use std::collections::HashMap;
use std::rc::Rc;

use anyhow::{Context, Result, bail, ensure};
use dartr_ast::ClassDeclaration;
use dartr_ast_builder::{ParsedUnit, parse_file};
use dartr_element::diagnostics::library_fragment_of;
use dartr_element::{EId, ElementId, ExecutableElement, InterfaceElement};
use dartr_link::dump;
use drr_core::constants::{Value, class_of, peek, peek_string};
use drr_core::element::interface_of;
use drr_core::emit::escape;
use drr_core::generator::Input;
use drr_core::source::class_header;

use crate::types::{
    BOOL_CONVERTER, CONVERT_MAP_VALUE, FROM_NAME, ITERABLES_EQUAL, Parameter, Types, getter_name,
};
use crate::{Version, path};
use dartr_typesystem::TypeExt;

#[derive(Clone, Debug, PartialEq, Eq)]
enum Kind {
    Go { name: Option<String> },
    Relative,
    Shell,
    StatefulShell,
    Branch,
}

impl Kind {
    /// `routeDataClassName`.
    fn data_class(&self) -> &'static str {
        match self {
            Kind::Go { .. } => "GoRouteData",
            Kind::Relative => "RelativeGoRouteData",
            Kind::Shell => "ShellRouteData",
            Kind::StatefulShell => "StatefulShellRouteData",
            Kind::Branch => "StatefulShellBranchData",
        }
    }

    /// `_generateChildrenGetterName`.
    fn children(&self) -> &'static str {
        match self {
            Kind::StatefulShell => "branches",
            _ => "routes",
        }
    }

    fn has_path(&self) -> bool {
        matches!(self, Kind::Go { .. } | Kind::Relative)
    }
}

/// `RouteBaseConfig`.
pub struct Route {
    kind: Kind,
    class: EId<InterfaceElement>,
    /// The paths of the ancestors, and its own. Shells have none.
    paths: Vec<String>,
    is_case_sensitive: bool,
    children: Vec<Route>,
}

impl Route {
    /// `RouteBaseConfig.fromAnnotation`.
    pub fn read(
        types: &Types<'_, '_>,
        annotation: &Value,
        class: EId<InterfaceElement>,
    ) -> Result<Route> {
        let route = Route::read_with(types, annotation, &[], false)?;
        ensure!(
            route.class == class,
            "The @TypedGoRoute annotation must have a type parameter that matches the annotated \
             element."
        );
        Ok(route)
    }

    fn read_with(
        types: &Types<'_, '_>,
        annotation: &Value,
        ancestors: &[String],
        is_ancestor_relative: bool,
    ) -> Result<Route> {
        let ctx = types.ctx();
        let annotation_class = class_of(&ctx, annotation).context("a route is not an object")?;
        let annotation_name = types.name(annotation_class.raw());
        ensure!(
            !is_ancestor_relative || annotation_name != "TypedGoRoute",
            "TypedRelativeGoRoute cannot have a TypedGoRoute descendant."
        );
        let [argument] = ctx.type_arguments(annotation.ty) else {
            bail!("`{annotation_name}` needs one type argument");
        };
        let class = interface_of(&ctx, *argument).context(
            "The type parameter on one of the @TypedGoRoute declarations could not be parsed.",
        )?;
        let kind = match annotation_name {
            "TypedGoRoute" => Kind::Go {
                name: peek_string(annotation, "name")?,
            },
            "TypedRelativeGoRoute" => Kind::Relative,
            "TypedShellRoute" => Kind::Shell,
            "TypedStatefulShellRoute" => Kind::StatefulShell,
            "TypedStatefulShellBranch" => Kind::Branch,
            name => bail!("Unrecognized type {name}"),
        };
        let mut paths = ancestors.to_vec();
        let mut is_case_sensitive = true;
        if kind.has_path() {
            let path = peek_string(annotation, "path")?;
            let path = path.context("Missing `path` value on annotation.")?;
            ensure!(
                kind != Kind::Relative || !path.starts_with('/'),
                "The path for a TypedRelativeGoRoute cannot start with \"/\"."
            );
            paths.push(path);
            is_case_sensitive = peek(annotation, "caseSensitive")
                .and_then(Value::to_bool_value)
                .context("this version of go_router has no `caseSensitive`")?;
        }
        let children = peek(annotation, kind.children()).and_then(Value::to_list_value);
        let children = children.context("an annotation without a list of routes")?;
        let is_relative = is_ancestor_relative || kind == Kind::Relative;
        let children = (children.iter())
            .map(|child| Route::read_with(types, child, &paths, is_relative))
            .collect::<Result<_>>()?;
        Ok(Route {
            kind,
            class,
            paths,
            is_case_sensitive,
            children,
        })
    }

    pub fn class_name<'t>(&self, types: &Types<'t, '_>) -> &'t str {
        types.name(self.class.raw())
    }

    fn own_path(&self) -> &str {
        self.paths.last().map(String::as_str).unwrap_or_default()
    }

    /// This route and all below it.
    fn all(&self) -> Vec<&Route> {
        let mut out = vec![self];
        out.extend(self.children.iter().flat_map(Route::all));
        out
    }
}

/// `reportDuplicateRoutePaths` with the severity `error`. Otherwise it only
/// logs.
pub fn refuse_duplicates(roots: &[Route], types: &Types<'_, '_>) -> Result<()> {
    type Seen = HashMap<String, (EId<InterfaceElement>, String)>;
    let (mut seen, mut seen_in_lower_case) = (Seen::new(), Seen::new());
    let routes = roots.iter().flat_map(Route::all);
    for route in routes.filter(|r| r.kind.has_path()) {
        let joined = path::join(&route.paths, types.version);
        let pattern = path::replace(&joined, types.version, |_, c| format!(":_{c}"));
        let lower = pattern.to_lowercase();
        let existing = seen
            .get(&pattern)
            .or_else(|| seen_in_lower_case.get(&lower));
        let name = route.class_name(types);
        if let Some((class, other)) = existing {
            if *class == route.class && *other == joined {
                bail!(
                    "Duplicate route path detected: {name} is declared more than once at \
                     \"{joined}\"."
                );
            }
            bail!(
                "Duplicate route path detected: \"{other}\" from {} and \"{joined}\" from {name} \
                 both match the same URL pattern.",
                types.name(class.raw())
            );
        }
        let value = (route.class, joined);
        if !route.is_case_sensitive {
            seen_in_lower_case
                .entry(lower)
                .or_insert_with(|| value.clone());
        }
        seen.entry(pattern).or_insert(value);
    }
    Ok(())
}

/// Writes the code for the routes of a library.
pub struct Writer<'w, 'a> {
    types: Types<'w, 'a>,
    input: &'w Input<'w, 'w>,
    /// Files of other libraries.
    parsed: RefCell<HashMap<String, Rc<ParsedUnit>>>,
}

impl<'w, 'a> Writer<'w, 'a> {
    pub fn new(types: Types<'w, 'a>, input: &'w Input<'_, '_>) -> Writer<'w, 'a> {
        Writer {
            types,
            input,
            parsed: RefCell::default(),
        }
    }

    /// `generateMembers`.
    pub fn members(&self, root: &Route) -> Result<Vec<String>> {
        let types = &self.types;
        let getter = getter_name(root.class_name(types));
        let mut out = vec![format!(
            "RouteBase get {getter} => {};\n",
            self.constructor_call(root)
        )];
        for route in root.all() {
            let name = route.class_name(types);
            let code = self.declarations(route);
            out.extend(code.with_context(|| format!("class `{name}`"))?);
        }
        let helpers = [
            (CONVERT_MAP_VALUE, CONVERT_MAP_VALUE_CODE),
            (BOOL_CONVERTER, BOOL_CONVERTER_CODE),
            (FROM_NAME, FROM_NAME_CODE),
            (ITERABLES_EQUAL, ITERABLES_EQUAL_CODE),
        ];
        let mut used = Vec::new();
        for member in &out {
            for (name, code) in helpers {
                if member.contains(name) && !used.contains(&code) {
                    used.push(code);
                }
            }
        }
        out.extend(used.into_iter().map(str::to_owned));
        Ok(out)
    }

    /// `_invokesRouteConstructor`.
    fn constructor_call(&self, route: &Route) -> String {
        let types = &self.types;
        let class = route.class_name(types);
        let mut arguments = String::new();
        let add = |out: &mut String, name: &str, value: String| {
            out.push_str(&format!("{name}: {value},"));
        };
        // The template of 4.0.0 has a line for each, also for one that is absent.
        // The formatter keeps one empty line.
        let has_lines = route.kind == Kind::Relative && types.version < Version::V4_0_1;
        let end_of_line = if has_lines { "\n" } else { "" };
        if route.kind.has_path() {
            add(&mut arguments, "path", escape(route.own_path()));
            arguments.push_str(end_of_line);
            if let Kind::Go { name: Some(name) } = &route.kind {
                add(&mut arguments, "name", escape(name));
            }
            if !route.is_case_sensitive {
                add(&mut arguments, "caseSensitive", "false".to_owned());
            }
            arguments.push_str(end_of_line);
            if types.version >= Version::V4_4_0 {
                let has_on_exit = types.method(route.class, "onExit").is_some();
                add(
                    &mut arguments,
                    "hasOverriddenOnExit",
                    has_on_exit.to_string(),
                );
            }
        }
        let getters: &[&str] = match route.kind {
            Kind::Go { .. } | Kind::Relative => &["parentNavigatorKey"],
            Kind::Shell => &[
                "navigatorKey",
                "parentNavigatorKey",
                "observers",
                "restorationScopeId",
            ],
            Kind::StatefulShell => &[
                "parentNavigatorKey",
                "restorationScopeId",
                "navigatorContainerBuilder",
            ],
            Kind::Branch => &[
                "navigatorKey",
                "restorationScopeId",
                "initialLocation",
                "observers",
                "preload",
            ],
        };
        for getter in getters {
            if self.has_static(route.class, &format!("${getter}")) {
                add(&mut arguments, getter, format!("{class}.${getter}"));
            }
        }
        arguments.push_str(end_of_line);
        match route.kind {
            Kind::Go { .. } | Kind::Relative => {
                add(&mut arguments, "factory", format!("${class}._fromState"));
            }
            Kind::Shell | Kind::StatefulShell => {
                add(
                    &mut arguments,
                    "factory",
                    format!("${class}Extension._fromState"),
                );
            }
            Kind::Branch => {}
        }
        if !route.children.is_empty() {
            let children = route.children.iter();
            let children: String = children
                .map(|c| format!("{},", self.constructor_call(c)))
                .collect();
            add(
                &mut arguments,
                route.kind.children(),
                format!("[{children}]"),
            );
        }
        let function = match route.kind {
            Kind::Branch => "$branch",
            _ => "$route",
        };
        format!("{}.{function}({arguments})", route.kind.data_class())
    }

    /// `_generateParameterGetterCode`: a static field, getter or method.
    fn has_static(&self, class: EId<InterfaceElement>, name: &str) -> bool {
        let ctx = self.types.ctx();
        let data = ctx.interface(class);
        let fields = data.fields.iter().map(|e| e.raw());
        let mut all = fields.chain(data.methods.iter().map(|e| e.raw()));
        all.any(|e| self.types.name(e) == name && dump::is_static(&ctx, e))
    }

    /// The unnamed constructor.
    fn constructor(&self, class: EId<InterfaceElement>) -> Option<ElementId> {
        let ctx = self.types.ctx();
        let mut all = ctx.interface(class).constructors.iter().map(|c| c.raw());
        all.find(|&c| matches!(self.types.name(c), "" | "new"))
    }

    /// `classDeclarations`.
    fn declarations(&self, route: &Route) -> Result<Vec<String>> {
        let class = route.class_name(&self.types);
        match route.kind {
            Kind::Go { .. } | Kind::Relative => self.mixin(route),
            Kind::Branch => Ok(Vec::new()),
            Kind::Shell | Kind::StatefulShell => {
                let constructor = self.constructor(route.class).with_context(|| {
                    format!(
                        "The {} \"{class}\" class must have an unnamed constructor.",
                        route.kind.data_class()
                    )
                })?;
                let keyword = if dump::is_const(&self.types.ctx(), constructor) {
                    "const "
                } else {
                    ""
                };
                Ok(vec![format!(
                    "extension ${class}Extension on {class} {{\n  static {class} \
                     _fromState(GoRouterState state) => {keyword}{class}();\n}}\n"
                )])
            }
        }
    }

    /// Whether the code of [class] has this name in its `with` clause. The mixin
    /// itself is not there yet, so its element does not say that.
    fn has_mixin(&self, class: EId<InterfaceElement>, mixin: &str) -> Result<bool> {
        let ctx = self.types.ctx();
        let data = ctx.element_data(class.raw()).context("a class")?;
        let fragment = library_fragment_of(&ctx, data.first_fragment).context("a file")?;
        let name = self.types.name(class.raw());
        if data.library == Some(self.input.library.element) {
            let units = self.input.library.units.iter();
            return Ok(units
                .filter_map(|unit| mixins(unit, name))
                .any(|m| m.iter().any(|m| m == mixin)));
        }
        let path = ctx.fragment(fragment).source.path.to_string();
        let mut parsed = self.parsed.borrow_mut();
        let unit = if let Some(unit) = parsed.get(&path) {
            unit.clone()
        } else {
            let text = dartr_project::fs::read_string(&path);
            let text = text.with_context(|| format!("cannot read the file of `{name}`"))?;
            let version = ctx.get(data.library.context("a library")?).language_version;
            let version = version.package;
            let text = text.strip_prefix('\u{feff}').unwrap_or(&text);
            let unit = parse_file(text, &path, (version.major, version.minor), &[]);
            let unit = Rc::new(unit);
            parsed.insert(path, unit.clone());
            unit
        };
        Ok(mixins(&unit, name).is_some_and(|m| m.iter().any(|m| m == mixin)))
    }

    /// `_mixinDefinition` and `_enumDeclarations`.
    fn mixin(&self, route: &Route) -> Result<Vec<String>> {
        let types = &self.types;
        let ctx = types.ctx();
        let class = route.class_name(types);
        let data = ctx.interface(route.class);
        ensure!(
            self.has_mixin(route.class, &format!("${class}"))?,
            "Missing mixin clause `with ${class}`"
        );
        let constructor = self.constructor(route.class);
        let constructor = constructor.context("Missing default constructor")?;
        let executable = constructor.cast::<ExecutableElement>();
        let executable = executable.context("a constructor")?;
        let parameters = (ctx.executable(executable).formal_params.iter())
            .map(|&p| types.parameter(p))
            .collect::<Result<Vec<_>>>()?;
        let field = |name: &str| {
            let mut fields = data.fields.iter().map(|f| f.raw());
            fields.find(|&f| types.name(f) == name)
        };
        let getter = |name: &str| {
            let getter = data.getters.iter().find(|g| types.name(g.raw()) == name);
            getter.copied()
        };
        let encode = |name: &str| {
            let getter = getter(name).with_context(|| {
                format!("Could not find a field for the path parameter \"{name}\".")
            })?;
            types.encode(getter.raw(), field(name), &parameters)
        };

        let base = if route.kind == Kind::Relative {
            route.own_path().to_owned()
        } else {
            path::join(&route.paths, types.version)
        };
        let path_names = path::parameter_names(&base, types.version);
        let in_path = |p: &&Parameter| path_names.contains(&p.name);
        let extra = parameters.iter().find(|p| p.is_extra());
        let of_path: Vec<&Parameter> = parameters.iter().filter(in_path).collect();
        let of_query: Vec<&Parameter> = (parameters.iter())
            .filter(|p| !in_path(p) && !p.is_extra())
            .collect();

        // `_fromStateConstructor`.
        let mut arguments = String::new();
        for &parameter in of_path.iter().chain(&of_query).chain(&extra) {
            let name = &parameter.name;
            let is_in_path = in_path(&parameter);
            ensure!(
                !is_in_path
                    || !parameter.is_required
                    || !drr_core::element::has_question(&ctx, parameter.ty),
                "Required parameters in the path cannot be nullable."
            );
            let code = types.decode(parameter, is_in_path, field(name));
            let code = code.with_context(|| format!("parameter `{name}`"))?;
            if parameter.is_named {
                arguments.push_str(&format!("{name}: {code},"));
            } else {
                arguments.push_str(&format!("{code},"));
            }
        }
        let keyword = if arguments.is_empty() && dump::is_const(&ctx, constructor) {
            "const "
        } else {
            ""
        };
        let has_self = !path_names.is_empty() || !of_query.is_empty() || extra.is_some();
        let own = if has_self {
            format!("\n{class} get _self => this as {class};\n")
        } else {
            String::new()
        };

        // `_locationArgs`.
        let mut values = HashMap::new();
        for name in &path_names {
            let code = encode(name)?;
            let executable = getter(name).and_then(|g| g.raw().cast::<ExecutableElement>());
            let ty = dump::return_type(&ctx, executable.context("a getter")?);
            let suffix = if types.is_enum(ty) {
                "!"
            } else if types.is_nullable(ty) {
                "?? ''"
            } else {
                ""
            };
            values.insert(
                name.as_str(),
                format!("${{Uri.encodeComponent({code}{suffix})}}"),
            );
        }
        let location = path::replace(&base, types.version, |name, _| {
            values.get(name).cloned().unwrap_or_default()
        });

        // `_locationQueryParams`.
        let mut query = String::new();
        for &parameter in &of_query {
            let name = &parameter.name;
            types.refuse_nullable_default(parameter)?;
            let condition = if let Some(default) = &parameter.default {
                format!("if ({}) ", types.compare(parameter, default)?)
            } else if types.is_nullable(parameter.ty) {
                format!("if (_self.{name} != null) ")
            } else {
                String::new()
            };
            let key = types.uri_name(parameter)?;
            query.push_str(&format!("{condition}{key}: {},\n", encode(name)?));
        }
        if !query.is_empty() {
            query = format!("queryParams: {{\n{query}}},\n");
        }

        let data_class = route.kind.data_class();
        let extra = if extra.is_some() {
            ", extra: _self.$extra"
        } else {
            ""
        };
        let (getter, suffix, target, relative) = if route.kind == Kind::Relative {
            (
                "subLocation",
                "Relative",
                "relativeLocation",
                "  @override\n  String get relativeLocation => './$subLocation';\n\n",
            )
        } else {
            ("location", "", "location", "")
        };
        let mut out = vec![format!(
            "mixin ${class} on {data_class} {{
  static {class} _fromState(GoRouterState state) => {keyword}{class}({arguments});
  {own}
  @override
  String get {getter} => {data_class}.$location('{location}',{query});

{relative}  @override
  void go{suffix}(BuildContext context) => context.go({target}{extra});

  @override
  Future<T?> push{suffix}<T>(BuildContext context) => context.push<T>({target}{extra});

  @override
  void pushReplacement{suffix}(BuildContext context) =>
      context.pushReplacement({target}{extra});

  @override
  void replace{suffix}(BuildContext context) => context.replace({target}{extra});
}}
"
        )];
        for parameter in of_path.into_iter().chain(of_query) {
            let ty = types.first_argument(parameter.ty).unwrap_or(parameter.ty);
            let represented = types.represented(ty).filter(|&t| types.is_enum(t));
            let found = Some(ty).filter(|&t| types.is_enum(t)).or(represented);
            out.extend(found.map(|ty| types.enum_constants(ty)).transpose()?);
        }
        Ok(out)
    }
}

/// The names in the `with` clause of the class [name] in [unit].
fn mixins(unit: &ParsedUnit, name: &str) -> Option<Vec<String>> {
    let ast = &unit.ast;
    let declarations = ast.list(ast[unit.unit].declarations).iter();
    let mut classes = declarations.filter_map(|&d| ast.cast::<ClassDeclaration>(d));
    let class = classes.find(|&c| class_header(ast, c).0 == name)?;
    let clause = ast[class].with_clause.map(|c| ast.list(ast[c].mixin_types));
    let names = clause.unwrap_or_default().iter();
    Some(
        names
            .map(|&t| ast.tokens.lexeme(ast[t].name).to_owned())
            .collect(),
    )
}

const CONVERT_MAP_VALUE_CODE: &str = r"T? _$convertMapValue<T>(
  String key,
  Map<String, String> map,
  T? Function(String) converter,
) {
  final value = map[key];
  return value == null ? null : converter(value);
}
";

const BOOL_CONVERTER_CODE: &str = r#"bool _$boolConverter(String value) {
  switch (value) {
    case 'true':
      return true;
    case 'false':
      return false;
    default:
      throw UnsupportedError('Cannot convert "$value" into a bool.');
  }
}
"#;

const FROM_NAME_CODE: &str = r"extension<T extends Enum> on Map<T, String> {
  T? _$fromName(String? value) =>
      entries.where((element) => element.value == value).firstOrNull?.key;
}";

const ITERABLES_EQUAL_CODE: &str = r"bool _$iterablesEqual<T>(Iterable<T>? iterable1, Iterable<T>? iterable2) {
  if (identical(iterable1, iterable2)) return true;
  if (iterable1 == null || iterable2 == null) return false;
  final iterator1 = iterable1.iterator;
  final iterator2 = iterable2.iterator;
  while (true) {
    final hasNext1 = iterator1.moveNext();
    final hasNext2 = iterator2.moveNext();
    if (hasNext1 != hasNext2) return false;
    if (!hasNext1) return true;
    if (iterator1.current != iterator2.current) return false;
  }
}";
