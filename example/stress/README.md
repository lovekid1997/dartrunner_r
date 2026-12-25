# Stress test

A large package that uses every generator of `drr`, and a benchmark against
Dart's `build_runner`. It measures build time and peak RAM and compares every
generated file.

## Run

From the root of the repository, with the Dart SDKs listed in
`local/sdks.json` (`{"3.5": "/path/to/dart-sdk"}`) or given with `--sdk`:

```sh
cargo build --release
python3 tools/benchmark.py --size medium
```

The report is written to `RESULTS.md` in this folder. Use a quiet machine.

Sizes are `small`, `medium` and `large`, about 50, 400 and 1500 libraries.

## More

```sh
python3 tools/benchmark.py --all-versions --size small   # every listed version
python3 tools/benchmark.py --all-versions --dry-run      # only resolve them
python3 tools/benchmark.py --all-tags                    # every release tag
python3 tools/benchmark.py --without json                # no json_serializable
python3 tools/stress.py --size small                     # only write the package
```

## Layout

- `lib/showcase/`: small hand-written examples for each generator.
  Lines from `//#if feature` to `//#endif` are only in packages whose versions
  support the feature.
- `profiles/`: the Dart and generator versions of a package.
- `../../tools/stress.py`: writes the large package, the same every time.
