# dartrunner_r: instructions for AI agents

`dartrunner_r` generates the `.freezed.dart`, `.g.dart`, `.mocks.dart`,
`.config.dart`, `.module.dart`, `.gr.dart` and `.gen.dart` files of a Dart or Flutter project, and
the schema (`.g.yaml`) of hive_ce. It replaces `dart run build_runner build` for the
generators below and writes the same files, in seconds. It is a native program:
nobody needs Rust to use it.

Part 1 is for work in a project that uses the package. Part 2 is for work on
this repository.

# Part 1: use it in a project

## Quick reference

```sh
flutter pub add --dev dartrunner_r     # or: dart pub add --dev dartrunner_r
flutter pub get                        # always before the first run
dart run dartrunner_r build            # write the files that changed
dart run dartrunner_r check            # compare, write nothing
```

| Instead of | Use |
|---|---|
| `dart run build_runner build` (`-d`, `--delete-conflicting-outputs`) | `dart run dartrunner_r build` |
| `flutter pub run build_runner build` | `flutter pub run dartrunner_r build` |
| `build_runner build --build-filter=X` | `dart run dartrunner_r build --build-filter 'X'` |
| `build_runner watch` | not available: run `build` after a change |
| `build_runner clean` | not needed |

Do not pass `-d` or `--delete-conflicting-outputs`: these options do not exist.

## Can this project use it?

Check all of these before you add it or replace `build_runner`:

1. **System:** macOS on Apple silicon, or Linux on x64 or arm64 with glibc 2.30
   or later, or Windows on x64. Not Windows on arm64, Intel Macs or Alpine.
2. **Flutter 3.3 to 3.50** (Dart 2.18 to 3.14).
3. **Versions in `pubspec.lock`** (not the ranges in `pubspec.yaml`):

   | Package | Supported |
   |---|---|
   | freezed | 2.2.0 to 4.0.3 |
   | retrofit_generator | 4.2.0 to 10.3.4 |
   | json_serializable | 6.5.4 to 6.15.2 |
   | envied_generator | 0.3.0+1 to 1.3.11 |
   | riverpod_generator | 2.3.0 to 4.0.10, not 2.6.0, 4.0.1 and 4.0.6 |
   | mockito | 5.3.2 to 5.9.1 |
   | injectable_generator | 2.2.0 to 3.1.4 |
   | auto_route_generator | 9.0.0 to 10.7.0, not 10.2.0 |
   | go_router_builder | 4.0.0 to 4.5.5 |
   | hive_generator | 2.0.0 and 2.0.1 |
   | hive_ce_generator | 1.8.0 to 1.13.2, not 1.8.2, 1.9.0 and 1.9.1 |
   | flutter_gen_runner | 5.11.0 to 5.15.1 |

   A few versions in these ranges are not supported. The program then stops and
   prints the full list. Primary constructors (`class User(final String name);`)
   need a generator that runs with analyzer 13 or later, such as freezed 4.
4. **Other generators:** built_value_generator, drift_dev
   and all others still need `build_runner`. Keep it for them.
   Run it with a configuration in which the generators above are off, see
   [docs/OTHER_BUILDERS.md](https://github.com/lovekid1997/dartrunner_r/blob/main/docs/OTHER_BUILDERS.md).
   Otherwise it writes their files again.

pub does not check any of this: `pub get` also succeeds in a project that the
program then refuses.

## Replace build_runner

1. Generate everything with `build_runner` once, so that the files are current.
2. Add `dartrunner_r` and run `dart run dartrunner_r check`. It must end with
   `✓ Up to date`.
3. Replace the command in scripts, CI files and Dockerfiles.
4. Remove `build_runner` from `pubspec.yaml` only if no other generator, test
   mock or script needs it. Then run `check` again.

Keep the generators, such as `freezed` and `mockito`, in `pubspec.yaml`. They no
longer run, but their locked versions select the output.

In a Dockerfile, after `flutter pub get`:

```dockerfile
RUN dart run dartrunner_r build
```

In CI, for a project that commits its generated files:

```sh
dart run dartrunner_r check
```

## Read the result

The last line is the result, and starts with `✓` or `✗`:

| Last line | Meaning |
|---|---|
| `✓ Up to date · 47 files in 143 ms` | Nothing had to change. This is normal. |
| `✓ 1 changed, 1 new, 45 unchanged in ...` | The files are listed above it: `+` new, `~` changed, `-` removed. |
| `✗ 1 failed, 46 unchanged in ...` | See the problems above it (on stderr): `✗ <file>`, then the reason. |
| `✗ 2 differ, 1 missing, 44 up to date in ...` | `check` only. |

Use the exit code in scripts, not the text. `--quiet` prints only problems, and
`--verbose` lists all files.

| Exit code | Meaning |
|---|---|
| 0 | success |
| 1 | an output failed, or `check` found a file that differs |
| 2 | an option does not exist, such as `-d` |
| 64 | the system is not supported |
| 70 | the program is missing in the package |

A file that fails does not stop the others: they are still written. Only a Dart
file that cannot be read, or is not UTF-8, stops the run.

| Message | What to do |
|---|---|
| `<package> <version> is not supported: ported are ...` | Use `build_runner`, or ask the user before you change the version. |
| `no .../package_config.json: run dart pub get` | Run `flutter pub get` or `dart pub get`. |
| `syntax error in <file>, line N` | Fix that Dart file, and run again. |
| `! X is not generated: its library needs part 'X';` | Add this `part` directive. The exit code is still 0. |
| `~ <file>` or `+ <file>` from `check` | Run `build`. If the file came from a current `build_runner`, it is a bug: report it. |
| `nothing here generates _$Name, and these builders are not ported` | Another generator writes to the same `.g.dart` file. Use `build_runner` for this project. |
| `this package uses none of the supported generators` | Wrong folder, or nothing to do. |
| `cannot find the Dart SDK of this package` | Pass `--sdk <folder of the Dart SDK>`. |
| another `✗ <file>` | The code is not supported, or the original generator refuses it too. Use `build_runner` for this file, and report it if the original accepts it. |

## Rules

- Do not edit generated files by hand.
- Do not change locked generator versions just to make this program run. That
  changes the generated code. Ask the user.
- `build.yaml` is read as by `build_runner`: `options`, `dev_options`,
  `global_options`, `generate_for`, `enabled` and `sources`. Not supported:
  more than one target, `auto_apply_builders: false`, and `build_extensions` of
  `source_gen:combining_builder`. These are errors, not silent differences.
- `dartrunner_r` has no options in `pubspec.yaml`. Remove
  `freezed_before_retrofit` if you find it.
- `build` deletes the old output of a file that has no annotation any more. Files
  without a source are not deleted, and neither are files of a builder that
  `build.yaml` now excludes. After you delete or rename a Dart file, or exclude
  it, delete its `.g.dart` and `.freezed.dart` files too.
- envied files with `obfuscate: true` keep their keys while the values are the
  same. A new file gets new random keys, so it is normal that it differs.
- injectable: the order of services that the original does not sort follows the
  present `.config.dart` file. After you delete that file, the order can change.
- hive_ce: `.g.yaml` next to `@GenerateAdapters` is an input too. It holds the numbers
  of the saved types and fields. Never delete it, and commit it: with other numbers,
  an app cannot read its old data.
- go_router_builder: with another version, only the files with its annotations are refused.
- flutter_gen and auto_route: an older version is only a warning, and its files stay as
  they are. Then run `fluttergen` or `build_runner` for them. After you add or remove an
  asset, run `build`.
- If a result looks wrong, run with `--no-cache` and compare. The cache is
  outside of the project: `~/Library/Caches/drr` on macOS, `~/.cache/drr` on
  Linux, `%LOCALAPPDATA%\drr` on Windows, or `DRR_CACHE`. It is safe to delete.

## Text for the instructions of a project

Copy this into the `AGENTS.md` or `CLAUDE.md` of a project that uses the
package:

```md
## Code generation
- Generate `.freezed.dart`, `.g.dart`, `.mocks.dart`, `.config.dart` and `.gr.dart` files with
  `dart run dartrunner_r build`, not with `build_runner`. Run it after a change to
  code with `@freezed`, `@JsonSerializable`, `@RestApi`, `@riverpod`,
  `@GenerateMocks`, `@injectable`, `@RoutePage`, `@TypedGoRoute`, `@HiveType`, `@GenerateAdapters` or
  `@Envied`.
- `dart run dartrunner_r check` compares and writes nothing.
- Never edit generated files. Never pass `--delete-conflicting-outputs`.
```

## Report a bug

<https://github.com/lovekid1997/dartrunner_r/issues>, with the versions from
`pubspec.lock`, a small input file, and the difference to the output of
`build_runner`. Do not post private code or `.env` values.

# Part 2: work on this repository

Written in Rust. The program is `drr`.

- **The original generator is the specification.** The output must be the same,
  byte for byte. When something is not supported, report an error: never guess.
- Expected files in `fixtures/` come from the original generators. Never edit
  them by hand to make a test pass.
- Check before a commit:

  ```sh
  cargo fmt --check
  cargo clippy --release --all-targets -- -D warnings
  cargo test --release      # needs DRR_SDK or `dart` on PATH, and `dart pub get` in fixtures/*
  ```

- Do not claim support for a version before `tools/matrix.py` compared it with
  the original of that version.

| File | Content |
|---|---|
| [docs/SUPPORT.md](docs/SUPPORT.md) | exact versions, features and systems |
| [docs/PORTING.md](docs/PORTING.md) | layout of the code, and how to add a version |
| [docs/CORRECTNESS.md](docs/CORRECTNESS.md) | why the cache cannot change an output |
| [QUIRKS.md](QUIRKS.md) | surprising behavior of the originals that is copied |
| [CONTRIBUTING.md](CONTRIBUTING.md) | branches and releases |
