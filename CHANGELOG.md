# Changelog

One program supports several versions of a generator: it reads the version
from `pubspec.lock`. Each release is a git tag.

## 1.8.0

**go_router_builder 4.0.0 to 4.5.5**: the routes of `@TypedGoRoute`, `@TypedRelativeGoRoute`,
`@TypedShellRoute` and `@TypedStatefulShellRoute`, also in a `.g.dart` file that
json_serializable or riverpod_generator writes to. With another version, `drr` refuses only
the files that have these annotations, as before.

## 1.7.0

**auto_route_generator 9.0.0 to 10.7.0** (not 10.2.0, which does not compile): the `.gr.dart` files of
`@RoutePage` and `@AutoRouterConfig`. For an older version, `drr` prints a warning, leaves
these files as they are, and runs the other generators as before.

Fixed: with auto_route_generator in the package, an import in a config file of injectable
could come from a library that only the present `.gr.dart` file imports.

## 1.6.1

Only the readme: which generators support primary constructors. The program is the one
of 1.6.0, and shows that version.

## 1.6.0

**Primary constructors** (Dart 3.13, `class User(final String name);`), for freezed 4,
json_serializable, riverpod_generator, retrofit_generator, mockito,
injectable_generator, hive_ce_generator and envied_generator. They need analyzer 13 or
later: see the
[exact versions](https://github.com/lovekid1997/dartrunner_r/blob/main/docs/SUPPORT.md).

## 1.5.0

**hive_generator 2.0.0 and 2.0.1**, and its fork **hive_ce_generator 1.8.0 to
1.13.2**, also in one `.g.dart` file with json_serializable. For hive_ce, `drr` also
writes the schema (`.g.yaml`) of `@GenerateAdapters` and `hive_registrar.g.dart`.

Fixed, for all generators: an annotation that is a constant of the class itself,
such as `@key` with `static const key = JsonKey(name: 'x')` in that class, was
ignored, or taken from a constant of the library with the same name.

## 1.4.3

Only the readme: what the program prints, and the differences from `build_runner`.
The program is the one of 1.4.1, and shows that version.

## 1.4.2

Only the readme: the measurement in the CI of a real app is back at the top. The
program is the one of 1.4.1, and shows that version.

## 1.4.1

A shorter readme. The details are now in
[docs](https://github.com/lovekid1997/dartrunner_r/tree/main/docs). The generated
code is the same as with 1.4.0.

## 1.4.0

**The newest generators**, up to Flutter 3.50 and Dart 3.14:

- freezed 4.0.0 to 4.0.3
- json_serializable 6.15.0 to 6.15.2
- riverpod_generator 4.0.7 to 4.0.10
- mockito 5.6.5 to 5.9.1
- injectable_generator 3.1.0 to 3.1.4
- retrofit_generator 10.2.10 and 10.2.11

**Primary constructors** (Dart 3.13, `class User(final String name);`) are not
supported yet. `drr` refuses a library that declares one, with a clear error, and
does not change its files. Before, it could write a file for one that was never
compared with the original.

Fixed: a record in a default value, as in `@Default((1,))`, with analyzer 14.7 and
later.

The readme has a better way to use `drr` together with other builders: a
`build.others.yaml` for `build_runner`. The former advice, `--build-filter`, does
not keep it from writing the files of `drr`.

## 1.3.0

**flutter_gen**, the eighth generator: `flutter_gen_runner` 5.11.0 to 5.15.1.
`drr build` now writes `assets.gen.dart`, `colors.gen.dart` and `fonts.gen.dart`
too. [SUPPORT.md](https://github.com/lovekid1997/dartrunner_r/blob/main/docs/SUPPORT.md#flutter_gen_runner)
has the details. For an older version, `drr` prints a warning and leaves the files
as they are.

## 1.2.0

**Windows on x64** is now supported. All tests also run there, and the originals
write the same files there as `drr`.

- Windows on arm64 and folders of a network are not supported.
- A run without changes is slower than on other systems, see
  [SUPPORT.md](https://github.com/lovekid1997/dartrunner_r/blob/main/docs/SUPPORT.md#windows).

## 1.1.1

- A builder of shared parts in the `build.yaml` of the project itself was not
  seen: `drr` wrote the `.g.dart` file without the part of that builder. Now it
  refuses to write such a file, as it already did for the builders of
  dependencies.
- The readme explains how to use `drr` together with other builders.

## 1.1.0

**Flutter 3.3 to 3.38** (Dart 2.18 to 3.10) is now supported. Until now, that was
Flutter 3.3 to 3.24.

New versions of all seven generators:

| Generator | Until now | Now also |
|---|---|---|
| freezed | 2.5.7 | 2.5.8 to 3.2.5 |
| retrofit_generator | 9.1.5 | 9.1.7 to 10.3.4 |
| json_serializable | 6.9.0 | 6.9.1 to 6.14.1 |
| riverpod_generator | 2.6.3 | 2.6.4 to 4.0.4 |
| mockito | 5.4.4 | 5.4.5 to 5.6.4 |
| injectable_generator | 2.6.2 | 2.7.0 to 3.0.2 |
| envied_generator | 1.1.1 | 1.2.0 to 1.3.11 |

[SUPPORT.md](https://github.com/lovekid1997/dartrunner_r/blob/main/docs/SUPPORT.md)
has the versions that are left out. Not supported yet: freezed 4 and other
generators that need Dart 3.12, and primary constructors.

Also new:

- The "tall" style of dart_style 3, by the language version of each library.
- The `header` option of `source_gen:combining_builder`.

Fixes, for all versions:

- json_serializable: the order of the fields of a class that extends a class of
  the Dart SDK, and converters for nullable record types.
- injectable: the order of registrations when a config file imports a library both
  by a relative and by an absolute path.
- With build_resolvers 2.4.4 or later, a `{@template}` without an end in a doc
  comment is no error any more.

## 1.0.1

Only documents: the benchmark was measured again with 1.0.0, and there is an example
of a `build.yaml` for all seven generators.

## 1.0.0

The first stable release. From now on, version numbers follow semantic versioning.

**Breaking:** change the version in `pubspec.yaml` to `^1.0.0`. Code that gave a
file until now can be an error, where the original also fails or writes something
else:

- mockito: a default value that cannot be resolved, also of a constructor, and a
  class with two methods of the same name.
- An annotation such as `@A.new()` with analyzer before 6.5.0.

If you come from 0.4.0, also see the errors in the list of 0.5.0.

Fixes:

- When one generator fails for a library, mocks and injectable configs see the code
  that the others wrote to the same `.g.dart` file. Before, they could be wrong.
- freezed before 2.4.8: `factory A.new(...)`.
- json_serializable: `@JsonSerializable(constructor: 'new')`.

## 0.5.0

Many differences in rare code are fixed. They were found with 147 more open source
packages and with a test for each branch of the original generators.

`drr` now sees the same files of a package as `build_runner`:

- A file that `build_runner` cannot see is like a missing file: one outside of the
  default folders or `sources`, also of a dependency, and `package:flutter_gen`.
  Before, its types were used.
- `additional_public_assets` and `<package>.build.yaml` are used, and members of a
  pub workspace work.
- A wrong key in `build.yaml`, or a target with another name, is an error.
- A wrong `build.yaml` of a dependency is an error.
- Links to nothing and `._*.dart` files are ignored.
- YAML is read like in Dart, for example `[:name]`.

Other fixes, all compared with the originals:

- json_serializable with analyzer before 6.5.0: the default value of
  `required super.x`.
- injectable: `generate_for` of the first builder does not hide the init file. The
  micro package module of the package itself is registered in the first build.
- retrofit_generator: options that it does not know are ignored.
- `build_extensions` of freezed is an error. Before, the files were missing.
- More code with syntax errors is refused, such as a `const` without a value.
- The line breaks are those of the locked dart_style, also for 2.3.0 to 2.3.2.
- A text block at the end of `build.yaml` without a last line break is read as by the
  locked `yaml`.
- `--build-filter` takes several filters with commas, as `build_runner` does.
- On macOS, outputs get the new name when only the case of a file name changed.
- An annotation with a function type as type argument, such as `@Native` of
  `dart:ffi`, does not stop the program any more.
- riverpod_generator: comments in files with Windows line ends, and `build` without
  a return type before 2.3.5.
- mockito: names of members such as `Object`, paths with spaces, and typedefs of the
  annotations.
- freezed: `@freezed` on a getter is an error. Before 2.4.8, `=` in the body of a
  factory constructor is an error, as in the original.
- json_serializable: subclasses of `JsonValue` are not read, the order of
  `@JsonLiteral` in parts, and helpers with optional parameters. Annotations at a
  wrong place are errors.
- envied: other options in `build.yaml` are ignored.
- injectable: a config does not use modules that were removed or have an error, and
  the patterns of `auto_register` have the syntax of Dart.
- retrofit_generator: values of `@TypedExtras` that are equal after the conversion
  are written once. An empty `class-name` is the default.

## 0.4.0

New: **riverpod_generator** 2.3.0 to 2.6.3, **mockito** 5.3.2 to 5.4.4 and
**injectable_generator** 2.2.0 to 2.6.2. That is `.g.dart`, `.mocks.dart`,
`.config.dart` and `.module.dart`. They are new: run `check` against the files of
`build_runner` before you replace it. The search for differences goes on.

For all generators:

- The type `Null?` is an error, except for freezed. retrofit_generator got `Null`
  for it.
- The `defaults` in the `build.yaml` of a generator are used.
- An internal error in one library is an error of its output and does not stop
  the run.
- Text that only looks like `part of`, in a string or comment, does not make a
  file a part.
- Extension types are an error with analyzer 5, as in the original.
- A package that is missing on disk is an error, so that `build` does not take
  the generated files for old ones.
- `build` also deletes the old output of a file without the `part` directive.
- An annotation without a value on any declaration is an error, as in source_gen.
- A run that is killed leaves no temporary files in `lib/`.

The builders now run in the exact order of `build_runner`, from the `build.yaml`
of all packages. Without json_serializable, freezed runs after the builders of
`.g.dart` files, and so sees their classes.

Fixes for `build.yaml`, all compared with `build_runner`:

- `runs_before` in `global_options` is used. Without it, retrofit_generator did
  not see `toJson` of freezed classes in projects that set this order.
- `**/` also matches no folder when `pubspec.lock` has glob 2.2.0 or later.
- `generate_for` and `enabled` of `source_gen:combining_builder` are used.
- `sources: []` means no files.
- An unknown key of a builder is an error.

Other fixes:

- Linked and hidden folders in `lib/` are not skipped, except the links of the
  Flutter tool to plugins.
- A generator that is not ported is also found at a path with a space.
- `--build-filter` accepts `package:` URIs and paths with `./`.
- When a file has no annotation any more, `build` deletes its old output, and
  `check` reports it.
- `drr build | head` does not stop the build.
- `--sdk` accepts the folder of a Flutter SDK, and says when there is no SDK.
- `check` always names files that differ, also with `--quiet`.
- A byte order mark in `pubspec.yaml` and `build.yaml` is accepted.

## 0.3.4

- A log: the steps of a long run while it works, the versions of the
  generators, the files that changed, and all problems at the end. `--verbose`
  lists all files and the slowest libraries, `--quiet` prints only problems.
- The text of the last line changed. The exit codes are the same.
- `AGENTS.md`: instructions for AI agents.
- A benchmark of a real app in CI.

## 0.3.3

- Removed the option `freezed_before_retrofit`. The order of freezed and
  retrofit_generator is always that of `build_runner`.

## 0.3.2

- Linux on x64 and arm64, with glibc 2.30 or later (Debian 11, Ubuntu 20.04).

## 0.3.1

- Without `build_runner`, the order of freezed and retrofit_generator is that
  of the current `build_runner`. 0.3.0 reported an error when it mattered.
  `freezed_before_retrofit` is only needed to keep the code of a `build_runner`
  older than 2.4.4.
- A benchmark in the README.

## 0.3.0

- freezed 2.2.0 to 2.5.7.
- retrofit_generator 4.2.0 to 9.1.5, with all annotations and parsers.
- json_serializable 6.5.4 to 6.9.0.
- Packages without `build_runner`. When an output depends on whether freezed or
  retrofit_generator runs first, `freezed_before_retrofit` in `pubspec.yaml`
  says so.
- Much faster, above all after a small change: only code that an output can
  depend on is linked, and outputs whose inputs are the same are reused.
  `docs/CORRECTNESS.md` shows why this cannot change an output. `--no-cache`
  turns it off. The cache is outside of the package, see `DRR_CACHE`.
- envied_generator 0.3.0+1 to 1.1.1. 0.3.0 itself never writes a `.g.dart`
  file, so it is not supported.
- An error for a library with a syntax error. Before, there could be a wrong
  output for a file that is only half written.
- A warning for a library with an annotation but without its `part` directive.
- `sources`, `dev_options` and `release_options` in `build.yaml`.
- `source_gen:combining_builder` options, except for `build_extensions`.
- An error instead of a lost part when a generator that is not ported can write
  to the same `.g.dart` file.

## 0.2.1

- A package for pub.dev, with the program for macOS on Apple silicon.
- The Dart SDK that runs the package is the default for projects without
  Flutter.

## 0.2.0

- freezed 2.2.0.
- retrofit_generator 4.2.0.
- The builder orders of `build_runner` before 2.4.4, and the `part of` lines of
  `source_gen` before 1.3.1.

## 0.1.0

- freezed 2.5.2.
- retrofit_generator 7.0.8.
- envied_generator 1.1.1.
