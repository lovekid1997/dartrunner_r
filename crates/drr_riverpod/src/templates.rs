//! `lib/src/templates/`.

use std::fmt::Write as _;

use dartr_ast::ParameterKind;

use crate::parse::{Async, Parameter, Provider};
use crate::{Options, Version, public, titled};

/// The last lines of the output.
pub fn ignores(version: Version) -> String {
    let mut rules = "subtype_of_sealed_class, invalid_use_of_internal_member".to_owned();
    if version >= Version::V2_3_2 {
        rules.push_str(", invalid_use_of_visible_for_testing_member");
    }
    if version >= Version::V2_6_1 {
        rules.push_str(", deprecated_member_use_from_same_package");
    }
    format!("// ignore_for_file: type=lint\n// ignore_for_file: {rules}\n")
}

/// Before the types for `ref`.
fn deprecation(version: Version) -> &'static str {
    if version >= Version::V2_6_1 {
        "@Deprecated('Will be removed in 3.0. Use Ref instead')\n// ignore: unused_element\n"
    } else {
        ""
    }
}

const HASH_UTILS: &str = "\
/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}
";

/// Writes the code for [provider]. [has_families]: whether `_SystemHash` is
/// written.
pub fn write(
    out: &mut String,
    provider: &Provider,
    options: &Options,
    version: Version,
    has_families: &mut bool,
) {
    let name = &provider.name;
    let hash_name = format!("_${}Hash", crate::lower_first(public(name)));
    // Without a line break, which shows before `/**/`.
    let _ = write!(out, "String {hash_name}() => r'{}';", provider.hash);
    let hash = format!("const bool.fromEnvironment('dart.vm.product') ? null : {hash_name}");
    // The base class of a notifier. The name of a provider that is not a
    // family decides whether it is private.
    let notifier = if options.provider_name(name, false).starts_with('_') {
        format!("_${}", &name[1..])
    } else {
        format!("_${name}")
    };
    if !provider.parameters.is_empty() {
        if !std::mem::replace(has_families, true) {
            out.push_str(HASH_UTILS);
        }
        family(out, provider, options, version, &hash, &notifier);
    } else if provider.is_class {
        class(out, provider, options, version, &hash, &notifier);
    } else {
        function(out, provider, options, version, &hash);
    }
}

fn leading(provider: &Provider) -> &'static str {
    if provider.keep_alive {
        ""
    } else {
        "AutoDispose"
    }
}

/// `serializeDependencies` and `serializeAllTransitiveDependencies`.
fn dependencies(
    provider: &Provider,
    options: &Options,
    version: Version,
    is_transitive: bool,
) -> String {
    let Some(dependencies) = &provider.dependencies else {
        return "null".to_owned();
    };
    let names = dependencies.iter().map(|d| {
        // Before 2.4.4, the name of a family is that of another provider.
        let is_family = d.is_family && version >= Version::V2_4_4;
        let name = options.provider_name(&d.name, is_family);
        if is_transitive {
            format!("{name}, ...?{name}.allTransitiveDependencies")
        } else {
            name
        }
    });
    let names = names.collect::<Vec<_>>().join(",");
    let start = if dependencies.is_empty() {
        "const "
    } else {
        ""
    };
    let (open, close) = if !is_transitive && dependencies.len() < 4 {
        ('[', ']')
    } else {
        ('{', '}')
    };
    format!("{start}<ProviderOrFamily>{open}{names}{close}")
}

/// `FunctionalProviderTemplate`.
fn function(
    out: &mut String,
    provider: &Provider,
    options: &Options,
    version: Version,
    hash: &str,
) {
    let name = &provider.name;
    let kind = match provider.created.kind {
        Async::No => "Provider",
        Async::Future => "FutureProvider",
        Async::Stream => "StreamProvider",
    };
    let provider_type = format!("{}{kind}", leading(provider));
    let provider_name = options.provider_name(name, false);
    let create = if provider.is_external {
        format!(
            "(_) => throw UnsupportedError(
  'The provider \"{provider_name}\" is expected to get overridden/scoped, '
  'but was accessed without an override.',
)
"
        )
    } else {
        name.clone()
    };
    let _ = write!(
        out,
        "{docs}
@ProviderFor({name})
final {provider_name} = {provider_type}<{value}>.internal(
  {create},
  name: r'{provider_name}',
  debugGetCreateSourceHash: {hash},
  dependencies: {dependencies},
  allTransitiveDependencies: {transitive},
);


{deprecation}typedef {title}Ref = {provider_type}Ref<{value}>;
",
        docs = provider.docs,
        value = provider.created.value,
        dependencies = dependencies(provider, options, version, false),
        transitive = dependencies(provider, options, version, true),
        deprecation = deprecation(version),
        title = titled(name),
    );
}

/// `ClassBasedProviderTemplate`.
fn class(
    out: &mut String,
    provider: &Provider,
    options: &Options,
    version: Version,
    hash: &str,
    notifier: &str,
) {
    let name = &provider.name;
    let kind = match provider.created.kind {
        Async::No => "Notifier",
        Async::Future => "AsyncNotifier",
        Async::Stream => "StreamNotifier",
    };
    let base = format!("{}{kind}", leading(provider));
    let provider_name = options.provider_name(name, false);
    let _ = write!(
        out,
        "{docs}
@ProviderFor({name})
final {provider_name} = {base}Provider<{name}, {value}>.internal(
  {name}.new,
  name: r'{provider_name}',
  debugGetCreateSourceHash: {hash},
  dependencies: {dependencies},
  allTransitiveDependencies: {transitive},
);

typedef {notifier} = {base}<{value}>;
",
        docs = provider.docs,
        value = provider.created.value,
        dependencies = dependencies(provider, options, version, false),
        transitive = dependencies(provider, options, version, true),
    );
}

/// [f] for each parameter, one after the other.
fn each(parameters: &[Parameter], f: impl Fn(&Parameter) -> String) -> String {
    parameters.iter().map(f).collect()
}

fn is_named(parameter: &Parameter) -> bool {
    matches!(
        parameter.kind,
        ParameterKind::Named | ParameterKind::NamedRequired
    )
}

/// `buildParamDefinitionQuery`.
fn definition(parameters: &[Parameter]) -> String {
    let of = |kinds: &[ParameterKind]| {
        let parameters = parameters.iter().filter(|p| kinds.contains(&p.kind));
        let encoded = parameters.map(|p| {
            let leading = if p.kind == ParameterKind::NamedRequired {
                "required "
            } else {
                ""
            };
            let default = p.default.as_ref().map(|d| format!("= {d}"));
            format!(
                "{leading}{} {}{},",
                p.ty,
                p.name,
                default.unwrap_or_default()
            )
        });
        encoded.collect::<String>()
    };
    let mut out = of(&[ParameterKind::Required]);
    let optional = of(&[ParameterKind::Positional]);
    if !optional.is_empty() {
        let _ = write!(out, "[{optional}]");
    }
    let named = of(&[ParameterKind::Named, ParameterKind::NamedRequired]);
    if !named.is_empty() {
        let _ = write!(out, "{{{named}}}");
    }
    out
}

/// `buildParamInvocationQuery`, with [prefix] before each value.
fn invocation(parameters: &[Parameter], prefix: &str) -> String {
    each(parameters, |p| {
        if is_named(p) {
            format!("{0}: {prefix}{0},", p.name)
        } else {
            format!("{prefix}{},", p.name)
        }
    })
}

/// `FamilyTemplate`.
fn family(
    out: &mut String,
    provider: &Provider,
    options: &Options,
    version: Version,
    hash: &str,
    notifier: &str,
) {
    let name = &provider.name;
    let title = titled(name);
    let created = &provider.created;
    let value = &created.value;
    let leading = leading(provider);
    let parameters = &provider.parameters;
    let kind = match created.kind {
        Async::No => "",
        Async::Future if provider.is_class => "Async",
        Async::Future => "Future",
        Async::Stream => "Stream",
    };
    let provider_impl = format!("{title}Provider");
    let ref_impl = format!("{title}Ref");
    let element_impl = format!("_{}Element", public(&provider_impl));
    let family_name = format!("{title}Family");
    let provider_name = options.provider_name(name, true);
    let docs = &provider.docs;
    let definition = definition(parameters);
    let pass = invocation(parameters, "");
    let pass_of_provider = invocation(parameters, "provider.");
    let copies = parameters
        .iter()
        .map(|p| format!("        {0}: {0},\n", p.name))
        .collect::<String>();

    let (provider_type, base, generics, create, other, provider_other);
    if provider.is_class {
        provider_type = format!("{leading}{kind}NotifierProviderImpl");
        base = format!("{leading}{kind}NotifierProvider");
        generics = format!("<{name}, {value}>");
        let cascade = parameters.iter().map(|p| format!("..{0} = {0}", p.name));
        let cascade = cascade.collect::<Vec<_>>().join("\n");
        create = format!("() => {name}(){cascade}");
        let fields = parameters
            .iter()
            .map(|p| format!("late final {} {};", p.ty, p.name));
        other = format!(
            "abstract class {notifier} extends Buildless{leading}{kind}Notifier<{value}> {{
  {fields}

  {created} build({definition});
}}
",
            fields = fields.collect::<Vec<_>>().join("\n"),
            created = created.created,
        );
        provider_other = format!(
            "  @override
  {created} runNotifierBuild(
    covariant {name} notifier,
  ) {{
    return notifier.build({pass});
  }}

  @override
  Override overrideWith({name} Function() create) {{
    return ProviderOverride(
      origin: this,
      override: {provider_impl}._internal(
        () => create(){cascade},
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
{copies}
      ),
    );
  }}
",
            created = created.created,
        );
    } else {
        base = format!("{leading}{kind}Provider");
        provider_type = base.clone();
        generics = format!("<{value}>");
        create = format!("(ref) => {name}(ref as {ref_impl}, {pass})");
        other = String::new();
        provider_other = format!(
            "
  @override
  Override overrideWith(
    {created} Function({ref_impl} provider) create,
  ) {{
    return ProviderOverride(
      origin: this,
      override: {provider_impl}._internal(
        (ref) => create(ref as {ref_impl}),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
{copies}
      ),
    );
  }}
",
            created = created.created,
        );
    }
    let keyword = if provider.dependencies.is_none() {
        "const Iterable<ProviderOrFamily>?"
    } else {
        "final Iterable<ProviderOrFamily>"
    };
    let element_type = format!("{base}Element{generics}");
    let ref_type = format!("{base}Ref");
    let equals: Vec<String> = std::iter::once(format!("other is {provider_impl}"))
        .chain((parameters.iter()).map(|p| format!("other.{0} == {0}", p.name)))
        .collect();
    let _ = write!(
        out,
        "{other}

{docs}
@ProviderFor({name})
const {provider_name} = {family_name}();

{docs}
class {family_name} extends Family<{exposed}> {{
  {docs}
  const {family_name}();

  {docs}
  {provider_impl} call({definition}) {{
    return {provider_impl}({pass});
  }}

  @override
  {provider_impl} getProviderOverride(
    covariant {provider_impl} provider,
  ) {{
    return call({pass_of_provider});
  }}

  static {keyword} _dependencies = {dependencies};

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static {keyword} _allTransitiveDependencies = {transitive};

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies => _allTransitiveDependencies;

  @override
  String? get name => r'{provider_name}';
}}

{docs}
class {provider_impl} extends {provider_type}{generics} {{
  {docs}
  {provider_impl}({definition}) : this._internal(
          {create},
          from: {provider_name},
          name: r'{provider_name}',
          debugGetCreateSourceHash: {hash},
          dependencies: {family_name}._dependencies,
          allTransitiveDependencies: {family_name}._allTransitiveDependencies,
          {arguments}
        );

  {provider_impl}._internal(
    super._createNotifier, {{
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    {fields}
  }}) : super.internal();

{finals}

{provider_other}

  @override
  {element_type} createElement() {{
    return {element_impl}(this);
  }}

  @override
  bool operator ==(Object other) {{
    return {equals};
  }}

  @override
  int get hashCode {{
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
{combines}

    return _SystemHash.finish(hash);
  }}
}}

{deprecation}mixin {ref_impl} on {ref_type}<{value}> {{
  {getters}
}}

class {element_impl} extends {element_type} with {ref_impl} {{
  {element_impl}(super.provider);

{overrides}
}}
",
        exposed = created.exposed,
        deprecation = deprecation(version),
        dependencies = dependencies(provider, options, version, false),
        transitive = dependencies(provider, options, version, true),
        arguments = each(parameters, |p| format!("{0}: {0},\n", p.name)),
        fields = each(parameters, |p| format!("required this.{},", p.name)),
        finals = each(parameters, |p| format!("final {} {};", p.ty, p.name)),
        equals = equals.join(" && "),
        combines = each(parameters, |p| format!(
            "hash = _SystemHash.combine(hash, {}.hashCode);",
            p.name
        )),
        getters = each(parameters, |p| format!(
            "/// The parameter `{0}` of this provider.\n{1} get {0};",
            p.name, p.ty
        )),
        overrides = each(parameters, |p| format!(
            "@override {1} get {0} => (origin as {provider_impl}).{0};",
            p.name, p.ty
        )),
    );
}
