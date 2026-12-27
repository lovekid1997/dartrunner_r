# dartrunner_r

[![CI](https://github.com/lovekid1997/dartrunner_r/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/lovekid1997/dartrunner_r/actions/workflows/ci.yml?query=branch%3Amain)

Generates the code of freezed, json_serializable, retrofit, riverpod, mockito,
injectable, envied and flutter_gen without `build_runner`. The generators are ported to Rust
and write the same files as the originals.

The outputs were compared with those of the originals on more than 300 open
source packages. Still run `check` once before you replace `build_runner`: it
compares the files and writes nothing.

## Benchmark

Two generated sample packages that use freezed, retrofit, envied and
json_serializable, on an Apple M1 Pro with 16 GB RAM and Dart 3.5.4. Median of
3 runs.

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

| Package | Versions |
|---|---|
| freezed | 2.2.0, 2.2.1, 2.3.0, 2.3.1, 2.3.2, 2.3.3, 2.3.4, 2.3.5, 2.4.1, 2.4.2, 2.4.3, 2.4.4, 2.4.5, 2.4.6, 2.4.7, 2.4.8, 2.5.0, 2.5.1, 2.5.2, 2.5.3, 2.5.4, 2.5.5, 2.5.6, 2.5.7, 2.5.8, 3.0.0, 3.0.1, 3.0.2, 3.0.3, 3.0.4, 3.0.5, 3.0.6, 3.1.0, 3.2.0, 3.2.1, 3.2.2, 3.2.3, 3.2.4, 3.2.5, 4.0.0, 4.0.1, 4.0.2, 4.0.3 |
| retrofit_generator | 4.2.0, 5.0.0, 5.0.0+1, 6.0.0, 6.0.0+1, 6.0.0+2, 6.0.0+3, 7.0.0, 7.0.1, 7.0.1+1, 7.0.2, 7.0.3, 7.0.5, 7.0.6, 7.0.7, 7.0.8, 8.0.0, 8.0.1, 8.0.2, 8.0.3, 8.0.4, 8.0.5, 8.0.6, 8.1.0, 8.1.1, 8.1.2, 8.2.0, 8.2.1, 9.0.0, 9.1.0, 9.1.1, 9.1.2, 9.1.3, 9.1.4, 9.1.5, 9.1.7, 9.1.8, 9.1.9, 9.2.0, 9.3.0, 9.6.0, 9.7.0, 10.0.0, 10.0.1, 10.0.2, 10.0.4, 10.0.5, 10.0.6, 10.1.0, 10.1.1, 10.1.2, 10.1.3, 10.1.4, 10.2.0, 10.2.1, 10.2.3, 10.2.4, 10.2.5, 10.2.6, 10.2.7, 10.2.8, 10.2.9, 10.2.10, 10.2.11, 10.3.2, 10.3.3, 10.3.4 |
| envied_generator | 0.3.0+1, 0.3.0+2, 0.3.0+3, 0.5.0, 0.5.1, 0.5.2, 0.5.3, 0.5.4, 0.5.4+1, 1.0.0, 1.0.1, 1.1.0, 1.1.1, 1.2.0, 1.2.1, 1.3.0, 1.3.1, 1.3.2, 1.3.3, 1.3.4, 1.3.5, 1.3.6, 1.3.7, 1.3.8, 1.3.9, 1.3.10, 1.3.11 |
| json_serializable | 6.5.4, 6.6.0, 6.6.1, 6.6.2, 6.7.0, 6.7.1, 6.8.0, 6.9.0, 6.9.1, 6.9.2, 6.9.3, 6.9.4, 6.9.5, 6.10.0, 6.11.0, 6.11.1, 6.11.2, 6.11.3, 6.11.4, 6.12.0, 6.13.0, 6.13.1, 6.13.2, 6.14.0, 6.14.1, 6.15.0, 6.15.1, 6.15.2 |
| riverpod_generator | 2.3.0, 2.3.1, 2.3.2, 2.3.3, 2.3.5, 2.3.6, 2.3.7, 2.3.8, 2.3.9, 2.3.10, 2.3.11, 2.4.0, 2.4.2, 2.4.3, 2.4.4, 2.6.1, 2.6.2, 2.6.3, 2.6.4, 2.6.5, 3.0.0, 3.0.1, 3.0.2, 3.0.3, 4.0.0+1, 4.0.2, 4.0.3, 4.0.4, 4.0.7, 4.0.8, 4.0.9, 4.0.10 |
| mockito | 5.3.2, 5.4.0, 5.4.1, 5.4.2, 5.4.3, 5.4.4, 5.4.5, 5.4.6, 5.5.0, 5.5.1, 5.6.1, 5.6.3, 5.6.4, 5.6.5, 5.7.0, 5.8.0, 5.8.1, 5.9.0, 5.9.1 |
| injectable_generator | 2.2.0, 2.3.0, 2.4.0, 2.4.1, 2.4.2, 2.5.0, 2.5.1, 2.6.0, 2.6.1, 2.6.2, 2.7.0, 2.8.0, 2.8.1, 2.9.0, 2.9.1, 2.10.0, 2.11.0, 2.11.1, 2.12.0, 2.12.1, 3.0.0, 3.0.1, 3.0.2, 3.1.0, 3.1.1, 3.1.2, 3.1.3, 3.1.4 |
| flutter_gen_runner | 5.11.0, 5.12.0, 5.13.0, 5.13.0+1, 5.14.0, 5.14.1, 5.15.0, 5.15.1 |

- **Systems: macOS on Apple silicon, Windows on x64, and Linux on x64 and arm64**
  with glibc 2.30 or later, such as Debian 11 and Ubuntu 20.04. Not Alpine, Intel
  Macs or Windows on arm64.
- Only the generators that the project has run: none of them is required.
- The versions come from `pubspec.lock`. Any other version is an error.
- **Primary constructors** (Dart 3.13, `class User(final String name);`) are not
  supported yet, also with freezed 4: `drr` refuses a library that declares one
  and does not change its files.
- **Flutter 3.3 to 3.50** (Dart 2.18 to 3.14). The output is compared with the
  originals on Dart 2.18, 3.5, 3.7, 3.8, 3.10, 3.13 and 3.14. With an old
  dart_style, line breaks may differ.
- Other generators, such as auto_route_generator and drift_dev, still need
  `build_runner`.

**For AI agents:** [AGENTS.md](https://github.com/lovekid1997/dartrunner_r/blob/main/AGENTS.md)
says how to use it in a project, what each message means, and what to check
first.

## Install

In place of `build_runner`:

```sh
dart pub remove build_runner
dart pub add --dev dartrunner_r
```

Keep `build_runner` if the project also needs [other generators](#together-with-other-builders).

Or once for all projects:

```sh
dart pub global activate dartrunner_r
```

Keep the generators, such as `freezed` and `mockito`, in your `pubspec.yaml`:
their locked versions select the output.

## Use

Run `dart pub get` or `flutter pub get` first. Then, in the project:

| | In a project | Global |
|---|---|---|
| Write the files that changed | `dart run dartrunner_r build` | `drr build` |
| Compare, write nothing | `dart run dartrunner_r check` | `drr check` |

`check` exits with an error when a file differs.

Options:

- `--build-filter 'lib/src/**.dart'`: only outputs that match a glob.
- `--output <folder>`: write below another folder.
- `--sdk <folder>`: the Dart SDK. Default: the one of the Flutter version that
  the project uses, or else the one that runs this package.
- `--verbose`: list all files that changed, and the slowest libraries.
- `--quiet`: print only problems.
- `--no-cache`: link all code and reuse nothing. Slow. The outputs are the
  same.

The options in `build.yaml` are used, as with `build_runner`. The
[example](https://github.com/lovekid1997/dartrunner_r/blob/main/example/build.yaml)
shows them for all generators.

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

## Removing build_runner

Run `check` before and after you remove `build_runner`: the files should be the
same. After a `build_runner` older than 2.4.4, the request bodies of retrofit
[can differ](https://github.com/lovekid1997/dartrunner_r/blob/main/docs/SUPPORT.md#without-build_runner).

## Together with other builders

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

Only the code that an output can depend on is linked, and an output is reused
when its inputs are the same. The cache is in `~/Library/Caches/drr`, outside
of the project (`~/.cache/drr` on Linux, `%LOCALAPPDATA%\drr` on Windows). `DRR_CACHE` sets another folder.

## Differences from build_runner

- There is no `watch` yet.
- Outputs of a Dart file that was deleted stay. When a file only has no annotation
  any more, its output is deleted.
- With dart_style 2.2, a parameter with a function type and a trailing comma can
  have other line breaks.
- Unsupported code is an error with the name of the file. `drr` does not guess.
- Several generators can share one `.g.dart` file. `drr` refuses to write it
  when a generator that is not ported may write to it too.

## License

MIT. See `THIRD_PARTY_NOTICES.md` for the ported generators and
`THIRD_PARTY_LICENSES.txt` for the libraries in the program.
