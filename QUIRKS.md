# Behavior that is kept on purpose

The original generator is the specification. These look odd, but the output
must stay the same.

## hive_generator

- **Dart 3.0 to 3.11 count as versions without null safety**, because only the minor
  version is compared with 12. So `List<List<int>>?` gives `?.map(...)?.toList()`,
  where the second `?` has no effect.
- **Fields of interfaces are not saved**, only those of the class, its mixins and
  its super classes. An override without `@HiveField` is not saved either.
- **Only the outermost `?` of a type stays**: `List<int?>` gives `.cast<int>()` when
  it is in another collection.
- **Options in `build.yaml` have no effect.**

## hive_ce_generator

- **A final field without a constructor parameter is not saved**, also with
  `@HiveField`.
- **1.8.0 to 1.9.2 lose the type arguments of an imported class**: `Box<int>` gives
  `as Box`.
- **Before 1.12.0, a generic type moves behind the others** in the build after the
  one that added new types to the schema.
- **Files in `test/` are in the registrar too**, with an `asset:` URI.
- **Only `source_gen|combining_builder` counts** for `ignore_for_file` in the
  registrar, not the spelling with `:`.

## freezed

- **`@Default` as a constant** (`static const d = Default(1);` and `@d int a`) is an
  error: the original takes the code between `@Default(` and `)`, and fails.
- **Unknown types come from the source text.** A type that is not generated
  yet is unknown to the analyzer, so freezed takes the last word before the
  parameter name. For a parameter without a type, that word can be something
  else, for example `required`.
- **Import prefixes ignore `show` and `hide`.** A type gets the first prefix
  whose libraries export it, even if it is also imported without a prefix.
- **`toString` and `debugFillProperties` depend on imports.** They change when
  `DiagnosticableTreeMixin` of Flutter is visible in the library.
- **Comments before a parameter are copied**, also when they are not doc
  comments. A comment after a comma belongs to the next parameter.
- **`add_implicit_final` and `generic_argument_factories` in `build.yaml` have
  no effect.** freezed only reads them from the annotation.
- **Extension types with analyzer 5.** It does not know the syntax. When a
  library imports an extension type that `implements int`, the original can take
  every `int` of the library for `dynamic`. `drr` does not copy this. A
  property with an extension type as its type is the same in both.
- **A type with two import prefixes** gets a random one of them, different in
  each run. `drr` takes the first import.

Only in some versions:

- **Before 2.3.0**, a union shares a property only when the type has the same
  text in every constructor, and `copyWith: false` of another class is ignored
  for deep copies.
- **Before 2.3.3**, names with `$` are not escaped in `toString`, and a field
  that starts with `$` gives code that does not parse.
- **Before 2.3.5**, `InvalidType` can appear in the output, with analyzer 5.13
  or later.
- **2.3.0 to 2.5.1**: `T?` with `T extends Object` counts as not nullable.
- **2.4.8 skips classes in part files.** 2.5.0 reads only the file of the first
  class.
- **Before 2.5.0**, `format: false` in `build.yaml` has no effect.
- **Since 4.0.0, `//` and `/* */` comments** before a parameter are not copied, and
  a parameter with a default loses its doc comment.
- **Since 4.0.0, `copyWith` of a class with one named factory** and a constructor
  `MyClass._()` calls `MyClass._()` and drops the arguments.
- **4.0.0 checks that parameters can be copied** even with `copyWith: false`.
- **Since 4.0.0, types are written from the resolved type:** `List` becomes
  `List<dynamic>`, and a record gets a comma at the end, as in `(int, String,)`.
- **4.0.0 and 4.0.1 write a class `_User` for `class User(final int a);`**, which nothing
  uses. They refuse such a class with `extends`, and 4.0.0 writes all parameters as
  fields, also those without `final` or `var`. 4.0.2 is right.
- **4.0.0 writes the default value `1` of a `double` as `1.0`**, 4.0.1 as `1`.
- **A default value `(1,)` with analyzer 13** is written as `(1)`, which does not
  parse. `drr` refuses it, and the original fails.

## retrofit_generator

- **With `build_runner` 2.4.4 and later, retrofit runs before freezed**, so it
  does not see code that freezed generates. A `@Body()` of a freezed class has
  no `toJson()` for it: the generated method passes the object as it is.
- **`@Body() List<String>` is passed as it is**: `String` is a basic type, and
  `List` has no `toJson()`.
- **A nullable map as `@Body()`** gets no `?? {}`. The code does not compile.
- **`Map<String, dynamic>` as return type** calls `dynamic.fromJson`.
- **`toJson` of a class with several type arguments** gets one converter, the
  last one.
- **A `dynamic` named parameter** becomes `required`.
- **A `$` in a path or base URL is not escaped.**
- **`minFresh` of `@CacheControl`** is written as `max-fresh`.
- **A flag in `build.yaml`** also counts as the text `'true'`.
- **`auto_cast_response`** is read and not used.

Only in some versions:

- **Before 5.0.0**, a `Future<void>` method returns `null`.
- **Before 5.0.0+1**, `@Headers` only takes strings, and a request always has a
  body.
- **Before 6.0.0+3**, parameters have no types: Dart takes them from the
  overridden method.
- **Before analyzer 5.0.0**, enums and mixins count as classes, so an enum as
  `@Part()` needs `toJson()`.
- **Before 7.0.7**, enums as `@Query()` call `toJson()`. **Before 7.0.2**,
  `DateTime` does too, which it does not have.
- **7.0.2 and 7.0.3** write `toIso8601String` for a `DateTime` query without
  calling it.
- **Before 8.0.3**, a map that is the only or second parameter and has
  `@Part()` is the whole form.
- **From 8.1.1**, a `DateTime` as `@Part()` writes nothing.
- **Before 9.0.0**, every `?` of a type is dropped, so `@Part() List<int?>`
  counts as bytes.
- **Before 9.1.3**, only the first `@TypedExtras` counts.
- **10.2.11 writes `Page<Entry>Mapper`** for a generic return type of
  dart_mappable. That does not parse, so the build fails.

## envied_generator 1.1.1

- **An empty value in quotes keeps the quotes**: `a=""` gives `""`.
- **`#` starts a comment** also inside an unquoted value, unless a quote
  follows. The first of two equal keys counts.
- **A `$` in a value is not escaped** in plain fields, so the generated code
  can contain an interpolation. Use `rawString: true` or `obfuscate: true`.
- **A plain `int` field accepts `1.5`.** An obfuscated one does not.
- **Several `@Envied` on a class**: obfuscated `int` and `bool` fields stay
  `static` and get no `@override`.
- **The constant `@envied`** generates only comments, no class.
- **System variables fill the gaps** of the file, also by accident, such as a
  field with the name `HOME`.

## envied_generator before 1.0.1

- **Only the first `@Envied` of a class counts.**
- **0.5.4 fails on a value with `=`.** `drr` reports the same error.
- **0.3.0 writes text as it is** between single quotes, so a value with `'`
  gives code that does not parse.

## envied_generator from 1.3.5

- **A file that build_runner does not know is like a missing file**, from 1.3.6.
- **A file can use the values that it inherits before it replaces them.**
- **Before 1.3.9, `@Envied` must be a call.** Then constants and subclasses count.

## json_serializable

- **It runs after freezed**: the classes in a `.freezed.dart` part also get
  their functions in the `.g.dart` file.
- **6.6.0 reads `includeFromJson` for `toJson`** instead of `includeToJson`.
- **6.15.0 and 6.15.1 refuse two fields with one key,** also when one of them is
  not in `toJson`.

## source_gen 1.5.0

- A cascade with one section is written as a method call
  (`StyleFix.singleCascadeStatements`).

## riverpod_generator

- **A primary constructor is not checked.** `class Count(int start) extends _$Count` is
  accepted, although a provider cannot give `start`.
- **The hash is that of `toSource()`**, not of the text. The analyzer leaves out
  `covariant` for fields, writes other modifiers in a fixed order, and has no
  `?` after `this.f()`.
- **Before 2.4.4, `dependencies` ignores the name options of families**: with
  `provider_family_name_suffix`, it names a provider that does not exist.
- **2.3.0 to 2.3.3 write types, later versions write code**: an alias is only
  resolved in the old ones.
- **A default value such as `.5` can become `0.5`.** That depends on whether the
  analyzer reads the library from a summary, and so changes between builds.
  `drr` always writes the code.
- **A provider with itself in `dependencies`** is a stack overflow in the original
  in some builds and fine in others. `drr` writes the code. For a cycle of
  several providers, it reports an error.
- **A provider written by hand** as `prefix.Provider.autoDispose.family` makes the
  original fail for the whole library.
- **4.0.10 needs an import that shows each type that it writes.** After an import
  with `show`, it can fail for a type that the code does not name.
- **With analyzer 13, a parameter `int f()`** is written with the type `int`. `drr`
  refuses it.

## mockito

- **The order of the members** is that of the analyzer: methods first, then
  the accessors of fields, then other accessors, then those of supertypes.
- **The parameter of a setter that a field implies** is `_name`.
- **A default value is evaluated and written again**, so `const Duration()` can
  become `Duration.zero`, and a string with `'` is an error.
- **An import comes from the first library with the type** that a mocked class,
  its supertypes or its type arguments import, not from the test.
- **5.4.1 writes `// @dart=2.19`** in every file.
- **Before 5.4.1, a type that is unknown is written as `InvalidType`** from
  analyzer 5.13.

Differences: records need mockito 5.4.2 (older versions write them without
their imports), and `drr` accepts some classes that 5.3.2, 5.4.1 and 5.4.2 fail
for with an internal error.
- **Every version from 5.4.6 on writes `Mocks generated by Mockito 5.4.6`.**
- **From analyzer 8, a mock of a class with a unary minus does not parse**: the
  original writes `operatorunary-`. `drr` reports an error.
- **From analyzer 7.3 to 12.0, optional positional parameters can become
  required**: when a class gets a method from two supertypes with other types, such
  as `Future f([int? a])` and `Future<void> f([int? a])`.
- **5.9.0 fails with "Asset URI is missing"** for a sealed class that is only in a
  type argument of a supertype. 5.9.1 fixes this.

## flutter_gen_runner

- **An SVG file with an error**, such as a wrong path, gets no size with
  `parse_metadata`: the original compiles the whole file. `drr` only reads the
  first element, and writes the size.
- **`page_width` of `analysis_options.yaml`** has no effect from 5.14 on, unless
  `sources` in `build.yaml` has that file.
- **A name that is a keyword** only gets its extension when another asset has a
  name conflict. Otherwise the original fails, and so does `drr`.
- **On Windows, `\` is between folders when the original sorts the assets**, so the
  order can be another one than on other systems. `drr` does the same.

## injectable_generator

- **Spaces disappear from strings**: `@Named('my name')` is registered as
  `myname`, as the first builder removes all white space from its output. For the
  same reason, a string with `//` is an error.
- **A type is imported from the first library that exports it**, breadth-first
  from the library with the service: not always from where it is declared.
- **From 2.6.2, the prefix of an import is a hash of its URI**, with the hash of
  strings of the Dart VM. From 2.6.1, the order of services also comes from such
  hashes.
- **An argument of a record type stays an absolute import** with
  `preferRelativeImports`.
- **2.8.0 writes `A.A.named()`** for a constructor with a name and
  `@factoryMethod`, **2.8.1 writes `A()`** for it and `A.new()` for a factory
  without a name. 2.9.0 is right again.
- **2.11.1 to 2.12.1 stop with a stack overflow** for a service that has an
  environment and needs something that is not registered for it. `drr` reports an
  error.

## auto_route_generator

- **Only the name `RoutePage` counts**: a file whose pages all have `@routePage`, or the
  annotation with a prefix such as `@r.RoutePage()`, has no route.
- **The word `const` disappears inside a default value**, also from a text. Since 10.0.0, a value with `[]` or `{}` in
  it becomes `const []` or `const {}`, also `const User('a', [])`.
- **A default value gets the prefix of the type of its parameter**, so a constant of
  another class is written as if it were in the library of the type.
- **A function in a type argument is `void`**: `List<void Function()>`
  becomes `List<void>`.
- **Before 10.3.0, the first `_` of a parameter disappears wherever it is**: `snake_case`
  becomes `snakecase`.
- **Since 10.7.0, `package:flutter/material.dart` is the last choice** for an import, so
  a type can come from a library in `package:flutter/src`.
- **Two routes with one name are one route**, that of the last class. For two classes with
  one name, this is the order of the file system. `drr` keeps the choice of the present
  file.
- `generateForDir` is the start of a path: `lib/a` also has the files of `lib/ab`.

## go_router_builder

- **A decoder of a `Set<String>` or `List<String>` is not used**: `CustomParameterCodec`
  encodes each text, and the code that reads them does not decode them.
- **With a default value or `null`, a codec does not decode a number, `bool` or enum** in
  the query, but it does encode it.
- **A list in a list is read with the function that compares lists**, which is code that
  does not compile.
- **Before 4.5.5, a child path that starts with `/` or has a `:` in its first name**, such as
  `item:id`, replaces the path of its parents in `location`.
- **Before 4.5.4, a group inside of a constraint**, `:id((a|b)+)`, ends the parameter at its
  name, and `(?:abc)` in it is a parameter `abc`.

# Known differences

`drr` reports an error in these cases, where freezed may continue:

- `build.yaml` with several targets or `auto_apply_builders: false`.
- `build_extensions` of freezed in `build.yaml`.
- Generated code that does not parse. source_gen logs an error and writes the
  unformatted code, `drr` writes nothing. One cause is `required name` without
  a type.
- Annotation arguments that are not literals.

For retrofit_generator, `drr` also reports an error for a type that is not
resolved, where the original writes `InvalidType`. It does not print the
warnings about a missing `toJson()`. After the first `@DioOptions`, the
original adds `newRequestOptions` also to classes of later libraries, in an
order that changes between builds. `drr` only does so for later classes of the
same file. `drr` does not write the name of a public constant in `@Extra`: it
reports an error.

The type `Null?` is an error, except for freezed, and so is a typedef for
`Null`. A mocked class of another file that uses this type gets `Null`.

`drr` skips the folders `.symlinks` and `.plugin_symlinks`, where the Flutter
tool links the plugins of an app. `build_runner` follows the links of
`example/`, and so writes into the cache of pub.

A library without a `part 'x.g.dart'` is not read for json_serializable. The
original also reports errors for it.

Generated files of other builders are read as they are on the disk. The original
does not see the output of a builder that runs later: a json field with a type of
such a file is then an error, `drr` writes the code.

With build_resolvers 2.0 and a newer Dart SDK, the original does not know the
types of `dart:ui` and writes `dynamic`. `drr` writes the types.
- **Before 3.1.0, a private named `super._x`** can be written as
  `_x: gh<dynamic>()`, which does not compile.
- **Before 3.1.4, a micro package with `usesConstructorCallback`** uses
  `constructorCallback` and does not declare it.

