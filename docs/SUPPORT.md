# Supported versions

"Tested" means: the output for `fixtures/` is byte-identical to the original
generator, except where this page says that line breaks may differ. Anything
else is not supported, even if it seems to work.

## Generators

`drr` reads `pubspec.lock` and stops if a version is not in this table. For
`auto_route_generator` and `flutter_gen_runner`, it only prints a warning, and runs the
others. With another version of `go_router_builder`, it refuses only the files that have its
annotations.

| Package | Supported |
|---|---|
| `freezed` | 2.2.0, 2.2.1, 2.3.0, 2.3.1, 2.3.2, 2.3.3, 2.3.4, 2.3.5, 2.4.1, 2.4.2, 2.4.3, 2.4.4, 2.4.5, 2.4.6, 2.4.7, 2.4.8, 2.5.0, 2.5.1, 2.5.2, 2.5.3, 2.5.4, 2.5.5, 2.5.6, 2.5.7, 2.5.8, 3.0.0, 3.0.1, 3.0.2, 3.0.3, 3.0.4, 3.0.5, 3.0.6, 3.1.0, 3.2.0, 3.2.1, 3.2.2, 3.2.3, 3.2.4, 3.2.5, 4.0.0, 4.0.1, 4.0.2, 4.0.3 |
| `retrofit_generator` | 4.2.0, 5.0.0, 5.0.0+1, 6.0.0, 6.0.0+1, 6.0.0+2, 6.0.0+3, 7.0.0, 7.0.1, 7.0.1+1, 7.0.2, 7.0.3, 7.0.5, 7.0.6, 7.0.7, 7.0.8, 8.0.0, 8.0.1, 8.0.2, 8.0.3, 8.0.4, 8.0.5, 8.0.6, 8.1.0, 8.1.1, 8.1.2, 8.2.0, 8.2.1, 9.0.0, 9.1.0, 9.1.1, 9.1.2, 9.1.3, 9.1.4, 9.1.5, 9.1.7, 9.1.8, 9.1.9, 9.2.0, 9.3.0, 9.6.0, 9.7.0, 10.0.0, 10.0.1, 10.0.2, 10.0.4, 10.0.5, 10.0.6, 10.1.0, 10.1.1, 10.1.2, 10.1.3, 10.1.4, 10.2.0, 10.2.1, 10.2.3, 10.2.4, 10.2.5, 10.2.6, 10.2.7, 10.2.8, 10.2.9, 10.2.10, 10.2.11, 10.3.2, 10.3.3, 10.3.4 |
| `envied_generator` | 0.3.0+1, 0.3.0+2, 0.3.0+3, 0.5.0, 0.5.1, 0.5.2, 0.5.3, 0.5.4, 0.5.4+1, 1.0.0, 1.0.1, 1.1.0, 1.1.1, 1.2.0, 1.2.1, 1.3.0, 1.3.1, 1.3.2, 1.3.3, 1.3.4, 1.3.5, 1.3.6, 1.3.7, 1.3.8, 1.3.9, 1.3.10, 1.3.11 |
| `json_serializable` | 6.5.4, 6.6.0, 6.6.1, 6.6.2, 6.7.0, 6.7.1, 6.8.0, 6.9.0, 6.9.1, 6.9.2, 6.9.3, 6.9.4, 6.9.5, 6.10.0, 6.11.0, 6.11.1, 6.11.2, 6.11.3, 6.11.4, 6.12.0, 6.13.0, 6.13.1, 6.13.2, 6.14.0, 6.14.1, 6.15.0, 6.15.1, 6.15.2 |
| `riverpod_generator` | 2.3.0, 2.3.1, 2.3.2, 2.3.3, 2.3.5, 2.3.6, 2.3.7, 2.3.8, 2.3.9, 2.3.10, 2.3.11, 2.4.0, 2.4.2, 2.4.3, 2.4.4, 2.6.1, 2.6.2, 2.6.3, 2.6.4, 2.6.5, 3.0.0, 3.0.1, 3.0.2, 3.0.3, 4.0.0+1, 4.0.2, 4.0.3, 4.0.4, 4.0.7, 4.0.8, 4.0.9, 4.0.10 |
| `mockito` | 5.3.2, 5.4.0, 5.4.1, 5.4.2, 5.4.3, 5.4.4, 5.4.5, 5.4.6, 5.5.0, 5.5.1, 5.6.1, 5.6.3, 5.6.4, 5.6.5, 5.7.0, 5.8.0, 5.8.1, 5.9.0, 5.9.1 |
| `injectable_generator` | 2.2.0, 2.3.0, 2.4.0, 2.4.1, 2.4.2, 2.5.0, 2.5.1, 2.6.0, 2.6.1, 2.6.2, 2.7.0, 2.8.0, 2.8.1, 2.9.0, 2.9.1, 2.10.0, 2.11.0, 2.11.1, 2.12.0, 2.12.1, 3.0.0, 3.0.1, 3.0.2, 3.1.0, 3.1.1, 3.1.2, 3.1.3, 3.1.4 |
| `auto_route_generator` | 9.0.0, 9.3.0, 9.3.1, 10.0.0, 10.0.1, 10.1.0, 10.2.1, 10.2.2, 10.2.3, 10.2.4, 10.2.5, 10.2.6, 10.3.0, 10.3.1, 10.4.0, 10.5.0, 10.6.0, 10.7.0 |
| `go_router_builder` | 4.0.0, 4.0.1, 4.1.0, 4.1.1, 4.1.2, 4.1.3, 4.2.0, 4.2.1, 4.3.0, 4.3.1, 4.4.0, 4.4.1, 4.5.0, 4.5.2, 4.5.3, 4.5.4, 4.5.5 |
| `hive_generator` | 2.0.0, 2.0.1 |
| `hive_ce_generator` | 1.8.0, 1.8.1, 1.9.2, 1.9.3, 1.9.5, 1.10.0, 1.10.1, 1.11.0, 1.11.1, 1.11.2, 1.11.3, 1.12.0, 1.12.1, 1.12.2, 1.13.0, 1.13.1, 1.13.2 |
| `flutter_gen_runner` | 5.11.0, 5.12.0, 5.13.0, 5.13.0+1, 5.14.0, 5.14.1, 5.15.0, 5.15.1 |

riverpod_generator 2.6.0, 4.0.1 and 4.0.6 are not supported. 4.0.6 cannot be
installed: its dependencies exclude each other.
auto_route_generator 10.2.0 is not supported: it does not compile.
`envied_generator` 0.3.0 never writes a `.g.dart` file and is not supported.

### Dart versions of the tests

| Package | Versions | Dart |
|---|---|---|
| freezed | 2.2.0 to 2.3.3 | 2.18 and 3.5 |
| freezed | 2.3.4 to 2.5.7 | 3.5 |
| retrofit_generator | 4.2.0 to 6.0.0+3 | 2.18 and 3.5 |
| retrofit_generator | 7.0.0 to 9.1.5 | 3.5 |
| envied_generator | 0.3.0+3 | 2.18 and 3.5 |
| envied_generator | others up to 1.1.1 | 3.5 |
| json_serializable | 6.5.4 to 6.6.1 | 2.18 and 3.5 |
| json_serializable | 6.6.2 to 6.9.0 | 3.5 |
| riverpod_generator, mockito, injectable_generator | up to 2.6.3, 5.4.4 and 2.6.2 | 3.5 |
| freezed | 2.5.8 to 3.1.0 | 3.7 |
| freezed | 3.2.0 to 3.2.5 | 3.10, the last also 3.14 |
| retrofit_generator | 9.1.7 to 9.7.0 | 3.7 |
| retrofit_generator | 10.0.0 to 10.3.4 | 3.10 |
| envied_generator | 1.2.0 to 1.3.1 | 3.7 or 3.8 |
| envied_generator | 1.3.2 to 1.3.11 | 3.10 |
| json_serializable | 6.9.1 to 6.11.2 | 3.7 or 3.8 |
| json_serializable | 6.11.3 to 6.14.1 | 3.10, the last also 3.14 |
| riverpod_generator | 2.6.4 and 2.6.5 | 3.7 |
| riverpod_generator | 3.0.0 to 4.0.4 | 3.10 |
| mockito | 5.4.5 to 5.5.0 | 3.7 |
| mockito | 5.5.1 to 5.6.4 | 3.8 or 3.10 |
| injectable_generator | 2.7.0 to 2.9.1 | 3.7 or 3.8 |
| injectable_generator | 2.10.0 to 3.0.2 | 3.10 |
| freezed | 4.0.0 to 4.0.3 | 3.13, the last also 3.14 |
| json_serializable | 6.15.0 to 6.15.2 | 3.13, the last also 3.14 |
| riverpod_generator | 4.0.7 to 4.0.10 | 3.13, the last also 3.14 |
| mockito | 5.6.5 to 5.9.1 | 3.13, the last also 3.14 |
| injectable_generator | 3.1.0 to 3.1.4 | 3.13, the last also 3.14 |
| retrofit_generator | 10.2.10, 10.2.11 and 10.3.4 | 3.13 and 3.14 |
| envied_generator, flutter_gen_runner | 1.3.11 and 5.15.1 | also 3.13 and 3.14 |
| auto_route_generator | 9.0.0 | 3.5 |
| auto_route_generator | 9.3.0 to 10.1.0 | 3.7 |
| auto_route_generator | 10.2.1 to 10.2.6 | 3.8 |
| auto_route_generator | 10.3.0 to 10.5.0 | 3.10 |
| auto_route_generator | 10.6.0 and 10.7.0 | 3.13, the last also 3.14 |
| go_router_builder | 4.0.0 to 4.1.1 | 3.7 |
| go_router_builder | 4.1.2 to 4.5.0 | 3.10 |
| go_router_builder | 4.5.2 to 4.5.5 | 3.13, the last also 3.14 |
| hive_generator | 2.0.0 | 2.18 |
| hive_generator | 2.0.1 | 2.18 and 3.5 |
| hive_ce_generator | 1.8.0 and 1.8.1 | 3.5 |
| hive_ce_generator | 1.9.2 to 1.9.5 | 3.7 or 3.8 |
| hive_ce_generator | 1.10.0 to 1.11.2 | 3.10 |
| hive_ce_generator | 1.11.3 to 1.13.2 | 3.13, the last also 3.14 |

A range means the versions of the first table that are in it. Some fixture
files use features that a version does not have. They are left out for that
version.

**auto_register and mocks.** With `auto_register: true` of injectable, `drr` does not
register classes of `.mocks.dart` files. The original does, when the init reads the
folder of the tests.

**Line breaks.** They follow the locked dart_style: 2.3.0 to 2.3.x were compared
with the original formatter on 4,335 generated files. With dart_style 2.2.x, a
parameter with a function type and a trailing comma can have other line breaks, as in
mocks. The code
is the same, but `drr check` reports a difference.

The lists of versions and Dart versions for the tests are in
`fixtures/<generator>.json`.

### freezed 4

Refused, with an error:

- Generic function types, such as `T Function<T>(T)`, and a `typedef` of `dynamic`
  or `void` inside of another type.
- A type that no import of the library shows.
- In a `_()` constructor, an optional positional parameter that no property has,
  when its default value is not a simple literal.

### retrofit_generator

| | Supported |
|---|---|
| Parser | `JsonSerializable`, `MapSerializable`, `DartJsonMapper`, `FlutterCompute` |
| Methods | `@GET`, `@POST`, `@PUT`, `@DELETE`, `@PATCH`, `@HEAD`, `@OPTIONS`, `@Method` |
| On methods | `@Headers`, `@Extra`, `@TypedExtras`, `@CacheControl`, `@DioResponseType`, `@FormUrlEncoded`, `@MultiPart`, `@NoBody`, `@PreventNullToAbsent` |
| On parameters | `@Path`, `@Query`, `@Queries`, `@Body`, `@Field`, `@Part`, `@Header`, `@Extras`, `@DioOptions`, `@CancelRequest`, `@SendProgress`, `@ReceiveProgress` |
| Types | also `BuiltList`, `BuiltMap` and protobuf messages |
| `build.yaml` | `empty_request_body`, `class-name`, `use_result`, `auto_cast_response`, and from 10.2.1 `format_output`, from 10.3.2 `parser` |

An annotation or option that a version does not know is ignored, as by the
original.

Refused with an error:

- A type that is not resolved.
- A return type `List<dynamic>`.
- `@Field` on a `File`.
- A `@Part` of a type that the original cannot write, such as a class without
  `toJson()` or a `List<dynamic>`.
- `@MultiPart` and `@FormUrlEncoded` on one method.
- In `@Extra`: a list, map or set that is not empty, `null`, a type, a very
  large or small number, an object with more than one named argument that is not
  created in the annotation itself, and an object whose library has public
  constants.
- A `null` inside a list or map of `@TypedExtras`, from 9.1.2.
- From 8.0.0, a `dynamic`, `Object` or mixin type where the original fails for
  it.

### json_serializable

`@JsonSerializable`, `@JsonKey`, `@JsonEnum`, `@JsonValue`, `JsonConverter`
and `@JsonLiteral`, with the options of `build.yaml` that the version has.
Records are supported from 6.7.0, as by the original.

Refused with an error, among others:

- What the original also refuses, such as a type that it cannot serialize, two
  fields with one JSON key, or `@JsonSerializable` on an enum.
- A library without null safety.
- A converter with constructor arguments, a converter with a constant of its
  own type in its library, and a converter with a private constructor and a
  top level constant.

From 6.15.0 also refused: a getter as `valueField` of an enum, as in the original,
some `const` records inside of a default value, and a `fromJson` function with a
type parameter that has no bound.

### envied_generator

All options of `@Envied` and `@EnviedField` are supported, also `inheritFrom` and
`pathOverrides`. A `Uri` value in an unusual form is an error.

From 1.3.6, the original only finds an env file that `build_runner` knows: one in
the `sources` of `build.yaml` or in a default folder such as `assets/`, or from
1.3.7 also a hidden one such as `.env`. `drr` does the same, and says so in the
error.

### riverpod_generator

`@riverpod` and `@Riverpod` on functions and classes, with families,
`dependencies`, generic providers from 2.4.0, and the names in `build.yaml`.

Refused with an error, among others: what the original refuses, and `@riverpod`
on a function inside of a function.

### mockito

`@GenerateMocks`, `@GenerateNiceMocks` and `customMocks`, also on imports and
exports, with all options of `MockSpec` and with `build_extensions`.

Refused with an error, among others:

- What the original refuses, such as a private type in a method.
- A class with two methods of the same name. The original leaves them out.
- A library without null safety.
- A type argument in the annotation with a function type that has parameters:
  `MockSpec<A<void Function(int)>>()`. Mock a class that extends `A<...>`, or use
  a typedef.
- A default value that is an object with more than one named argument, when the
  object is not created in the list of parameters.
- Records before mockito 5.4.2, and `mixingIn` before 5.4.0.

From 5.8.0 also refused: mocks of extension types, such as those of JS interop.

### injectable_generator

All annotations of injectable, also own subclasses and constants of them,
modules, scopes, micro packages, and `auto_register`. One library can have one
`@InjectableInit`.

An error in one library is an error of each config file that needs it. The
original writes the config file without that library.

**The order of registrations.** The original only sorts services with other
constructor parameters. Others, such as all services without parameters, come in
the order in which `build_runner` found the files. That depends on the file
system, and on earlier builds. `drr` keeps the order of the present config file
when there is one, and otherwise takes that of the file system. The same goes for
the micro package module that the package has for itself. Before 2.6.1, the
original also uses random numbers from 24 services on.

From 3.1.4 also refused: eager singletons that need each other. The original does
not end then.

### go_router_builder

The part of the `.g.dart` file for `@TypedGoRoute`, `@TypedRelativeGoRoute`,
`@TypedShellRoute` and `@TypedStatefulShellRoute` with all routes below them, all types of
parameters, `CustomParameterCodec`, `@TypedQueryParameter`, and the option
`duplicate_route_paths`. Other generators can write to the same file.
Compared with the original also on its example, with Flutter 3.29, 3.38 and 3.47, and on its
own test inputs.

- With `duplicate_route_paths: warning`, the default, the original logs a warning for two
  routes with one path. `drr` writes the same file without this warning. `error` is an error
  here too.
- Refused, although the original may accept it: a class that inherits `toJson` methods with
  different parameters.
- 4.3.0 to 4.5.0 do not compile with source_helper 1.4.0 or later.

### auto_route_generator

`.gr.dart` files for `@RoutePage` and `@AutoRouterConfig` with all of their arguments,
path and query parameters, `@urlFragment`, and a router with a `part` directive.
Compared with the original also on the example of auto_route, with Flutter 3.24, 3.29,
3.38 and 3.47.

Refused with an error:

- What the original also refuses, such as a page without an unnamed constructor.
- Generated code that does not parse: a generic page without a `name`, a default value
  that is a text with `const` in it, and with `argsEquality`, a page whose parameters
  are all functions.
- `build_extensions` in `build.yaml`.

An error in one page is an error of each router that needs it. The original writes the
router without that page.

`enable_cached_builds` has no effect: `drr` always writes the current result.
`lean_builder`, the other way to run this generator, is not read.

### hive_generator

All of `@HiveType` and `@HiveField`: classes, enums, inheritance, accessors,
`HiveList`, `adapterName` and `defaultValue`. The last version of the original is
2.0.1.

Refused with an error:

- What the original also refuses, such as two fields with one number, a class
  without an unnamed constructor, or `@HiveType` on a mixin.
- `Iterable<List<int>>?` and other nullable iterables of collections, with Dart 3.0
  to 3.11: the original writes code there that does not parse. A `List` or `Set`
  works.
- A type that is not resolved, and a library without null safety.
- A default value that is an object with more than one named argument, when the
  object is not created in the annotation.

### hive_ce_generator

`@HiveType`, `@HiveField` and `@GenerateAdapters`, with `firstTypeId`,
`reservedTypeIds`, `ignoredFields` and `converters`, each from the version that has
it. `drr` writes three kinds of files:

- the adapters, in the `.g.dart` files,
- the schema next to the library with `@GenerateAdapters`, such as
  `hive_adapters.g.yaml`. It is also an input: `drr` keeps the numbers of all types
  and fields that are in it. Check it in.
- `hive_registrar.g.dart`, in `lib/` or next to the library with `@GenerateAdapters`.

1.8.2, 1.9.0 and 1.9.1 are not supported: with some versions of the analyzer, they
leave out fields. Older versions, and the schema migrator, are not ported.

Refused with an error, among others:

- What the original also refuses, such as a schema with a number that is there twice,
  `@GenerateAdapters` in more than one file, or two converters for one type.
- A type that is not resolved, and a library without null safety.
- With an error in one library, also the registrar. The original writes it without
  that library.

### flutter_gen_runner

All options of `flutter_gen` in `pubspec.yaml` and `build.yaml`, with the three
styles, flavors, transformers, deferred components, and the integrations for
images, SVG, Rive and Lottie.

- `parse_metadata`: sizes of images and SVG files. An SVG file that is not valid
  XML is refused.
- `images: parse_animation` is refused when there is a GIF or WebP file.
- The files `fluttergen` writes are the same, except for its option
  `--workspace`.
- Older versions, such as 5.10, are not ported. That is only a warning, and their
  files stay as they are.

## Shared .g.dart files

json_serializable, retrofit_generator, riverpod_generator, envied_generator,
hive_generator and hive_ce_generator can write to one `.g.dart` file, and `drr` runs
them together. Of the options of `source_gen:combining_builder`, `ignore_for_file`,
`preamble` and `include_part_name` are supported, and `build_extensions` (another
folder for the output) is refused with an error.

A dependency, or the `build.yaml` of the package itself, can have another builder
that writes to `.g.dart` files. Then
`drr` refuses to write a `.g.dart` file when

- the library has a top level annotation from a package that is not known to be
  harmless, or from the package itself when it has such a builder,
- the library uses a name such as `_$Store` that `drr` does not generate (mobx and
  built_value work without annotations), or
- the present file has a section of another generator.

Keep `build_runner` for such projects.

## Without build_runner

retrofit_generator writes other code when it can see the code of freezed. For
a freezed class `User` with `fromJson`:

```dart
@POST('/users')
Future<void> create(@Body() User user);
```

| Runs first | The request body in `.g.dart` |
|---|---|
| retrofit_generator | `final _data = user;` |
| freezed | `_data.addAll(user.toJson());` |

`drr` uses the order of the `build_runner` in `pubspec.lock`. Without one, it
uses the order of `build_runner` since 2.4.4: retrofit_generator runs first.

So a project that used an older `build_runner` can get other `.g.dart` files
after it removes the package, as after an update of `build_runner`. dio only
sends `_data = user` as JSON when the content type is JSON, and cannot tell
that from a model class. Set it, for example in the `BaseOptions` of dio:
`contentType: Headers.jsonContentType`.

## Older build packages

`drr` follows the locked versions of `build_runner` (the builder order changed
in 2.4.4) and `source_gen` (`part of` with a name changed in 1.3.1).

## Cache

The cache is outside of the package: `~/Library/Caches/drr` on macOS, or the
folder in `DRR_CACHE`. `--no-cache` turns it off. See
[CORRECTNESS.md](CORRECTNESS.md).

## Dart and Flutter

| Flutter | Dart | State |
|---|---|---|
| 3.3 | 2.18 | **tested**, for the versions above |
| 3.7 | 2.19 | not tested |
| 3.10 to 3.22 | 3.0 to 3.4 | not tested |
| 3.24 | 3.5 | **tested**, the main target |
| 3.27 | 3.6 | not tested |
| 3.29 to 3.38 | 3.7 to 3.10 | **tested**, for the versions above |
| 3.41 | 3.11 | not tested |
| 3.44 | 3.12 | not tested |
| 3.47 and 3.50 | 3.13 and 3.14 | **tested**, for the versions above |

**Primary constructors** (Dart 3.13) are supported with analyzer 13 or later, tested with
these versions on Dart 3.13, the newest also on 3.14:

| Package | Versions |
|---|---|
| freezed | 4.0.0 to 4.0.3 |
| json_serializable | 6.13.2 to 6.15.2 |
| riverpod_generator | 4.0.7 to 4.0.10 |
| retrofit_generator | 10.2.6 to 10.2.11, 10.3.2 to 10.3.4 |
| mockito | 5.6.5 to 5.9.1 |
| injectable_generator | 3.1.0 to 3.1.4 |
| auto_route_generator | 10.6.0 and 10.7.0 |
| go_router_builder | 4.5.2 to 4.5.5 |
| hive_ce_generator | 1.11.3 to 1.13.2 |
| envied_generator | 1.3.5 to 1.3.11 |

An older analyzer does not know this syntax, and for `drr` it is then a syntax error.
freezed copies the default value of a parameter in some cases. `drr` supports literals,
collections of them and constants with a name there, and refuses others, such as
`const Point(1, 2)`.

A source file whose own name ends in `.g.dart` or another generated extension is
not read as input.

## Operating systems

| System | State |
|---|---|
| macOS, Apple silicon | **tested** |
| Linux arm64 and x64, glibc 2.30 or later | **tested** |
| macOS, Intel | not tested |
| Windows x64 | **tested** |
| Windows arm64 | not supported |

### macOS

1. `xcode-select --install` (the linker).
2. Install Rust from <https://rustup.rs>.
3. `cargo build --release`. The program is `target/release/drr`. It has no
   runtime dependencies except the Dart SDK of the project.
4. In the project: `flutter pub get`, then `drr check .` or `drr build .`.

### Linux

`tools/linux/Dockerfile` has the tools to build the programs for both
processors, and `tools/linux/test.sh` runs all tests in a container.

### Windows

Build with Rust, the MSVC toolchain and the "Desktop development with C++"
workload of the Visual Studio Build Tools, or take the program of a CI run.

- Paths of a network, such as `\\server\folder`, are refused with an error.
- The cache reads the content of all files: there is no time of a file that a
  program cannot set. So a run without changes is slower than on other systems.

## Distribution

`pub/` is a small Dart package that contains the programs for macOS on Apple
silicon and for Linux. `tools/pub_package.sh` builds the programs without the
paths of the machine and completes the package. The Linux programs come
from the CI run of the commit, or from Docker. Then, in `pub/`:

```sh
dart pub publish --dry-run
```

A published version is public and cannot be deleted.
