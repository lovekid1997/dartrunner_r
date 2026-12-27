# Benchmark

Measured with [tools/benchmark.py](../tools/benchmark.py) and on real packages.

## Sample packages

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

## The newest versions

Two packages from pub.dev with freezed 4.0.3, json_serializable 6.15.2,
retrofit_generator 10.3.4 and Dart 3.13.7, on the same computer. Median of 3 runs
without outputs and caches.

| | build_runner 2.17 | drr 1.4.0 | |
|---|---|---|---|
| kreuzberg_cloud_sdk, 246 files | 22.6 s | 0.6 s | over 30x faster |
| fluxer_dart, 511 files | 22.5 s | 0.6 s | over 30x faster |

All 757 files were the same.

## A real app in CI

The code generation step of the Docker build of a Flutter app, with about 400
generated files, no cache, and freezed, retrofit and envied. A Linux virtual
machine with 4 vCPU and 16 GB RAM.

| | build_runner 2.4.9 | dartrunner_r 0.3.3 | |
|---|---|---|---|
| Code generation step | 761 s | 13.6 s | 56x faster |

One run of each, a few hours apart. The machine was slower in the first run:
steps that did not change took 1.4x to 1.6x longer in it.
