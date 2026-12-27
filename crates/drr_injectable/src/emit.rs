//! `lib/code_builder/library_builder.dart`.

use std::cell::RefCell;
use std::collections::HashSet;

use anyhow::{Result, ensure};
use drr_core::emit::{CodeBuilder, call, link, parameters, reference, sequence, string};

use crate::Version;
use crate::config::{Dep, Dependencies};
use crate::hash;
use crate::model::*;
use crate::types::Type;

const INJECTABLE: &str = "package:injectable/injectable.dart";
const GET_IT: &str = "package:get_it/get_it.dart";

/// `capitalize`.
pub fn capitalize(text: &str) -> String {
    with_first(text, |c| c.to_uppercase().collect())
}

fn to_camel_case(text: &str) -> String {
    with_first(text, |c| c.to_lowercase().collect())
}

fn with_first(text: &str, change: impl Fn(char) -> String) -> String {
    let mut chars = text.chars();
    let first = chars.next().map(change).unwrap_or_default();
    format!("{first}{}", chars.as_str())
}

/// `posix.relative`, for two relative paths.
fn relative(path: &str, from: &str) -> String {
    let path: Vec<&str> = path.split('/').collect();
    let from: Vec<&str> = from.split('/').collect();
    let common = path.iter().zip(&from).take_while(|(a, b)| a == b).count();
    let up = from[common..].iter().map(|_| "..");
    let parts: Vec<&str> = up.chain(path[common..].iter().copied()).collect();
    parts.join("/")
}

/// `ImportableTypeResolver.relative`.
pub fn relative_import(import: &str, to: &str) -> String {
    let split = |uri: &str| {
        let (scheme, path) = uri.split_once(':').unwrap_or(("", uri));
        (scheme.to_owned(), path.to_owned())
    };
    let ((scheme, path), (to_scheme, to_path)) = (split(import), split(to));
    let first = |path: &str| path.split('/').next().unwrap_or_default().to_owned();
    let is_same = to_scheme == "package" && scheme == "package" && first(&path) == first(&to_path)
        || to_scheme == "asset" && scheme != "package";
    if !is_same {
        return import.to_owned();
    }
    if path == to_path {
        return path.rsplit('/').next().unwrap_or_default().to_owned();
    }
    relative(&path, &to_path).replacen("../", "", 1)
}

/// `LibraryGenerator`.
pub struct Emitter<'e> {
    pub version: Version,
    pub init: &'e Init,
    /// The URI of the file with the annotation.
    pub target: String,
    /// For a micro package, its name.
    pub package: Option<String>,
    pub before: Vec<External<Type>>,
    pub after: Vec<External<Type>>,
    /// The present file, to put environments and modules in the same order. Or
    /// nothing.
    pub existing: &'e str,
    pub style: CodeBuilder,
}

impl Emitter<'_> {
    /// `typeRefer`. [is_relative]: whether the target file counts.
    fn type_reference(&self, ty: &Type, is_relative: bool, with_question: bool) -> String {
        // The question mark of a record always stays, as in the original.
        let with_question = with_question || ty.is_record;
        let question = if with_question && ty.is_nullable && self.init.uses_null_safety {
            "?"
        } else {
            ""
        };
        if ty.is_record {
            // Without the target file, as in the original.
            let field = |t: &Type| self.type_reference(t, false, true);
            let (named, positional): (Vec<&Type>, Vec<&Type>) = ty
                .arguments
                .iter()
                .partition(|t| t.name_in_record.is_some());
            let mut fields: Vec<String> = positional.iter().map(|t| field(t)).collect();
            if !named.is_empty() {
                let named = named.iter().map(|t| {
                    let name = t.name_in_record.as_deref().unwrap_or_default();
                    format!("{} {name}", field(t))
                });
                fields.push(format!("{{{}}}", named.collect::<Vec<_>>().join(", ")));
            }
            let is_single = positional.len() == 1 && fields.len() == 1;
            let comma = if is_single { "," } else { "" };
            return format!("({}{comma}){question}", fields.join(", "));
        }
        let import = ty.import.as_deref().map(|import| {
            if is_relative && self.init.prefers_relative_imports {
                relative_import(import, &self.target)
            } else if let Some(path) = import.strip_prefix("asset:") {
                format!("/{path}")
            } else {
                import.to_owned()
            }
        });
        let mut out = match import {
            Some(import) => reference(&ty.name, &import),
            None => ty.name.clone(),
        };
        if !ty.arguments.is_empty() {
            let arguments = ty.arguments.iter();
            let arguments: Vec<String> = arguments
                .map(|t| self.type_reference(t, is_relative, true))
                .collect();
            out.push_str(&format!("<{}>", arguments.join(", ")));
        }
        out + question
    }

    fn ty(&self, ty: &Type) -> String {
        self.type_reference(ty, true, true)
    }

    fn nullable(&self, name: String) -> String {
        let question = if self.init.uses_null_safety { "?" } else { "" };
        name + question
    }

    /// The file before formatting, without header.
    pub fn library(&self, all: &[Dep]) -> Result<String> {
        let all = Dependencies::new(all, self.version)?;
        let mut environments: Vec<&str> = Vec::new();
        let mut modules: Vec<&Module<Type>> = Vec::new();
        for dep in &all.all {
            for environment in &dep.environments {
                if !environments.contains(&environment.as_str()) {
                    environments.push(environment);
                }
            }
            modules.extend(new_module(&modules, dep));
        }
        if !self.existing.is_empty() {
            let place = |code: String| self.existing.find(&code).unwrap_or(usize::MAX);
            environments.sort_by_cached_key(|e| place(format!("const String _{e} =")));
            modules.sort_by_cached_key(|m| place(format!("class _${} ", m.ty.name)));
        }
        let scopes: Vec<Option<&str>> = {
            let own = all.all.iter().map(|d| d.scope.as_deref());
            let own: Vec<Option<&str>> = own.collect();
            let is_known = own.contains(&None) || own.is_empty();
            let root_first = !is_known && self.version >= Version::V2_3_0 || own.is_empty();
            let mut out: Vec<Option<&str>> = Vec::new();
            let external = self.before.iter().chain(&self.after);
            let external = external.map(|e| e.scope.as_deref());
            for scope in ({ root_first }.then_some(None).into_iter())
                .chain(own)
                .chain(external)
            {
                if !out.contains(&scope) {
                    out.push(scope);
                }
            }
            out
        };
        let is_micro = self.package.is_some();
        let has_other = all.all.iter().any(|d| d.scope != all.all[0].scope);
        ensure!(
            !is_micro || !has_other,
            "scopes are not supported in micro package modules!"
        );
        let mut methods = Vec::new();
        for scope in &scopes {
            methods.push(self.init_method(*scope, &all)?);
        }
        if self.init.has_accessors {
            self.add_accessors(&all, &mut methods);
        }
        let mut body = String::new();
        for environment in environments {
            let value = string(environment);
            body.push_str(&format!("const String _{environment} = {value};\n"));
        }
        if let Some(package) = &self.package {
            body.push_str(&format!(
                "class {}PackageModule extends {} {{{}\n }}\n",
                capitalize(package),
                reference("MicroPackageModule", INJECTABLE),
                methods[0]
            ));
        } else if self.init.is_extension {
            body.push_str(&format!(
                "extension GetItInjectableX on {} {{{}\n }}\n",
                reference("GetIt", GET_IT),
                methods.join("\n")
            ));
        } else {
            methods.iter().for_each(|m| body.push_str(m));
        }
        for module in modules {
            body.push_str(&self.module_class(module, &all));
        }
        // Since 3.1.0, a number that another import has is counted up.
        let used = RefCell::new(HashSet::new());
        let prefix = |url: &str, index: usize| {
            if self.version >= Version::V2_6_2 {
                let mut alias = hash::string(url) / 1_000_000;
                while self.version >= Version::V3_1_0 && !used.borrow_mut().insert(alias) {
                    alias += 1;
                }
                format!("_i{alias}")
            } else {
                format!("_i{}", index + 1)
            }
        };
        let (imports, body) = link(&body, &[], &prefix);
        let comments = if self.version >= Version::V2_4_1 {
            "// ignore_for_file: type=lint\n// coverage:ignore-file\n"
        } else {
            "// ignore_for_file: unnecessary_lambdas\n\
             // ignore_for_file: lines_longer_than_80_chars\n// coverage:ignore-file\n"
        };
        let ignore = if imports.is_empty() {
            String::new()
        } else {
            format!(
                "// ignore_for_file: no_leading_underscores_for_library_prefixes{}",
                self.style.end_of_ignores()
            )
        };
        Ok(format!("{comments}\n{ignore}{imports}{body}"))
    }

    /// `generateAccessorMethods`.
    fn add_accessors(&self, all: &Dependencies, methods: &mut Vec<String>) {
        let mut known: Vec<&Type> = Vec::new();
        for dep in &all.all {
            let ty = &dep.implementation;
            let is_known = |k: &&Type| k.is_same(ty) && k.hash() == ty.hash();
            if dep.module.is_some() || known.iter().any(is_known) {
                continue;
            }
            known.push(ty);
            let is_async = dep.is_async || dep.dependencies.iter().any(|d| all.gives_async(d));
            let returns = if is_async {
                format!("Future<{}>", self.ty(ty))
            } else {
                self.ty(ty)
            };
            let mut signature = to_camel_case(&ty.name);
            let mut parameters_ = Vec::new();
            let mut arguments = Vec::new();
            if dep.instance_name.is_some() {
                parameters_.push(self.nullable("String".to_owned()) + " instanceName");
                arguments.push(("instanceName", "instanceName".to_owned()));
            }
            let own = dep.dependencies.iter().filter(|d| d.is_factory_param);
            for (param, key) in own.zip(["param1", "param2"]) {
                let required = if param.is_required && !param.ty.is_nullable {
                    "required "
                } else {
                    ""
                };
                let name = &param.param_name;
                parameters_.push(format!("{required}{} {name}", self.ty(&param.ty)));
                arguments.push((key, name.clone()));
            }
            if parameters_.is_empty() {
                signature.insert_str(0, "get ");
            } else {
                signature.push_str(&format!("({})", parameters(&[], &parameters_, true)));
            }
            let get = if is_async { "getAsync" } else { "get" };
            let value = invoke(get, &[self.ty(ty)], &[], &arguments);
            // In a library, code_builder writes no line break.
            let end = if self.init.is_extension {
                self.style.end_of_lambda()
            } else {
                ";"
            };
            methods.push(format!("{returns} {signature} => {value}{end}"));
        }
    }

    /// `_buildInstance`.
    fn instance(
        &self,
        dep: &Dependency<Type>,
        scope: &Dependencies,
        get_async: &str,
        get: &str,
    ) -> String {
        let mut target = self.ty(&dep.implementation);
        if !dep.constructor.is_empty() {
            target.push_str(&format!(".{}", dep.constructor));
        }
        let (positional, named) = self.arguments(dep, scope, get_async, get);
        let prefix = if dep.can_be_const { "const " } else { "" };
        format!("{prefix}{}", invoke(&target, &[], &positional, &named))
    }

    fn arguments<'d>(
        &self,
        dep: &'d Dependency<Type>,
        scope: &Dependencies,
        get_async: &str,
        get: &str,
    ) -> (Vec<String>, Vec<(&'d str, String)>) {
        let value = |i: &Injected<Type>| {
            if i.is_factory_param {
                return i.param_name.clone();
            }
            let is_async = scope.gives_async(i);
            let named: Vec<(&str, String)> = (i.instance_name.iter())
                .map(|n| ("instanceName", string(n)))
                .collect();
            let ty = self.type_reference(&i.ty, true, false);
            let target = if is_async { get_async } else { get };
            let code = invoke(target, &[ty], &[], &named);
            if is_async {
                format!(" await {code}")
            } else {
                code
            }
        };
        let positional = dep.dependencies.iter().filter(|i| i.is_positional);
        let positional = positional.map(value).collect();
        let named = dep.dependencies.iter().filter(|i| !i.is_positional);
        let named = named.map(|i| (i.param_name.as_str(), value(i)));
        (positional, named.collect())
    }

    /// `_buildModule`.
    fn module_class(&self, module: &Module<Type>, all: &Dependencies) -> String {
        let name = format!("_${}", module.ty.name);
        let mut out = format!("class {name} extends {} {{", self.ty(&module.ty));
        if has_overrides(module, &all.all) {
            out.push_str(&format!("{name}(this._getIt);\n\n"));
            out.push_str(&format!("final {} _getIt;\n\n", reference("GetIt", GET_IT)));
        }
        for dep in &all.all {
            let Some(own) = of_module(dep, module).filter(|m| m.is_abstract) else {
                continue;
            };
            let returns = self.ty(&dep.implementation);
            let signature = if own.is_method {
                format!("{}()", own.initializer)
            } else {
                format!("get {}", own.initializer)
            };
            let value = self.instance(dep, all, "_getIt.getAsync", "_getIt");
            out.push_str(&format!(
                "@override {returns} {signature} => {value}{}",
                self.style.end_of_lambda()
            ));
        }
        out + " }\n"
    }

    /// `InitMethodGenerator.generate`.
    fn init_method(&self, scope: Option<&str>, all: &Dependencies) -> Result<String> {
        let own = all.all.iter().filter(|d| d.scope.as_deref() == scope);
        let own: Vec<Dep> = own.cloned().collect();
        let own = Dependencies::new(&own, self.version)?;
        let of_scope = |list: &[External<Type>]| -> Vec<String> {
            let list = list.iter().filter(|e| e.scope.as_deref() == scope);
            list.map(|e| {
                let import = e.module.import.as_deref();
                let module = match import {
                    Some(import) => reference(&e.module.name, import),
                    None => e.module.name.clone(),
                };
                format!(" await {module}().init(gh);\n")
            })
            .collect()
        };
        let (before, after) = (of_scope(&self.before), of_scope(&self.after));
        let has_external = !before.is_empty() || !after.is_empty();
        let is_async = has_external || own.all.iter().any(|d| d.is_async && d.pre_resolve);
        let is_micro = self.package.is_some();
        let is_extension = self.init.is_extension;
        let instance = if is_extension { "this" } else { "getIt" };

        let mut statements = before.concat();
        let mut modules: Vec<&Module<Type>> = Vec::new();
        for dep in &own.all {
            modules.extend(new_module(&modules, dep));
        }
        for module in modules {
            let name = &module.ty.name;
            let argument = if has_overrides(module, &all.all) {
                instance
            } else {
                ""
            };
            statements.push_str(&format!(
                "final {} = _${name}({argument});\n",
                to_camel_case(name)
            ));
        }
        for dep in &own.all {
            statements.push_str(&self.registration(dep, &own));
        }
        statements.push_str(&after.concat());

        // The parts are in the order of the code: the prefixes depend on it.
        let line = if self.version >= Version::V2_3_0 {
            "\n"
        } else {
            ""
        };
        let mut out = format!(
            "{line}// initializes the registration of {}-scope dependencies inside of GetIt\n",
            scope.unwrap_or("main")
        );
        let get_it = reference("GetIt", GET_IT);
        let helper = reference("GetItHelper", INJECTABLE);
        let returns = if is_micro {
            out.push_str("@override ");
            format!("{}<void>", reference("FutureOr", "dart:async"))
        } else if is_async {
            format!("Future<{get_it}>")
        } else {
            get_it.clone()
        };
        let name = match scope {
            None => self.init.name.clone(),
            Some(scope) => format!("init{}Scope", capitalize(scope)),
        };
        let mut required = Vec::new();
        let mut optional = Vec::new();
        if is_micro {
            required.push(format!("{helper} gh"));
        } else if !is_extension {
            required.push(format!("{get_it} getIt"));
        }
        if scope.is_none() && !is_micro {
            optional.push(self.nullable("String".to_owned()) + " environment");
            let filter = reference("EnvironmentFilter", INJECTABLE);
            optional.push(self.nullable(filter) + " environmentFilter");
            if self.init.uses_constructor_callback {
                let ty = self.nullable("T Function<T>(T)".to_owned());
                optional.push(ty + " constructorCallback");
            }
        } else if !is_micro {
            let ty = reference("ScopeDisposeFunc", GET_IT);
            optional.push(self.nullable(ty) + " dispose");
        }
        // Since 3.1.4: without it, the micro package uses an unknown name.
        if is_micro && self.init.uses_constructor_callback && self.version >= Version::V3_1_4 {
            let ty = self.nullable("T Function<T>(T)".to_owned());
            optional.push(ty + " constructorCallback");
        }
        let modifier = if is_async { " async " } else { "" };
        out.push_str(&format!(
            "{returns} {name}({}){modifier} {{ ",
            parameters(&required, &optional, true)
        ));
        if let Some(scope) = scope {
            let asynchronous = if is_async { "Async" } else { "" };
            let target = format!("{helper}({instance}).initScope{asynchronous}");
            let init = format!("({helper} gh){modifier} {{ {statements} }} ");
            let named = [("dispose", "dispose".to_owned()), ("init", init)];
            let code = invoke(&target, &[], &[string(scope)], &named);
            out.push_str(&format!("return  {code};\n"));
        } else {
            if self.init.allows_multiple && !is_micro {
                out.push_str(&format!(
                    "{instance}.enableRegisteringMultipleInstancesOfOneType();\n"
                ));
            }
            if !is_micro {
                let arguments = [instance, "environment", "environmentFilter"];
                let helper = call(&helper, &[], &arguments, &[]);
                let is_used = match self.version {
                    Version::V2_2_0 => true,
                    Version::V2_3_0 => !own.all.is_empty(),
                    _ => !own.all.is_empty() || has_external,
                };
                if is_used {
                    out.push_str("final gh = ");
                }
                out.push_str(&format!("{helper};\n"));
            }
            if self.init.uses_constructor_callback {
                out.push_str("final ccb = constructorCallback ?? <T>(_) => _;\n");
            }
            out.push_str(&statements);
            if !is_micro {
                out.push_str(&format!("return  {instance};\n"));
            }
        }
        Ok(out + " } ")
    }

    /// `buildLazyRegisterFun` and `buildSingletonRegisterFun`.
    fn registration(&self, dep: &Dependency<Type>, scope: &Dependencies) -> String {
        let needs_async = scope.has_async_dependency(dep);
        let is_async = dep.is_async || needs_async;
        let mut params: Vec<(&str, String)> = Vec::new();
        let function = match dep.kind {
            Kind::Factory => {
                let factory_params = dep.dependencies.iter().filter(|d| d.is_factory_param);
                // A map: a name has one type, the last.
                fn add<'n>(params: &mut Vec<(&'n str, String)>, name: &'n str, ty: String) {
                    match params.iter_mut().find(|p| p.0 == name) {
                        Some(param) => param.1 = ty,
                        None => params.push((name, ty)),
                    }
                }
                factory_params.for_each(|d| add(&mut params, &d.param_name, self.ty(&d.ty)));
                if params.len() == 1 {
                    add(&mut params, "_", "dynamic".to_owned());
                }
                match (params.is_empty(), is_async) {
                    (false, true) if dep.is_cached => "factoryCachedParamAsync",
                    (false, false) if dep.is_cached => "factoryCachedParam",
                    (true, true) if dep.is_cached => "factoryCachedAsync",
                    (true, false) if dep.is_cached => "factoryCached",
                    (false, true) => "factoryParamAsync",
                    (false, false) => "factoryParam",
                    (true, true) => "factoryAsync",
                    (true, false) => "factory",
                }
            }
            Kind::LazySingleton if is_async => "lazySingletonAsync",
            Kind::LazySingleton => "lazySingleton",
            Kind::Singleton if is_async => "singletonAsync",
            Kind::Singleton if !dep.depends_on.is_empty() => "singletonWithDependencies",
            Kind::Singleton => "singleton",
        };
        let get_async = if self.init.is_extension {
            "getAsync"
        } else {
            "gh.getAsync"
        };
        let instance = match &dep.module {
            None => self.instance(dep, scope, get_async, "gh"),
            Some(module) => {
                let target = format!("{}.{}", to_camel_case(&module.ty.name), module.initializer);
                if module.is_method {
                    let (positional, named) = self.arguments(dep, scope, get_async, "gh");
                    invoke(&target, &[], &positional, &named)
                } else {
                    target
                }
            }
        };
        let (code, is_block) = self.instance_code(instance, dep);
        // Before 2.4.2, a plain singleton is created at once.
        let value = if function == "singleton" && self.version < Version::V2_4_2 {
            code
        } else {
            let names: Vec<String> = params.iter().map(|p| p.0.to_owned()).collect();
            let names = parameters(&names, &[], false);
            let modifier = if needs_async { " async " } else { "" };
            if is_block {
                format!("({names}){modifier} {{ {code} }} ")
            } else {
                format!("({names}){modifier} => {code}")
            }
        };
        let mut types = vec![self.ty(&dep.ty)];
        types.extend(params.into_iter().map(|p| p.1));

        let mut named: Vec<(&str, String)> = Vec::new();
        if let Some(name) = &dep.instance_name {
            named.push(("instanceName", string(name)));
        }
        if dep.kind == Kind::Singleton && !dep.depends_on.is_empty() {
            let types: Vec<String> = dep.depends_on.iter().map(|t| self.ty(t)).collect();
            named.push(("dependsOn", sequence('[', &types, ']')));
        }
        if !dep.environments.is_empty() {
            let mut names: Vec<String> = Vec::new();
            for environment in &dep.environments {
                let name = format!("_{environment}");
                if !names.contains(&name) {
                    names.push(name);
                }
            }
            named.push(("registerFor", sequence('{', &names, '}')));
        }
        if let (Kind::Singleton, Some(ready)) = (dep.kind, dep.signals_ready) {
            named.push(("signalsReady", ready.to_string()));
        }
        if dep.pre_resolve {
            named.push(("preResolve", "true".to_owned()));
        }
        match &dep.dispose {
            None => {}
            Some(Dispose::Method(name)) => named.push(("dispose", format!("(i) => i.{name}()"))),
            Some(Dispose::Function { function, .. }) => {
                named.push(("dispose", self.ty(function)));
            }
        }
        let code = invoke(&format!("gh.{function}"), &types, &[value], &named);
        let wait = if dep.pre_resolve { " await " } else { "" };
        format!("{wait}{code};\n")
    }

    /// `_buildInstanceBuilderCode`. Also whether it is a block.
    fn instance_code(&self, instance: String, dep: &Dependency<Type>) -> (String, bool) {
        let instance = if self.init.uses_constructor_callback {
            format!("ccb({instance})")
        } else {
            instance
        };
        let Some(PostConstruct { method, returns }) = &dep.post_construct else {
            return (instance, false);
        };
        if returns.is_same(&dep.ty) || returns.is_same(&dep.implementation) {
            (format!("{instance}.{method}()"), false)
        } else if dep.is_async {
            let code = format!("final i = {instance};\nreturn  i.{method}().then((_) => i);\n");
            (code, true)
        } else {
            (format!("{instance}..{method}()"), false)
        }
    }
}

fn invoke(
    target: &str,
    types: &[String],
    positional: &[String],
    named: &[(&str, String)],
) -> String {
    let types: Vec<&str> = types.iter().map(String::as_str).collect();
    let positional: Vec<&str> = positional.iter().map(String::as_str).collect();
    call(target, &types, &positional, named)
}

/// The module of [dep] when it is [module].
fn of_module<'d>(dep: &'d Dep, module: &Module<Type>) -> Option<&'d Module<Type>> {
    let own = dep.module.as_ref();
    own.filter(|m| m.ty.is_same(&module.ty))
}

/// The module of [dep], unless a set has it already.
fn new_module<'d>(known: &[&Module<Type>], dep: &'d Dep) -> Option<&'d Module<Type>> {
    let own = dep.module.as_ref()?;
    let is_same = |m: &&Module<Type>| m.ty.is_same(&own.ty) && m.ty.hash() == own.ty.hash();
    (!known.iter().any(is_same)).then_some(own)
}

/// `moduleHasOverrides`.
fn has_overrides(module: &Module<Type>, all: &[Dep]) -> bool {
    all.iter()
        .any(|d| of_module(d, module).is_some_and(|m| m.is_abstract) && !d.dependencies.is_empty())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn relative_imports() {
        let to = "package:app/di/injection.dart";
        let of = |import| relative_import(import, to);
        assert_eq!(of("package:app/di/injection.dart"), "injection.dart");
        assert_eq!(of("package:app/di/a.dart"), "a.dart");
        assert_eq!(of("package:app/a/b.dart"), "../a/b.dart");
        assert_eq!(of("package:app/di/a/b.dart"), "a/b.dart");
        assert_eq!(of("package:other/a.dart"), "package:other/a.dart");
        assert_eq!(of("dart:async"), "dart:async");
        let test = "asset:app/test/x.dart";
        assert_eq!(relative_import("asset:app/test/a/b.dart", test), "a/b.dart");
    }
}
