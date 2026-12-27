# dartrunner_r

[![CI](https://github.com/lovekid1997/dartrunner_r/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/lovekid1997/dartrunner_r/actions/workflows/ci.yml?query=branch%3Amain)

Generates Dart code without `build_runner`. The generators are ported to Rust
and write the same files as the originals. The program is `drr`.

The outputs were compared with those of the originals on more than 300 open
source packages. Still run `check` once before you replace `build_runner`.
Tested on **macOS on Apple silicon**, **Windows** (x64) and **Linux** (arm64 and x64).

## Benchmark

Two generated sample packages that use freezed, retrofit, envied and
json_serializable, on an Apple M1 Pro
with 16 GB RAM and Dart 3.5.4. Median of 3 runs.

| | build_runner 2.4 | drr 1.0.0 | |
|---|---|---|---|
| **449 libraries**, all files | 26.5 s | 1.3 s | 20x faster |
| One class changed | 5.7 s | 0.5 s | 12x faster |
| Peak RAM, all files | 1010 MB | 218 MB | 4.6x less |
| **1637 libraries**, all files | 75.6 s | 3.9 s | 20x faster |
| One class changed | 5.9 s | 0.8 s | 7x faster |
| Peak RAM, all files | 2548 MB | 627 MB | 4.1x less |

"All files" is without outputs and caches, so `build_runner` also compiles its
build script. All 2104 outputs were the same as those of `build_runner`. Of
these, 59 are envied files with random keys: their decoded values are the same.
Other programs were running during the measurement, for both alike.

### The newest versions

Two packages from pub.dev with freezed 4.0.3, json_serializable 6.15.2,
retrofit_generator 10.3.4 and Dart 3.13.7, on the same computer. Median of 3 runs
without outputs and caches.

| | build_runner 2.17 | drr 1.4.0 | |
|---|---|---|---|
| kreuzberg_cloud_sdk, 246 files | 22.6 s | 0.6 s | over 30x faster |
| fluxer_dart, 511 files | 22.5 s | 0.6 s | over 30x faster |

All 757 files were the same.

### A real app in CI

The code generation step of the Docker build of a Flutter app, with about 400
generated files, no cache, and freezed, retrofit and envied. A Linux virtual
machine with 4 vCPU and 16 GB RAM.

| | build_runner 2.4.9 | dartrunner_r 0.3.3 | |
|---|---|---|---|
| Code generation step | 761 s | 13.6 s | 56x faster |

One run of each, a few hours apart. The machine was slower in the first run:
steps that did not change took 1.4x to 1.6x longer in it.

## Supported

**Flutter 3.3 to 3.50** (Dart 2.18 to 3.14). The output is compared with the
originals on Dart 2.18, 3.5, 3.7, 3.8, 3.10, 3.13 and 3.14.

| Generator | Versions |
|---|---|
| freezed | 2.2.0 to 4.0.3 |
| retrofit_generator | 4.2.0 to 10.3.4 |
| envied_generator | 0.3.0+1 to 1.3.11 |
| json_serializable | 6.5.4 to 6.15.2 |
| riverpod_generator | 2.3.0 to 4.0.10 |
| mockito | 5.3.2 to 5.9.1 |
| injectable_generator | 2.2.0 to 3.1.4 |
| flutter_gen_runner | 5.11.0 to 5.15.1 |

Not every version number in a range was released or is ported.
[docs/SUPPORT.md](docs/SUPPORT.md) has the exact lists.

**Primary constructors** (Dart 3.13, `class User(final String name);`) are not
supported yet, also with freezed 4: `drr` refuses a library that declares one and
does not change its files. They are planned for 1.5.0.

`drr` reads the versions from `pubspec.lock` and refuses any other version. Only
the generators that a project has run: none of them is required.

The options in `build.yaml` are used, as with `build_runner`.
[example/build.yaml](example/build.yaml) shows them for all generators.

Planned: `drr watch`, which generates again when a file changes.

**For AI agents:** [AGENTS.md](AGENTS.md) says how to use it in a project, what
each message means, and what to check first.

## Use

```sh
cargo build --release
target/release/drr check path/to/package   # compare, write nothing
target/release/drr build path/to/package   # write the files that changed
```

- `--sdk`: the Dart SDK folder. Default: the SDK of the Flutter version that
  the package is resolved with.
- `--build-filter`: only outputs that match a glob, for example
  `lib/src/**.dart`.
- `--output`: write below another folder.
- `--verbose`: list all files that changed, and the slowest libraries.
- `--quiet`: print only problems.
- `--no-cache`: link all code and reuse nothing. Slow. The outputs are the
  same.

Run `dart pub get` or `flutter pub get` first.

The output:

```
drr 1.4.0 · my_app
freezed 2.5.2 · json_serializable 6.8.0

  ✓ Read       145 files        12 ms
  ✓ Analyzed   3 libraries      90 ms
  ✓ Generated  3 libraries      21 ms

  + lib/order/order.g.dart
  ~ lib/user/user.freezed.dart

✓ 1 changed, 1 new, 45 unchanged in 143 ms
```

`+` is a new file and `~` a file that changed. In a terminal, a short run only
prints the files and the last line. Colors are off without a terminal and with
`NO_COLOR`.

## In place of build_runner

With the pub.dev package `dartrunner_r`:

1. Remove `build_runner` from `dev_dependencies` and add `dartrunner_r`.
2. Keep the packages of the generators, such as `freezed`. Their locked versions
   select the output.
3. Run `dart run dartrunner_r build`.

Keep `build_runner` if the project also needs other generators, such as
auto_route_generator or drift_dev.

Run `drr check` before and after you remove `build_runner`: the files must be
the same. If only `.g.dart` files of retrofit_generator differ after it, see
[docs/SUPPORT.md](docs/SUPPORT.md#without-build_runner).

## Shared .g.dart files

Several generators can write to one `.g.dart` file. `drr` runs the ported ones
together. It refuses to write the file when a generator that is not ported may
write to it too, also when `build.yaml` of the project itself has that builder.

### Together with other builders

`drr` only runs the generators above. Keep `build_runner` for all others, and give
it a configuration without the ported ones. Then neither tool touches the files of
the other. In `build.others.yaml`, turn off the builders that your project has:

```yaml
targets:
  $default:
    builders:
      # Those of your project that drr runs:
      freezed: {enabled: false}
      json_serializable: {enabled: false}
      # retrofit_generator, riverpod_generator, envied_generator:envied,
      # mockito:mockBuilder, injectable_generator:injectable_builder,
      # injectable_generator:injectable_config_builder, flutter_gen_runner

      # Writes the .g.dart files. Always needed here:
      source_gen:combining_builder: {enabled: false}

      # Options of your other builders: copy them from build.yaml.
```

```sh
dart run dartrunner_r build
dart run build_runner build --config=others --delete-conflicting-outputs
```

Leave `build.yaml` as it is: `drr` reads it.

**The asset graph.** `build_runner` remembers its outputs in `.dart_tool/build`.
`drr` does not read or change that folder. What this means:

- **`build_runner` without `--config`** still owns the files of `drr`. It writes them
  again, with the same content, and you lose the time that `drr` saves.
  `--build-filter` does not reliably prevent that.
- **With an older `build_runner`** (seen with 2.4.13), that build also stops with
  "conflicting outputs" when the files exist and `.dart_tool/build` does not. So a
  CI job can pass with a cache and fail without one.
  `--delete-conflicting-outputs` prevents that. Newer versions ignore the option.
- **The first run with `--config=others`** after a normal one deletes the files of
  the builders that are now off. Run `drr` once more after it.

**A builder with a part in the same `.g.dart` file** (a `SharedPartBuilder` of
source_gen) does not work together with `drr`, which refuses to write that file.
Use `build_runner` for such a project.

## Cache

`drr` links only the code that an output can depend on. It reuses an output
when its inputs are the same as in an earlier run.
[docs/CORRECTNESS.md](docs/CORRECTNESS.md) explains why this cannot change an
output.

The cache is outside of the package, in one folder for each package:
`~/Library/Caches/drr` on macOS. `DRR_CACHE` sets another folder.

## Obfuscated values

envied obfuscates with random keys, so two runs never give the same file.
`drr` first generates the file again with the keys that it already has. When
the result is identical, the file still matches `.env` and stays. Otherwise
`drr` makes new keys with the secure random numbers of the operating system.

Error messages name the field but never show a value.

## How it works

1. `drr_core` reads `pubspec.lock` and `build.yaml`, and links the libraries
   with [dartr](https://github.com/orestesgaolin/dartr), a Rust port of the
   Dart analyzer. Only declarations are linked, not function bodies.
2. One crate for each generator, such as `drr_freezed`, reads the annotated
   classes and writes the code.
3. The result is formatted in the style of the locked dart_style and the
   language version: "short", or "tall" from Dart 3.7.

dartr describes itself as an experiment. It is pinned to one commit.

## Tests

The fixtures need `dart pub get` with the Dart version in `pubspec.lock`: 2.18 for
`freezed_2_2`, `retrofit_4_2` and `envied_0_3`, 3.10 or 3.13 for those of the newest
generators, and 3.5 for the others.

```sh
git config core.hooksPath .githooks
for f in fixtures/*/; do
  [ "$f" = fixtures/flutter_stub/ ] || (cd "$f" && dart pub get)
done
cargo test --release
```

The expected files in `fixtures/` come from the original generator. To write
them again:

```sh
cd fixtures/freezed_2_5   # or another fixture
DRR_FIXTURE_VAR='from the system' dart run build_runner build --delete-conflicting-outputs
```

[example/stress](example/stress) is a large package that uses four generators,
with a benchmark against `build_runner`.

## Releases

Each release is a git tag, see [CHANGELOG.md](CHANGELOG.md).

## License

MIT. See `THIRD_PARTY_NOTICES.md` for the ported code.
