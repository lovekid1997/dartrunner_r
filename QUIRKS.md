# Behavior that is kept on purpose

The original generator is the specification. These look odd, but the output
must stay the same.

## freezed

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
  every `int` of the library for `dynamic`. `drr` does not copy this.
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

## json_serializable

- **It runs after freezed**: the classes in a `.freezed.dart` part also get
  their functions in the `.g.dart` file.
- **6.6.0 reads `includeFromJson` for `toJson`** instead of `includeToJson`.

## source_gen 1.5.0

- A cascade with one section is written as a method call
  (`StyleFix.singleCascadeStatements`).

# Known differences

`drr` reports an error in these cases, where freezed may continue:

- `build.yaml` with several targets or `auto_apply_builders: false`.
- A library that imports a file that is not in the `sources` of `build.yaml`.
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

`drr` skips the folders `.symlinks` and `.plugin_symlinks`, where the Flutter
tool links the plugins of an app. `build_runner` follows the links of
`example/`, and so writes into the cache of pub.

And the other way around: `@freezed` or `@RestApi` on something other than
a class is ignored, the original reports it.
