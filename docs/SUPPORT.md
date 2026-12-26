# Supported versions

"Tested" means: the output for `fixtures/` is byte-identical to the original
generator, except where this page says that line breaks may differ. Anything
else is not supported, even if it seems to work.

## Generators

`drr` reads `pubspec.lock` and stops if a version is not in this table.

| Package | Supported |
|---|---|
| `freezed` | 2.2.0, 2.2.1, 2.3.0, 2.3.1, 2.3.2, 2.3.3, 2.3.4, 2.3.5, 2.4.1, 2.4.2, 2.4.3, 2.4.4, 2.4.5, 2.4.6, 2.4.7, 2.4.8, 2.5.0, 2.5.1, 2.5.2, 2.5.3, 2.5.4, 2.5.5, 2.5.6, 2.5.7 |
| `retrofit_generator` | 4.2.0, 5.0.0, 5.0.0+1, 6.0.0, 6.0.0+1, 6.0.0+2, 6.0.0+3, 7.0.0, 7.0.1, 7.0.1+1, 7.0.2, 7.0.3, 7.0.5, 7.0.6, 7.0.7, 7.0.8, 8.0.0, 8.0.1, 8.0.2, 8.0.3, 8.0.4, 8.0.5, 8.0.6, 8.1.0, 8.1.1, 8.1.2, 8.2.0, 8.2.1, 9.0.0, 9.1.0, 9.1.1, 9.1.2, 9.1.3, 9.1.4, 9.1.5 |
| `envied_generator` | 0.3.0+1, 0.3.0+2, 0.3.0+3, 0.5.0, 0.5.1, 0.5.2, 0.5.3, 0.5.4, 0.5.4+1, 1.0.0, 1.0.1, 1.1.0, 1.1.1 |
| `json_serializable` | 6.5.4, 6.6.0, 6.6.1, 6.6.2, 6.7.0, 6.7.1, 6.8.0, 6.9.0 |
| `riverpod_generator` | 2.3.0, 2.3.1, 2.3.2, 2.3.3, 2.3.5, 2.3.6, 2.3.7, 2.3.8, 2.3.9, 2.3.10, 2.3.11, 2.4.0, 2.4.2, 2.4.3, 2.4.4, 2.6.1, 2.6.2, 2.6.3 |
| `mockito` | 5.3.2, 5.4.0, 5.4.1, 5.4.2, 5.4.3, 5.4.4 |
| `injectable_generator` | 2.2.0, 2.3.0, 2.4.0, 2.4.1, 2.4.2, 2.5.0, 2.5.1, 2.6.0, 2.6.1, 2.6.2 |

Newer versions are not supported yet: freezed 3 and 4, retrofit_generator 9.2
and later, json_serializable 6.9.1 and later, envied_generator 1.2 and later,
riverpod_generator 3, mockito 5.4.5 and later, injectable_generator 2.7 and
later. riverpod_generator 2.6.0 needs Dart 3.6 and is not supported.
`envied_generator` 0.3.0 never writes a `.g.dart` file and is not supported.

### Dart versions of the tests

| Package | Versions | Dart |
|---|---|---|
| freezed | 2.2.0 to 2.3.3 | 2.18 and 3.5 |
| freezed | 2.3.4 to 2.5.7 | 3.5 |
| retrofit_generator | 4.2.0 to 6.0.0+3 | 2.18 and 3.5 |
| retrofit_generator | 7.0.0 to 9.1.5 | 3.5 |
| envied_generator | 0.3.0+3 | 2.18 and 3.5 |
| envied_generator | all others | 3.5 |
| json_serializable | 6.5.4 to 6.6.1 | 2.18 and 3.5 |
| json_serializable | 6.6.2 to 6.9.0 | 3.5 |
| riverpod_generator, mockito, injectable_generator | all | 3.5 |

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

### retrofit_generator

| | Supported |
|---|---|
| Parser | `JsonSerializable`, `MapSerializable`, `DartJsonMapper`, `FlutterCompute` |
| Methods | `@GET`, `@POST`, `@PUT`, `@DELETE`, `@PATCH`, `@HEAD`, `@OPTIONS`, `@Method` |
| On methods | `@Headers`, `@Extra`, `@TypedExtras`, `@CacheControl`, `@DioResponseType`, `@FormUrlEncoded`, `@MultiPart`, `@NoBody`, `@PreventNullToAbsent` |
| On parameters | `@Path`, `@Query`, `@Queries`, `@Body`, `@Field`, `@Part`, `@Header`, `@Extras`, `@DioOptions`, `@CancelRequest`, `@SendProgress`, `@ReceiveProgress` |
| Types | also `BuiltList`, `BuiltMap` and protobuf messages |
| `build.yaml` | `empty_request_body`, `class-name`, `use_result`, `auto_cast_response` |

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

### envied_generator

All options of `@Envied` and `@EnviedField` are supported. A `Uri` value in an
unusual form is an error.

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

## Shared .g.dart files

json_serializable, retrofit_generator, riverpod_generator and envied_generator
can write to one `.g.dart` file, and `drr` runs them together. Of the options of
`source_gen:combining_builder`, `ignore_for_file`, `preamble` and
`include_part_name` are supported, and `build_extensions` (another folder for
the output) is refused with an error.

A dependency can have another builder that writes to `.g.dart` files. Then
`drr` refuses to write a `.g.dart` file when

- the library has a top level annotation from a package that is not known to be
  harmless,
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
| 3.27 and later | 3.6 and later | not tested for 0.3.0 |

freezed 2.x needs an old `analyzer`. A project that has moved to freezed 3
cannot use `drr`.

## Operating systems

| System | State |
|---|---|
| macOS, Apple silicon | **tested** |
| Linux arm64 and x64, glibc 2.30 or later | **tested** |
| macOS, Intel | not tested |
| Windows | **not supported yet** |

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

Known work before it can be supported:

- `drr` builds paths with `/` and reads `file://` URIs without a drive letter.
- dartr, the analyzer that `drr` uses, has no Windows release.

Building will need Rust with the MSVC toolchain and the "Desktop development
with C++" workload of the Visual Studio Build Tools.

## Distribution

`pub/` is a small Dart package that contains the programs for macOS on Apple
silicon and for Linux. `tools/pub_package.sh` builds the programs without the
paths of the machine and completes the package. It needs Docker. Then, in `pub/`:

```sh
dart pub publish --dry-run
```

A published version is public and cannot be deleted.
