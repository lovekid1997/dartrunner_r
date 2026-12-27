//! `lib/src/templates/`.

use std::fmt::Write as _;

use dartr_ast::ParameterKind;

use super::parse::{Parameter, Provider};
use crate::parse::Async;
use crate::{Version, lower_first, public, titled};

/// `buildParamDefinitionQuery`.
fn definition(parameters: &[Parameter]) -> String {
    let of = |is_wanted: fn(ParameterKind) -> bool| {
        let parameters = parameters.iter().filter(|p| is_wanted(p.kind));
        let encoded = parameters.map(|p| {
            let required = if p.kind == ParameterKind::NamedRequired {
                "required "
            } else {
                ""
            };
            let default = p.default.as_ref().map(|d| format!("= {d}"));
            let default = default.unwrap_or_default();
            format!("{required}{}{} {}{default},", p.metadata, p.ty, p.name)
        });
        encoded.collect::<String>()
    };
    let mut out = of(|k| k == ParameterKind::Required);
    let optional = of(|k| k == ParameterKind::Positional);
    if !optional.is_empty() {
        let _ = write!(out, "[{optional}]");
    }
    let named = of(ParameterKind::is_named);
    if !named.is_empty() {
        let _ = write!(out, "{{{named}}}");
    }
    out
}

/// `argumentRecordType`.
fn argument_type(parameters: &[Parameter]) -> String {
    match parameters {
        [] => "Never".to_owned(),
        [only] => only.ty.clone(),
        _ => {
            let of = |is_wanted: fn(ParameterKind) -> bool, with_name: bool| {
                let parameters = parameters.iter().filter(|p| is_wanted(p.kind));
                let encoded = parameters.map(|p| match with_name {
                    true => format!("{} {},", p.ty, p.name),
                    false => format!("{},", p.ty),
                });
                encoded.collect::<String>()
            };
            let required = of(|k| k == ParameterKind::Required, false);
            let optional = of(|k| k == ParameterKind::Positional, false);
            let named = of(ParameterKind::is_named, true);
            let named = if named.is_empty() {
                named
            } else {
                format!("{{{named}}}")
            };
            format!("({required}{optional}{named})")
        }
    }
}

/// `argumentToRecord`.
pub fn argument(parameters: &[Parameter]) -> String {
    match parameters {
        [only] => only.name.clone(),
        _ => format!("({})", invocation(parameters, |p, _| p.name.clone())),
    }
}

/// `buildParamInvocationQuery`, with [value] for each parameter.
fn invocation(parameters: &[Parameter], value: impl Fn(&Parameter, usize) -> String) -> String {
    let arguments = parameters.iter().enumerate().map(|(i, p)| {
        let value = value(p, i);
        if p.is_named() {
            format!("{}: {value},", p.name)
        } else {
            format!("{value},")
        }
    });
    arguments.collect()
}

/// The fields of the record [name], as arguments.
fn from_record(parameters: &[Parameter], name: &str) -> String {
    invocation(parameters, |p, i| {
        if parameters.len() == 1 {
            name.to_owned()
        } else if p.is_named() {
            format!("{name}.{}", p.name)
        } else {
            format!("{name}.${}", i + 1)
        }
    })
}

struct Template<'p> {
    provider: &'p Provider,
    parameters: &'p [Parameter],
    is_new: bool,
    /// `providerTypeName`.
    type_name: String,
    /// `familyTypeName`.
    family_name: String,
    hash_name: String,
    /// `<T, B>`.
    generics: String,
    definition: &'p str,
    argument_type: String,
    /// ` as (int, String)`.
    argument_cast: String,
    /// The class of a notifier.
    notifier: String,
}

/// `visitGeneratorProviderDeclaration` and `NotifierTemplate`.
pub fn write(out: &mut String, provider: &Provider, version: Version) {
    let name = provider.name();
    let generics = if provider.has_type_parameters {
        format!("<{}>", provider.generics.join(", "))
    } else {
        String::new()
    };
    let argument_type = argument_type(&provider.parameters);
    let template = Template {
        provider,
        parameters: &provider.parameters,
        is_new: version >= Version::V4_0_0,
        type_name: provider.element.type_name(),
        family_name: format!("{}Family", titled(name)),
        hash_name: format!("_${}Hash", lower_first(name)),
        notifier: format!("{name}{generics}"),
        generics,
        definition: &provider.generics_definition,
        argument_cast: format!(" as {argument_type}"),
        argument_type,
    };
    template.variable(out);
    template.class(out);
    let _ = write!(
        out,
        "String {}() => r'{}';\n\n",
        template.hash_name, provider.hash
    );
    if provider.element.is_family {
        template.family(out);
    }
    if provider.is_class {
        template.base_of_notifier(out, version);
    }
}

impl Template<'_> {
    fn is_family(&self) -> bool {
        self.provider.element.is_family
    }

    /// `dependencies`.
    fn dependencies(&self) -> String {
        let provider = self.provider;
        if provider.dependencies().is_none() && !provider.is_scoped {
            return "null".to_owned();
        }
        let dependencies = provider.dependencies().unwrap_or_default().iter();
        let names: Vec<&str> = dependencies.map(|d| d.provider_name.as_str()).collect();
        let start = if self.is_new { "" } else { "const " };
        format!(
            "{start}<\u{e000}ProviderOrFamily\u{e001}>[{}]",
            names.join(",")
        )
    }

    /// `allTransitiveDependencies`.
    fn all_transitive_dependencies(&self) -> String {
        let provider = self.provider;
        if provider.transitive.is_none() && !provider.is_scoped {
            return "null".to_owned();
        }
        let count = provider.transitive.as_ref().map_or(0, Vec::len);
        let start = if self.is_new { "" } else { "const " };
        let (open, close) = if count < 4 { ('[', ']') } else { ('{', '}') };
        let fields =
            (0..count).map(|i| format!("{}.$allTransitiveDependencies{i},", self.type_name));
        let fields: String = fields.collect();
        format!("{start}<\u{e000}ProviderOrFamily\u{e001}>{open}{fields}{close}")
    }

    /// `ProviderVariableTemplate`.
    fn variable(&self, out: &mut String) {
        let p = self.provider;
        let class = if self.is_family() {
            &self.family_name
        } else {
            &self.type_name
        };
        let _ = write!(
            out,
            "{}\n@\u{e002}ProviderFor\u{e001}({})\n{}\n{} {} = {class}._();\n\n",
            p.docs,
            p.name(),
            p.metadata,
            if self.is_new { "final" } else { "const" },
            p.element.provider_name,
        );
    }

    /// `ProviderTemplate`.
    fn class(&self, out: &mut String) {
        let p = self.provider;
        let (docs, metadata, name) = (&p.docs, &p.metadata, &self.type_name);
        let (value, created, exposed) = (&p.value, &p.created, &p.exposed);
        let (generics, definition) = (&self.generics, self.definition);
        if p.is_class {
            let base = match p.kind {
                Async::Future => "\u{e000}$AsyncNotifierProvider\u{e001}",
                Async::Stream => "\u{e000}$StreamNotifierProvider\u{e001}",
                Async::No => "\u{e000}$NotifierProvider\u{e001}",
            };
            let _ = writeln!(
                out,
                "{docs} {metadata} final class {name}{definition} extends {base}<{}, {value}> {{",
                self.notifier
            );
        } else {
            let mixins = match p.kind {
                Async::Future => format!(
                    "\u{e000}$FutureModifier\u{e001}<{value}>, \u{e000}$FutureProvider\u{e001}<{value}>"
                ),
                Async::Stream => format!(
                    "\u{e000}$FutureModifier\u{e001}<{value}>, \u{e000}$StreamProvider\u{e001}<{value}>"
                ),
                Async::No => format!("\u{e000}$Provider\u{e001}<{value}>"),
            };
            let _ = write!(
                out,
                "{docs}
{metadata}
final class {name}{definition}
    extends \u{e000}$FunctionalProvider\u{e001}<
        {exposed},
        {value},
        {created}
      >
     with {mixins} {{

"
            );
        }
        self.constructor(out);
        if let Some(transitive) = &p.transitive {
            let keyword = if self.is_new { "final" } else { "const" };
            for (i, dependency) in transitive.iter().enumerate() {
                let _ = writeln!(
                    out,
                    "static {keyword} $allTransitiveDependencies{i} = {dependency};"
                );
            }
            out.push('\n');
        }
        let _ = write!(
            out,
            "  @override\n  String debugGetCreateSourceHash() => {}();\n\n",
            self.hash_name
        );
        if self.is_family() {
            self.to_string(out);
        }
        if p.is_class {
            let _ = write!(
                out,
                "  @\u{e002}$internal\u{e001}\n  @override\n  {0} create() => {0}();\n\n",
                self.notifier
            );
        } else {
            let element = match p.kind {
                Async::Future => "\u{e000}$FutureProviderElement\u{e001}",
                Async::Stream => "\u{e000}$StreamProviderElement\u{e001}",
                Async::No => "\u{e000}$ProviderElement\u{e001}",
            };
            let _ = write!(
                out,
                "  @\u{e002}$internal\u{e001}
  @override
  {element}<{value}> $createElement(
    \u{e000}$ProviderPointer\u{e001} pointer
  ) => {element}(pointer);

  @override
  {created} create(\u{e000}Ref\u{e001} ref) {{
"
            );
            if self.parameters.is_empty() {
                let _ = writeln!(out, "return {}{generics}(ref);", p.name());
            } else {
                let _ = write!(
                    out,
                    "        final argument = this.argument{};\n        return {}{generics}(ref, {});\n      \n",
                    self.argument_cast,
                    p.name(),
                    from_record(self.parameters, "argument")
                );
            }
            out.push_str("}\n");
        }
        if !generics.is_empty() {
            let _ = write!(
                out,
                "$R _captureGenerics<$R>(
  $R Function{definition}() cb
) {{
  return cb{generics}();
}}

"
            );
        }
        if p.kind == Async::No {
            let _ = write!(
                out,
                "  /// {{@macro riverpod.override_with_value}}
  \u{e000}Override\u{e001} overrideWithValue({exposed} value) {{
    return \u{e000}$ProviderOverride\u{e001}(
      origin: this,
      providerOverride: \u{e000}$SyncValueProvider\u{e001}<{value}>(value),
    );
  }}

"
            );
        }
        if self.is_family() {
            self.equals(out);
        }
        out.push_str("}\n");
    }

    fn constructor(&self, out: &mut String) {
        let p = self.provider;
        let mut arguments = String::new();
        let mut parameters = Vec::new();
        if self.is_family() {
            parameters.push(format!("required {} super.from", self.family_name));
        } else {
            arguments.push_str("from: null,");
        }
        if self.parameters.is_empty() {
            arguments.push_str("argument: null,");
        } else {
            parameters.push(format!("required {} super.argument", self.argument_type));
        }
        let parameters = if parameters.is_empty() {
            String::new()
        } else {
            format!("{{{}}}", parameters.join(","))
        };
        let (dependencies, transitive) = if self.is_family() {
            ("null".to_owned(), "null".to_owned())
        } else {
            (self.dependencies(), self.all_transitive_dependencies())
        };
        let _ = write!(
            out,
            "  {docs} {const_}{name}._({parameters}): super(
        {arguments}
        retry: {retry},
        name: r'{provider_name}',
        isAutoDispose: {is_auto_dispose},
        dependencies: {dependencies},
        $allTransitiveDependencies: {transitive},
      );

",
            docs = p.docs,
            const_ = if self.is_new { "" } else { "const " },
            name = self.type_name,
            retry = p.retry,
            provider_name = p.element.provider_name,
            is_auto_dispose = !p.keeps_alive(),
        );
    }

    fn to_string(&self, out: &mut String) {
        let p = self.provider;
        let generics = if p.generics.is_empty() {
            String::new()
        } else {
            let generics: Vec<String> = p.generics.iter().map(|g| format!("${{{g}}}")).collect();
            format!("<{}>", generics.join(", "))
        };
        let argument = match self.parameters {
            [] => "()",
            [_] => "($argument)",
            // A record already has parentheses.
            _ => "$argument",
        };
        let _ = write!(
            out,
            "@override
String toString() {{
  return r'{}'
    '{generics}'
    '{argument}';
}}

",
            p.element.provider_name
        );
    }

    fn equals(&self, out: &mut String) {
        let mut checks = vec![format!("other is {}", self.type_name)];
        let mut hash = "argument.hashCode";
        if !self.provider.generics.is_empty() {
            checks.push("other.runtimeType == runtimeType".to_owned());
            hash = "Object.hash(runtimeType, argument)";
        }
        checks.push("other.argument == argument".to_owned());
        let _ = write!(
            out,
            "  @override
  bool operator ==(Object other) {{
    return {};
  }}

  @override
  int get hashCode {{
    return {hash};
  }}

",
            checks.join(" && ")
        );
    }

    /// `FamilyTemplate`.
    fn family(&self, out: &mut String) {
        let p = self.provider;
        let (docs, metadata, family) = (&p.docs, &p.metadata, &self.family_name);
        let (generics, type_name) = (&self.generics, &self.type_name);
        let provider_name = &p.element.provider_name;
        let mixin = if p.has_type_parameters {
            String::new()
        } else if p.is_class {
            format!(
                " with \u{e000}$ClassFamilyOverride\u{e001}<{}, {}, {}, {}, {}>",
                self.notifier, p.exposed, p.value, p.created, self.argument_type
            )
        } else {
            format!(
                " with \u{e000}$FunctionalFamilyOverride\u{e001}<{}, {}>",
                p.created, self.argument_type
            )
        };
        let argument = if self.parameters.is_empty() {
            String::new()
        } else {
            format!("argument: {},", argument(self.parameters))
        };
        let _ = write!(
            out,
            "{docs}
{metadata}
final class {family} extends \u{e000}$Family\u{e001} {mixin} {{
  {const_}{family}._()
      : super(
        retry: {retry},
        name: r'{provider_name}',
        dependencies: {dependencies},
        $allTransitiveDependencies: {transitive},
        isAutoDispose: {is_auto_dispose},
      );

  {docs}
  {metadata}
  {type_name}{generics} call{definition}({parameters})
    => {type_name}{generics}._(
      {argument}
      from: this
    );

  @override
  String toString() => r'{provider_name}';

",
            const_ = if self.is_new { "" } else { "const " },
            retry = p.retry,
            dependencies = self.dependencies(),
            transitive = self.all_transitive_dependencies(),
            is_auto_dispose = !p.keeps_alive(),
            definition = self.definition,
            parameters = definition(self.parameters),
        );
        if p.has_type_parameters {
            self.overrides(out);
        }
        out.push_str("}\n");
    }

    /// `_writeOverrides`: with type parameters, a mixin cannot do it.
    fn overrides(&self, out: &mut String) {
        let p = self.provider;
        let (created, generics, definition) = (&p.created, &self.generics, self.definition);
        let create_type = if p.is_class {
            format!("{} Function{definition}()", self.notifier)
        } else if self.parameters.is_empty() {
            format!("{created} Function{definition}(\u{e000}Ref\u{e001} ref)")
        } else {
            format!(
                "{created} Function{definition}(\u{e000}Ref\u{e001} ref, {} args,)",
                self.argument_type
            )
        };
        let create = if p.is_class || self.parameters.is_empty() {
            format!("create{generics}")
        } else {
            "(ref) => create(ref, argument)".to_owned()
        };
        let _ = write!(
            out,
            "/// {{@macro riverpod.override_with}}
\u{e000}Override\u{e001} overrideWith({create_type} create) =>
  {};

",
            self.override_(&format!("create: {create}"))
        );
        if p.is_class {
            let _ = write!(
                out,
                "/// {{@macro riverpod.override_with_build}}
\u{e000}Override\u{e001} overrideWithBuild({created} Function{definition}(
  \u{e000}Ref\u{e001} ref,
  {} notifier
) build) =>
  {};

",
                self.notifier,
                self.override_(&format!("runNotifierBuildOverride: build{generics}"))
            );
        }
    }

    fn override_(&self, view: &str) -> String {
        let p = self.provider;
        let has_generics = !p.generics.is_empty();
        let mut out = format!(
            "\u{e000}$FamilyOverride\u{e001}(
    from: this,
    createElement: 
(pointer) {{
      final provider = pointer.origin as {};
",
            self.type_name
        );
        if has_generics {
            let _ = write!(
                out,
                "return provider._captureGenerics({}() {{\nprovider as {}{};\n",
                self.definition, self.type_name, self.generics
            );
        }
        if !p.is_class && !self.parameters.is_empty() {
            let _ = writeln!(
                out,
                "final argument = provider.argument{};",
                self.argument_cast
            );
        }
        let _ = write!(
            out,
            "        return provider.$view({view}).$createElement(pointer);\n      \n"
        );
        if has_generics {
            out.push_str("});\n");
        }
        out + "})"
    }

    /// `NotifierTemplate`.
    fn base_of_notifier(&self, out: &mut String, version: Version) {
        let p = self.provider;
        let (value, exposed, created) = (&p.value, &p.exposed, &p.created);
        let base = if p.is_persisted { "Base" } else { "" };
        let base = format!("_${}{base}", public(p.name()));
        let extended = match p.kind {
            Async::Future => "\u{e000}$AsyncNotifier\u{e001}",
            Async::Stream => "\u{e000}$StreamNotifier\u{e001}",
            Async::No => "\u{e000}$Notifier\u{e001}",
        };
        let mut fields = String::new();
        let mut positional = 0;
        for parameter in self.parameters {
            let source = if self.parameters.len() == 1 {
                "_$args".to_owned()
            } else if parameter.is_named() {
                format!("_$args.{}", parameter.name)
            } else {
                positional += 1;
                format!("_$args.${positional}")
            };
            let Parameter {
                docs,
                metadata,
                ty,
                name,
                ..
            } = parameter;
            let _ = write!(fields, "{docs} {metadata} {ty} get {name} => {source};");
        }
        let arguments = if self.parameters.is_empty() {
            String::new()
        } else {
            format!("late final _$args = ref.$arg{};", self.argument_cast)
        };
        let missing = if p.is_abstract {
            "=> throw \u{e002}MissingScopeException\u{e001}(ref);"
        } else {
            ";"
        };
        let _ = write!(
            out,
            "{docs}
{metadata}
abstract class {base}{definition} extends {extended}<{value}> {{
  {arguments}
  {fields}

{created} build({parameters}){missing}
",
            docs = p.docs,
            metadata = p.metadata,
            definition = self.definition,
            parameters = definition(self.parameters),
        );
        let pass = from_record(self.parameters, "_$args");
        let is_void = value == "void";
        let run = if self.is_new {
            let build = if self.parameters.is_empty() {
                "build".to_owned()
            } else {
                format!("() => build({pass})")
            };
            let start = if version >= Version::V4_0_4 {
                "return "
            } else {
                ""
            };
            format!("{start}element.handleCreate(ref, {build});")
        } else if is_void {
            "element.handleValue(ref, null);".to_owned()
        } else {
            "element.handleValue(ref, created);".to_owned()
        };
        let first = match (self.is_new, is_void) {
            (true, _) => String::new(),
            (false, true) => format!("    build({pass});\n"),
            (false, false) => format!("    final created = build({pass});\n"),
        };
        let returned = if version >= Version::V4_0_4 {
            "\u{e000}WhenComplete\u{e001}"
        } else {
            "void"
        };
        let _ = write!(
            out,
            "  @\u{e002}$mustCallSuper\u{e001}
  @override
  {returned} runBuild() {{
{first}    final ref = this.ref as \u{e000}$Ref\u{e001}<{exposed}, {value}>;
    final element = ref.element as \u{e000}$ClassProviderElement\u{e001}<\u{e000}AnyNotifier\u{e001}<{exposed}, {value}>,
          {exposed}, Object?, Object?>;
    {run}
  }}
}}

"
        );
    }
}
