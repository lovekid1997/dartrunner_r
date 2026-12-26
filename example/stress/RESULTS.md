# Stress test results

Written by `tools/benchmark.py`.

| Computer |  |
|---|---|
| chip | Apple M1 Pro |
| performance cores | 6 |
| efficiency cores | 2 |
| RAM | 16 GB |
| macOS | 26.4 |
| Dart | 3.5.4 |
| drr | drr_cli 1.0.0 |
| git commit | 7260683 |

## Benchmark, size small (60 libraries, dart218)

**Warning: the machine was busy (load up to 17.8 on 8 cores). Times are not reliable.**

|  | build_runner | drr | build_runner / drr |
|---|---|---|---|
| Cold build, seconds | 9.33 (9.00 to 13.51) | 0.34 (0.33 to 0.34) | 27.7x |
| One class changed, seconds | 3.93 (3.91 to 3.95) | 0.27 (0.26 to 0.27) | 14.7x |
| Peak RAM, cold, MB (all processes) | 709 (704 to 720) | 91 (91 to 93) | 7.8x |
| Peak RAM, incremental, MB (all processes) | 369 (363 to 371) | 80 (80 to 82) | 4.6x |
| Largest single process, cold, MB | 704 (698 to 720) | 91 (91 to 93) | 7.7x |
| Output files | 56 | 56 identical, 0 equal values, 0 different, 0 missing, 0 extra |  |

Median (minimum to maximum) of 3 runs. Load average before each run: 13.8, 13.2, 13.2, 13.2, 17.8, 15.4, 15.4, 14.5, 14.5, 14.5, 13.5, 12.5.

### Accuracy: cold build

| Generator | Expected | Identical | Equal values | Different | Missing | Extra |
|---|---|---|---|---|---|---|
| freezed | 25 | 25 | 0 | 0 | 0 | 0 |
| retrofit | 17 | 17 | 0 | 0 | 0 | 0 |
| json_serializable | 14 | 14 | 0 | 0 | 0 | 0 |

### Accuracy: after the changes

| Generator | Expected | Identical | Equal values | Different | Missing | Extra |
|---|---|---|---|---|---|---|
| freezed | 25 | 25 | 0 | 0 | 0 | 0 |
| retrofit | 17 | 17 | 0 | 0 | 0 | 0 |
| json_serializable | 14 | 14 | 0 | 0 | 0 | 0 |

## Benchmark, size small (70 libraries, dart35)

**Warning: the machine was busy (load up to 12.2 on 8 cores). Times are not reliable.**

|  | build_runner | drr | build_runner / drr |
|---|---|---|---|
| Cold build, seconds | 10.57 (10.51 to 14.16) | 0.44 (0.44 to 0.45) | 23.8x |
| One class changed, seconds | 5.39 (5.35 to 5.51) | 0.33 (0.32 to 0.33) | 16.5x |
| Peak RAM, cold, MB (all processes) | 599 (596 to 609) | 99 (97 to 102) | 6.1x |
| Peak RAM, incremental, MB (all processes) | 438 (426 to 447) | 89 (88 to 90) | 4.9x |
| Largest single process, cold, MB | 599 (596 to 609) | 99 (97 to 102) | 6.1x |
| Output files | 67 | 65 identical, 2 equal values, 0 different, 0 missing, 0 extra |  |

Median (minimum to maximum) of 3 runs. Load average before each run: 12.2, 10.8, 10.8, 11.3, 10.9, 10.0, 10.0, 9.5, 9.5, 9.5, 8.9, 10.1.

### Accuracy: cold build

| Generator | Expected | Identical | Equal values | Different | Missing | Extra |
|---|---|---|---|---|---|---|
| freezed | 27 | 27 | 0 | 0 | 0 | 0 |
| retrofit | 17 | 17 | 0 | 0 | 0 | 0 |
| envied | 5 | 5 | 0 | 0 | 0 | 0 |
| envied (random keys) | 2 | 0 | 2 | 0 | 0 | 0 |
| json_serializable | 16 | 16 | 0 | 0 | 0 | 0 |

### Accuracy: after the changes

| Generator | Expected | Identical | Equal values | Different | Missing | Extra |
|---|---|---|---|---|---|---|
| freezed | 27 | 27 | 0 | 0 | 0 | 0 |
| retrofit | 17 | 17 | 0 | 0 | 0 | 0 |
| envied | 5 | 5 | 0 | 0 | 0 | 0 |
| envied (random keys) | 2 | 0 | 2 | 0 | 0 | 0 |
| json_serializable | 16 | 16 | 0 | 0 | 0 | 0 |

## Benchmark, size medium (449 libraries, dart35)

**Warning: the machine was busy (load up to 11.4 on 8 cores). Times are not reliable.**

|  | build_runner | drr | build_runner / drr |
|---|---|---|---|
| Cold build, seconds | 26.46 (23.84 to 29.63) | 1.31 (1.10 to 1.58) | 20.2x |
| One class changed, seconds | 5.65 (5.54 to 5.69) | 0.47 (0.46 to 0.51) | 12.0x |
| Peak RAM, cold, MB (all processes) | 1010 (1009 to 1019) | 218 (217 to 218) | 4.6x |
| Peak RAM, incremental, MB (all processes) | 455 (454 to 457) | 146 (142 to 147) | 3.1x |
| Largest single process, cold, MB | 1010 (1009 to 1019) | 218 (217 to 218) | 4.6x |
| Output files | 451 | 438 identical, 13 equal values, 0 different, 0 missing, 0 extra |  |

Median (minimum to maximum) of 3 runs. Load average before each run: 6.1, 8.6, 8.6, 8.6, 9.9, 8.7, 9.5, 10.4, 10.4, 10.4, 11.4, 10.9.

### Accuracy: cold build

| Generator | Expected | Identical | Equal values | Different | Missing | Extra |
|---|---|---|---|---|---|---|
| freezed | 186 | 186 | 0 | 0 | 0 | 0 |
| retrofit | 101 | 101 | 0 | 0 | 0 | 0 |
| envied | 37 | 37 | 0 | 0 | 0 | 0 |
| envied (random keys) | 13 | 0 | 13 | 0 | 0 | 0 |
| json_serializable | 114 | 114 | 0 | 0 | 0 | 0 |

### Accuracy: after the changes

| Generator | Expected | Identical | Equal values | Different | Missing | Extra |
|---|---|---|---|---|---|---|
| freezed | 186 | 186 | 0 | 0 | 0 | 0 |
| retrofit | 101 | 101 | 0 | 0 | 0 | 0 |
| envied | 37 | 37 | 0 | 0 | 0 | 0 |
| envied (random keys) | 13 | 0 | 13 | 0 | 0 | 0 |
| json_serializable | 114 | 114 | 0 | 0 | 0 | 0 |

## Benchmark, size large (1637 libraries, dart35)

**Warning: the machine was busy (load up to 14.7 on 8 cores). Times are not reliable.**

|  | build_runner | drr | build_runner / drr |
|---|---|---|---|
| Cold build, seconds | 75.59 (69.00 to 77.09) | 3.86 (3.09 to 3.86) | 19.6x |
| One class changed, seconds | 5.92 (5.82 to 6.02) | 0.81 (0.80 to 0.84) | 7.3x |
| Peak RAM, cold, MB (all processes) | 2548 (2512 to 2582) | 627 (624 to 632) | 4.1x |
| Peak RAM, incremental, MB (all processes) | 511 (496 to 522) | 332 (329 to 334) | 1.5x |
| Largest single process, cold, MB | 2548 (2512 to 2582) | 627 (624 to 632) | 4.1x |
| Output files | 1653 | 1607 identical, 46 equal values, 0 different, 0 missing, 0 extra |  |

Median (minimum to maximum) of 3 runs. Load average before each run: 11.7, 14.3, 14.3, 14.7, 11.5, 10.9, 10.5, 11.3, 12.1, 12.1, 12.5, 12.8.

### Accuracy: cold build

| Generator | Expected | Identical | Equal values | Different | Missing | Extra |
|---|---|---|---|---|---|---|
| freezed | 684 | 684 | 0 | 0 | 0 | 0 |
| retrofit | 365 | 365 | 0 | 0 | 0 | 0 |
| envied | 136 | 136 | 0 | 0 | 0 | 0 |
| envied (random keys) | 46 | 0 | 46 | 0 | 0 | 0 |
| json_serializable | 422 | 422 | 0 | 0 | 0 | 0 |

### Accuracy: after the changes

| Generator | Expected | Identical | Equal values | Different | Missing | Extra |
|---|---|---|---|---|---|---|
| freezed | 684 | 684 | 0 | 0 | 0 | 0 |
| retrofit | 365 | 365 | 0 | 0 | 0 | 0 |
| envied | 136 | 136 | 0 | 0 | 0 | 0 |
| envied (random keys) | 46 | 0 | 46 | 0 | 0 | 0 |
| json_serializable | 422 | 422 | 0 | 0 | 0 | 0 |

## Every version, size small

| Dart | Versions | Identical | Equal values | Different | Missing | Note |
|---|---|---|---|---|---|---|
| 3.5 | freezed 2.2.0, retrofit 4.2.0, envied 1.0.0, json 6.5.4 | 61 | 2 | 0 | 0 (0 json) |  |
| 3.5 | freezed 2.2.1, retrofit 5.0.0, envied 1.0.1, json 6.6.0 | 64 | 2 | 0 | 0 (0 json) |  |
| 3.5 | freezed 2.3.0, retrofit 5.0.0+1, envied 1.1.0, json 6.6.1 | 64 | 2 | 0 | 0 (0 json) |  |
| 3.5 | freezed 2.3.1, retrofit 6.0.0, envied 1.1.1, json 6.6.2 | 64 | 2 | 0 | 0 (0 json) |  |
| 3.5 | freezed 2.3.2, retrofit 6.0.0+1, envied 0.5.2, json 6.7.0 | 63 | 2 | 0 | 0 (0 json) |  |
| 3.5 | freezed 2.3.3, retrofit 6.0.0+2, envied 0.5.3, json 6.7.1 | 63 | 2 | 0 | 0 (0 json) |  |
| 3.5 | freezed 2.3.4, retrofit 6.0.0+3, envied 0.5.4, json 6.8.0 | 63 | 2 | 0 | 0 (0 json) |  |
| 3.5 | freezed 2.3.5, retrofit 7.0.0, envied 0.5.4+1 | 41 | 2 | 0 | 0 (0 json) | left out: json_serializable.  |
| 3.5 | freezed 2.4.1, retrofit 7.0.1, envied 0.5.0, json 6.5.4 | 61 | 2 | 0 | 0 (0 json) |  |
| 3.5 | freezed 2.4.2 | 21 | 0 | 0 | 0 (0 json) | left out: json_serializable, envied_generator, retrofit_generator.  |
| 3.5 | freezed 2.4.3 | 21 | 0 | 0 | 0 (0 json) | left out: json_serializable, envied_generator, retrofit_generator.  |
| 3.5 | freezed 2.4.4, retrofit 7.0.3 | 38 | 0 | 0 | 0 (0 json) | left out: json_serializable, envied_generator.  |
| 3.5 | freezed 2.4.5, retrofit 7.0.5, envied 0.3.0+3, json 6.7.0 | 64 | 2 | 0 | 0 (0 json) |  |
| 3.5 | freezed 2.4.6, retrofit 7.0.6, envied 1.0.0, json 6.7.1 | 65 | 2 | 0 | 0 (0 json) |  |
| 3.5 | freezed 2.4.7, retrofit 7.0.7, envied 1.0.1, json 6.8.0 | 65 | 2 | 0 | 0 (0 json) |  |
| 3.5 | freezed 2.4.8, retrofit 7.0.8, envied 1.1.0, json 6.9.0 | 65 | 2 | 0 | 0 (0 json) |  |
| 3.5 | freezed 2.5.0, retrofit 8.0.0, envied 1.1.1, json 6.5.4 | 64 | 2 | 0 | 0 (0 json) |  |
| 3.5 | freezed 2.5.1, retrofit 8.0.1, envied 0.5.2, json 6.6.0 | 66 | 2 | 0 | 0 (0 json) |  |
| 3.5 | freezed 2.5.2, retrofit 8.0.2, envied 0.5.3, json 6.6.1 | 66 | 2 | 0 | 0 (0 json) |  |
| 3.5 | freezed 2.5.3, retrofit 8.0.3, envied 0.5.4 | 44 | 2 | 0 | 0 (0 json) | left out: json_serializable.  |
| 3.5 | freezed 2.5.4, retrofit 8.0.4, envied 0.5.4+1 | 44 | 2 | 0 | 0 (0 json) | left out: json_serializable.  |
| 3.5 | freezed 2.5.5, retrofit 8.0.5, envied 0.5.0, json 6.7.1 | 66 | 2 | 0 | 0 (0 json) |  |
| 3.5 | freezed 2.5.6, retrofit 8.0.6, envied 0.5.1, json 6.8.0 | 66 | 2 | 0 | 0 (0 json) |  |
| 3.5 | freezed 2.5.7, retrofit 8.1.0 | 40 | 0 | 0 | 0 (0 json) | left out: json_serializable, envied_generator.  |
| 3.5 | freezed 2.2.0, retrofit 8.1.1, envied 0.3.0+2, json 6.5.4 | 62 | 2 | 0 | 0 (0 json) |  |
| 3.5 | freezed 2.2.1, retrofit 8.1.2, envied 0.3.0+3, json 6.6.0 | 65 | 2 | 0 | 0 (0 json) |  |
| 3.5 | freezed 2.3.0, retrofit 8.2.0, envied 1.0.0, json 6.6.1 | 66 | 2 | 0 | 0 (0 json) |  |
| 3.5 | freezed 2.3.1, retrofit 8.2.1, envied 1.0.1, json 6.6.2 | 66 | 2 | 0 | 0 (0 json) |  |
| 3.5 | freezed 2.3.2 | 20 | 0 | 0 | 0 (0 json) | left out: json_serializable, envied_generator, retrofit_generator.  |
| 3.5 | freezed 2.3.3 | 20 | 0 | 0 | 0 (0 json) | left out: json_serializable, envied_generator, retrofit_generator.  |
| 3.5 | freezed 2.3.4 | 20 | 0 | 0 | 0 (0 json) | left out: json_serializable, envied_generator, retrofit_generator.  |
| 3.5 | freezed 2.3.5 | 20 | 0 | 0 | 0 (0 json) | left out: json_serializable, envied_generator, retrofit_generator.  |
| 3.5 | freezed 2.4.1 | 21 | 0 | 0 | 0 (0 json) | left out: json_serializable, envied_generator, retrofit_generator.  |
| 3.5 | freezed 2.4.2, retrofit 9.1.4, envied 0.5.4+1 | 44 | 2 | 0 | 0 (0 json) | left out: json_serializable.  |
| 3.5 | freezed 2.4.3, retrofit 9.1.5, envied 0.5.0 | 44 | 2 | 0 | 0 (0 json) | left out: json_serializable.  |
| 2.18 | freezed 2.2.0, retrofit 4.2.0, envied 0.3.0+3, json 6.5.4 | 60 | 2 | 0 | 0 (0 json) |  |
| 2.18 | freezed 2.2.1, retrofit 5.0.0, envied 0.3.0+3, json 6.6.0 | 63 | 2 | 0 | 0 (0 json) |  |
| 2.18 | freezed 2.3.0, retrofit 5.0.0+1, envied 0.3.0+3, json 6.6.1 | 63 | 2 | 0 | 0 (0 json) |  |
| 2.18 | freezed 2.3.1, retrofit 6.0.0, envied 0.3.0+3, json 6.5.4 | 60 | 2 | 0 | 0 (0 json) |  |
| 2.18 | freezed 2.3.2, retrofit 6.0.0+1, envied 0.3.0+3, json 6.6.0 | 63 | 2 | 0 | 0 (0 json) |  |
| 2.18 | freezed 2.3.3, retrofit 6.0.0+2, envied 0.3.0+3, json 6.6.1 | 63 | 2 | 0 | 0 (0 json) |  |
| 2.18 | freezed 2.2.0, retrofit 6.0.0+3, envied 0.3.0+3, json 6.5.4 | 60 | 2 | 0 | 0 (0 json) |  |
| 3.5 | json 6.9.0 | 15 | 0 | 0 | 0 (0 json) |  |
| 3.5 | json 6.6.0 | 15 | 0 | 0 | 0 (0 json) |  |
| 3.5 | envied 0.5.1 | 4 | 2 | 0 | 0 (0 json) |  |
| 3.5 | retrofit 7.0.1+1 | 17 | 0 | 0 | 0 (0 json) |  |
| 3.5 | json 6.6.1 | 15 | 0 | 0 | 0 (0 json) |  |
| 3.5 | envied 0.3.0+1 | 4 | 2 | 0 | 0 (0 json) |  |
| 3.5 | retrofit 7.0.2 | 17 | 0 | 0 | 0 (0 json) |  |
| 3.5 | json 6.6.2 | 15 | 0 | 0 | 0 (0 json) |  |
| 3.5 | envied 0.3.0+2 | 4 | 2 | 0 | 0 (0 json) |  |
| 3.5 | json 6.6.2 | 15 | 0 | 0 | 0 (0 json) |  |
| 3.5 | json 6.7.0 | 15 | 0 | 0 | 0 (0 json) |  |
| 3.5 | json 6.9.0 | 15 | 0 | 0 | 0 (0 json) |  |
| 3.5 | envied 0.3.0+1 | 4 | 2 | 0 | 0 (0 json) |  |
| 3.5 | json 6.7.0 | 15 | 0 | 0 | 0 (0 json) |  |
| 3.5 | envied 1.1.0 | 5 | 2 | 0 | 0 (0 json) |  |
| 3.5 | retrofit 9.0.0 | 19 | 0 | 0 | 0 (0 json) |  |
| 3.5 | json 6.7.1 | 15 | 0 | 0 | 0 (0 json) |  |
| 3.5 | envied 1.1.1 | 5 | 2 | 0 | 0 (0 json) |  |
| 3.5 | retrofit 9.1.0 | 19 | 0 | 0 | 0 (0 json) |  |
| 3.5 | json 6.8.0 | 15 | 0 | 0 | 0 (0 json) |  |
| 3.5 | envied 0.5.2 | 4 | 2 | 0 | 0 (0 json) |  |
| 3.5 | retrofit 9.1.1 | 19 | 0 | 0 | 0 (0 json) |  |
| 3.5 | json 6.9.0 | 15 | 0 | 0 | 0 (0 json) |  |
| 3.5 | envied 0.5.3 | 4 | 2 | 0 | 0 (0 json) |  |
| 3.5 | retrofit 9.1.2 | 19 | 0 | 0 | 0 (0 json) |  |
| 3.5 | json 6.5.4 | 14 | 0 | 0 | 0 (0 json) |  |
| 3.5 | envied 0.5.4 | 4 | 2 | 0 | 0 (0 json) |  |
| 3.5 | retrofit 9.1.3 | 19 | 0 | 0 | 0 (0 json) |  |
| 3.5 | json 6.6.0 | 15 | 0 | 0 | 0 (0 json) |  |
| 3.5 | json 6.6.1 | 15 | 0 | 0 | 0 (0 json) |  |


## How to read this

- Cold: without `.dart_tool/build` and without outputs, so build_runner also compiles its build script.
- Peak RAM: the sum of the resident memory of all processes, sampled about every 100 ms with `ps`, the same way for both. Shared pages are counted once for each process. A very short run has few samples.
- Largest single process: `maximum resident set size` of `/usr/bin/time -l`.
- Equal values: envied without `randomSeed` uses new keys in each run. The files are not identical, but the decoded values and the rest of the code are the same.
- Date: 2026-12-26.
