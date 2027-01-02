# Contributing

## Branches

`main` is the latest release, and each release has a tag. This repository
starts with 0.3.2: the older releases in the table are only in the changelog.

| Release | Flutter, tested | freezed | retrofit_generator | envied_generator | json_serializable | riverpod_generator, mockito, injectable_generator |
|---|---|---|---|---|---|---|
| `v0.1.0` | 3.24, 3.29, 3.38 | 2.5.2 | 7.0.8 | 1.1.1 | | |
| `v0.2.0` | also 3.3 | 2.2.0, 2.5.2 | 4.2.0, 7.0.8 | 1.1.1 | | |
| `v0.3.0` | 3.3, 3.24 | 2.2.0 to 2.5.7 | 4.2.0 to 9.1.5 | 0.3.0+1 to 1.1.1 | 6.5.4 to 6.9.0 | |
| `v0.4.0` | 3.24 | same | same | same | same | 2.3.0 to 2.6.3, 5.3.2 to 5.4.4, 2.2.0 to 2.6.2 |
| `v0.5.0` | 3.24 | same | same | same | same | same |
| `v1.0.0` | 3.24 | same | same | same | same | same |
| `v1.1.0` | 3.24, 3.29, 3.38 | 2.2.0 to 3.2.5 | 4.2.0 to 10.3.4 | 0.3.0+1 to 1.3.11 | 6.5.4 to 6.14.1 | 2.3.0 to 4.0.4, 5.3.2 to 5.6.4, 2.2.0 to 3.0.2 |
| `v1.1.1` | same | same | same | same | same | same |
| `v1.2.0` | same | same | same | same | same | same |
| `v1.3.0` | same | same | same | same | same | same, and flutter_gen_runner 5.11.0 to 5.15.1 |
| `v1.4.0` | and 3.47, 3.50 | 2.2.0 to 4.0.3 | same, all | same | 6.5.4 to 6.15.2 | 2.3.0 to 4.0.10, 5.3.2 to 5.9.1, 2.2.0 to 3.1.4 |
| `v1.4.1` | same | same | same | same | same | same |
| `v1.4.2` | same | same | same | same | same | same |
| `v1.4.3` | same | same | same | same | same | same |
| `v1.5.0` | same | same | same | same | same | same, and hive_generator 2.0.0 to 2.0.1, hive_ce_generator 1.8.0 to 1.13.2 |
| `v1.6.0` | same | same | same | same | same | same, all with primary constructors |
| `v1.6.1` | same | same | same | same | same | same |
| `v1.7.0` | same | same | same | same | same | same, and auto_route_generator 9.0.0 to 10.7.0 |
| `v1.8.0` | same | same | same | same | same | same, and go_router_builder 4.0.0 to 4.5.5 |

- New work goes into a branch `release/vX.Y.Z`. It starts with `release/`
  because a branch and a tag with the same name are ambiguous for git.
- A newer release also supports everything that an older one supports.

## Release

1. Set the version in `Cargo.toml` and `pub/pubspec.yaml`, and describe it in
   `CHANGELOG.md` and in the table above.
2. Run the checks of [docs/PORTING.md](docs/PORTING.md) and the version matrix.
3. Open a pull request. When its CI run is green, `tools/release.sh ready <run>`
   builds the package from the programs of that run, and tries to publish it.
4. Merge, and run `tools/release.sh publish <run>` on `main`: it tags and publishes.
5. Start the next `release/vX.Y.Z` branch from `main`.

## Add a version of a generator

See [docs/PORTING.md](docs/PORTING.md).

## Build and run

```sh
cargo build --release
target/release/drr check path/to/package
```

## Tests

The fixtures need `dart pub get` with the Dart version in `pubspec.lock`: 2.18 for
`freezed_2_2`, `retrofit_4_2` and `envied_0_3`, 3.10 or 3.13 for those of the newest
generators, and 3.5 for the others.

```sh
git config core.hooksPath .githooks
export FLUTTER_ROOT=$PWD/fixtures/flutter_sdk_stub   # only a version number
for f in fixtures/*/pubspec.lock; do
  (cd "$(dirname "$f")" && dart pub get)
done
cargo test --release
```

While working, `cargo test --profile quick -j 4` builds much less after a change.

The expected files in `fixtures/` come from the original generator. To write
them again:

```sh
cd fixtures/freezed_2_5   # or another fixture
DRR_FIXTURE_VAR='from the system' dart run build_runner build --delete-conflicting-outputs
```

[example/stress](example/stress) is a large package that uses four generators,
with a benchmark against `build_runner`.
