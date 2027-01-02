# dartrunner_r

[![pub](https://img.shields.io/pub/v/dartrunner_r?color=0175C2&logo=dart&logoColor=white)](https://pub.dev/packages/dartrunner_r)
[![CI](https://github.com/lovekid1997/dartrunner_r/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/lovekid1997/dartrunner_r/actions/workflows/ci.yml?query=branch%3Amain)
[![Flutter 3.3 to 3.50](https://img.shields.io/badge/Flutter-3.3%20to%203.50-02569B?logo=flutter&logoColor=white)](https://github.com/lovekid1997/dartrunner_r/blob/main/docs/SUPPORT.md#dart-and-flutter)
[![Written in Rust](https://img.shields.io/badge/written%20in-Rust-B7410E?logo=rust&logoColor=white)](https://github.com/lovekid1997/dartrunner_r/blob/main/docs/HOW_IT_WORKS.md)
[![License: MIT](https://img.shields.io/badge/license-MIT-2EA44F)](https://github.com/lovekid1997/dartrunner_r/blob/main/LICENSE)

**The same generated code as `build_runner`, in seconds.** The generators are ported
to Rust and write the same files as the originals, compared on more than 300 open
source packages.

### 🏆 761 s → 13.6 s in the CI of a real production app

A Flutter app with about 400 generated files. The code generation step of its Docker
build went from **almost 13 minutes to 14 seconds**, without a cache.

| | build_runner | dartrunner_r | |
|---|---:|---:|---|
| **Real production app, in CI** | 761 s | **13.6 s** | 🏆 **56x** |
| Package with 511 generated files | 22.5 s | **0.6 s** | 🚀 over 30x |
| Sample with 1637 libraries | 75.6 s | **3.9 s** | 🚀 20x |
| One class changed in that sample | 5.9 s | **0.8 s** | ⚡ 7x |

CI: one run of each on 4 vCPU. The others: median of 3 runs on an Apple M1 Pro.
[How this was measured](https://github.com/lovekid1997/dartrunner_r/blob/main/docs/BENCHMARK.md), with versions and RAM.

## Start

```sh
dart pub add --dev dartrunner_r
dart run dartrunner_r check   # compares, writes nothing
dart run dartrunner_r build   # writes the files that changed
```

> [!TIP]
> Run `check` first, while your generated files are current. When it reports no
> difference, you can remove `build_runner`, unless
> [other builders](#together-with-other-builders) need it.

Keep the generators, such as `freezed`, in your `pubspec.yaml`: their locked versions
select the output. `build.yaml` is used as before
([all options](https://github.com/lovekid1997/dartrunner_r/blob/main/example/build.yaml)).

## What it prints

```
drr 1.7.0 · my_app
freezed 4.0.3 · json_serializable 6.15.2

  ✓ Read       168 files        21 ms
  ✓ Analyzed   53 libraries     145 ms
  ✓ Generated  53 libraries     160 ms
  ✓ Analyzed   5 libraries      206 ms  with generated code
  ✓ Generated  5 libraries      126 ms  with generated code

  ~ lib/own/mixed.freezed.dart
  + lib/own/unions.freezed.dart

✓ 1 changed, 1 new, 56 unchanged in 714 ms
```

- **The generators** of your project, with the versions from `pubspec.lock`.
- **Each step** with its time, so that you see what is slow. `--verbose` also lists the
  slowest libraries.
- **Only the files that changed:** 🟢 `+` is new, 🟡 `~` has other content.
- **One line at the end.** The next run without changes: `✓ Up to date · 58 files in 60 ms`.

An error names the file and the reason. The other files are still written:

```
✗ lib/user.freezed.dart
  class User: the parameter `age` is not cloneable. Make `age` optional, or make
  sure `this.age` is accessible

✗ lib/order.g.dart
  syntax error in lib/order.dart, line 4: A function body must be provided.

✗ 2 failed, 2 new in 248 ms
```

## Compared with build_runner

| | build_runner | dartrunner_r |
|---|---|---|
| Generated code | the original | ✅ the same files |
| A build script to compile first | yes | ✅ none: a native program |
| Compare without writing | `--only-check`, in new versions | ✅ `check`, with all versions |
| Generators | all | the 10 below |
| `watch` | ✅ yes | ❌ not yet |
| Outputs of a Dart file that you delete | deleted | they stay |
| Code that is not supported | — | an error, and the file is not changed |
| `.g.dart` shared with [another builder](https://github.com/lovekid1997/dartrunner_r/blob/main/docs/OTHER_BUILDERS.md) | ✅ merged | an error, so that no code is lost |

[Smaller differences](https://github.com/lovekid1997/dartrunner_r/blob/main/docs/HOW_IT_WORKS.md#differences-from-build_runner), such as line
breaks with an old dart_style.

## Supported

| Generator | Versions |
|---|---|
| [freezed](https://pub.dev/packages/freezed) | 2.2.0 to 4.0.3 |
| [json_serializable](https://pub.dev/packages/json_serializable) | 6.5.4 to 6.15.2 |
| [retrofit_generator](https://pub.dev/packages/retrofit_generator) | 4.2.0 to 10.3.4 |
| [riverpod_generator](https://pub.dev/packages/riverpod_generator) | 2.3.0 to 4.0.10 |
| [mockito](https://pub.dev/packages/mockito) | 5.3.2 to 5.9.1 |
| [injectable_generator](https://pub.dev/packages/injectable_generator) | 2.2.0 to 3.1.4 |
| [auto_route_generator](https://pub.dev/packages/auto_route_generator) | 9.0.0 to 10.7.0 |
| [go_router_builder](https://pub.dev/packages/go_router_builder) | 4.0.0 to 4.5.5 |
| [envied_generator](https://pub.dev/packages/envied_generator) | 0.3.0+1 to 1.3.11 |
| [hive_generator](https://pub.dev/packages/hive_generator) | 2.0.0 and 2.0.1 |
| [hive_ce_generator](https://pub.dev/packages/hive_ce_generator) | 1.8.0 to 1.13.2 |
| [flutter_gen_runner](https://pub.dev/packages/flutter_gen_runner) | 5.11.0 to 5.15.1 |

A few versions in these ranges are missing: see the
[exact lists](https://github.com/lovekid1997/dartrunner_r/blob/main/docs/SUPPORT.md#generators).

- ✅ macOS on Apple silicon, Windows x64, Linux x64 and arm64 (glibc 2.30 or later)
- ❌ Intel Macs, Windows on arm64, Alpine

**Primary constructors** (Dart 3.13, `class User(final String name);`) are supported
with freezed 4, json_serializable, riverpod_generator, retrofit_generator, mockito,
injectable_generator, auto_route_generator, go_router_builder, hive_ce_generator and envied_generator. They need a recent
version of the generator: see the [exact versions](https://github.com/lovekid1997/dartrunner_r/blob/main/docs/SUPPORT.md#dart-and-flutter).

If `drr` does not support your code or a version, it reports an error and leaves the
file as it is. It never guesses.

## Together with other builders

Do you also use built_value_generator, drift_dev or another builder? Keep
`build_runner` for it, with a configuration of its own, so that **each file has only
one writer**. Leave `build.yaml` as it is, and add `build.others.yaml`:

```yaml
targets:
  $default:
    builders:
      # Turn off those of your project that dartrunner_r runs:
      freezed: {enabled: false}
      json_serializable: {enabled: false}
      # Always turn this one off:
      source_gen:combining_builder: {enabled: false}
      # Copy the options of your other builders from build.yaml.
```

```sh
dart run dartrunner_r build
dart run build_runner build --config=others --delete-conflicting-outputs
```

> [!IMPORTANT]
> Without `--config=others`, both tools write the same files. On a clean CI runner,
> an older `build_runner` then stops with "conflicting outputs".
> `--delete-conflicting-outputs` only hides that. Here, it is for the files of your
> other builders.

After the first run with `--config=others`, run `dartrunner_r` once more: `build_runner`
deletes the files that it wrote before.
[More about this](https://github.com/lovekid1997/dartrunner_r/blob/main/docs/OTHER_BUILDERS.md), with the names of all builders.

## Options

| Option | |
|---|---|
| `--build-filter 'lib/src/**.dart'` | only outputs that match a glob |
| `--output <folder>` | write below another folder |
| `--sdk <folder>` | another Dart SDK |
| `--verbose`, `--quiet` | print more, or only problems |
| `--no-cache` | reuse nothing: slow, with the same outputs |

There is no `watch` yet. For all projects at once:
`dart pub global activate dartrunner_r`, then `drr build`.

## More

- 📋 [What is supported](https://github.com/lovekid1997/dartrunner_r/blob/main/docs/SUPPORT.md), [differences from
  build_runner](https://github.com/lovekid1997/dartrunner_r/blob/main/docs/HOW_IT_WORKS.md#differences-from-build_runner), and [oddities of the originals](https://github.com/lovekid1997/dartrunner_r/blob/main/QUIRKS.md)
- ⚙️ [How it works](https://github.com/lovekid1997/dartrunner_r/blob/main/docs/HOW_IT_WORKS.md), and [why the cache is safe](https://github.com/lovekid1997/dartrunner_r/blob/main/docs/CORRECTNESS.md)
- 🤖 [For AI agents](https://github.com/lovekid1997/dartrunner_r/blob/main/AGENTS.md): use in a project, and what each message means
- 🛠️ [Contributing](https://github.com/lovekid1997/dartrunner_r/blob/main/CONTRIBUTING.md) · 📝 [Changelog](https://github.com/lovekid1997/dartrunner_r/blob/main/CHANGELOG.md)
- 🐛 [Report a difference](https://github.com/lovekid1997/dartrunner_r/issues), with your
  generator versions

The Dart analyzer in Rust is [dartr](https://github.com/orestesgaolin/dartr) by
orestesgaolin. MIT license, [notices for the ported code](https://github.com/lovekid1997/dartrunner_r/blob/main/THIRD_PARTY_NOTICES.md).
