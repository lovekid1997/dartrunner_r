# Changelog

One program supports several versions of a generator: it reads the version
from `pubspec.lock`. Each release is a git tag.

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
