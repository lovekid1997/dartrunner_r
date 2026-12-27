# How it works

1. `drr_core` reads `pubspec.lock` and `build.yaml`, and links the libraries
   with [dartr](https://github.com/orestesgaolin/dartr), a Rust port of the
   Dart analyzer. Only declarations are linked, not function bodies.
2. One crate for each generator, such as `drr_freezed`, reads the annotated
   classes and writes the code.
3. The result is formatted in the style of the locked dart_style and the
   language version: "short", or "tall" from Dart 3.7.

dartr describes itself as an experiment. It is pinned to one commit.

## Cache

`drr` links only the code that an output can depend on. It reuses an output
when its inputs are the same as in an earlier run.
[CORRECTNESS.md](CORRECTNESS.md) explains why this cannot change an output.

The cache is outside of the package, in one folder for each package:
`~/Library/Caches/drr` on macOS, `~/.cache/drr` on Linux and
`%LOCALAPPDATA%\drr` on Windows. `DRR_CACHE` sets another folder.

## Obfuscated values of envied

envied obfuscates with random keys, so two runs never give the same file.
`drr` first generates the file again with the keys that it already has. When
the result is identical, the file still matches `.env` and stays. Otherwise
`drr` makes new keys with the secure random numbers of the operating system.

Error messages name the field but never show a value.

## What it prints

`+` is a new file and `~` a file that changed. In a terminal, a short run only prints
the files and the last line. Colors are off without a terminal and with `NO_COLOR`.
`check` exits with an error when a file differs.

## Differences from build_runner

- There is no `watch` yet.
- Outputs of a Dart file that was deleted stay. When a file only has no annotation
  any more, its output is deleted.
- With dart_style 2.2, a parameter with a function type and a trailing comma can
  have other line breaks.
- After a `build_runner` older than 2.4.4, the request bodies of retrofit
  [can differ](SUPPORT.md#without-build_runner).
- Several generators can share one `.g.dart` file. `drr` refuses to write it when a
  generator that is not ported may write to it too.
