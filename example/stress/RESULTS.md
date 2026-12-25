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
| drr | drr_cli 0.3.1 |
| git commit | e8ff376 with local changes in crates |

## Benchmark, size small (60 libraries, dart218)

**Warning: the machine was busy (load up to 11.2 on 8 cores). Times are not reliable.**

|  | build_runner | drr | build_runner / drr |
|---|---|---|---|
| Cold build, seconds | 16.52 | 0.40 | 41.1x |
| One class changed, seconds | 4.61 | 0.29 | 15.6x |
| Peak RAM, cold, MB (all processes) | 774 | 87 | 8.8x |
| Peak RAM, incremental, MB (all processes) | 378 | 83 | 4.6x |
| Largest single process, cold, MB | 708 | 87 | 8.1x |
| Output files | 56 | 56 identical, 0 equal values, 0 different, 0 missing, 0 extra |  |

Median (minimum to maximum) of 1 runs. Load average before each run: 10.2, 10.0, 10.0, 11.2.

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

**Warning: the machine was busy (load up to 10.2 on 8 cores). Times are not reliable.**

|  | build_runner | drr | build_runner / drr |
|---|---|---|---|
| Cold build, seconds | 16.26 | 0.53 | 30.9x |
| One class changed, seconds | 6.49 | 0.34 | 19.0x |
| Peak RAM, cold, MB (all processes) | 620 | 97 | 6.4x |
| Peak RAM, incremental, MB (all processes) | 444 | 87 | 5.1x |
| Largest single process, cold, MB | 620 | 97 | 6.4x |
| Output files | 67 | 65 identical, 2 equal values, 0 different, 0 missing, 0 extra |  |

Median (minimum to maximum) of 1 runs. Load average before each run: 9.0, 8.8, 8.8, 10.2.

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

**Warning: the machine was busy (load up to 19.6 on 8 cores). Times are not reliable.**

|  | build_runner | drr | build_runner / drr |
|---|---|---|---|
| Cold build, seconds | 24.08 (23.98 to 27.99) | 1.19 (1.17 to 1.30) | 20.3x |
| One class changed, seconds | 5.97 (5.95 to 5.98) | 0.42 (0.42 to 0.43) | 14.1x |
| Peak RAM, cold, MB (all processes) | 1012 (1010 to 1024) | 219 (219 to 220) | 4.6x |
| Peak RAM, incremental, MB (all processes) | 453 (453 to 463) | 133 (132 to 136) | 3.4x |
| Largest single process, cold, MB | 1012 (1010 to 1024) | 219 (219 to 220) | 4.6x |
| Output files | 451 | 438 identical, 13 equal values, 0 different, 0 missing, 0 extra |  |

Median (minimum to maximum) of 3 runs. Load average before each run: 15.1, 17.4, 17.4, 17.4, 16.9, 14.1, 14.1, 14.9, 14.9, 14.9, 19.6, 18.7.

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

**Warning: the machine was busy (load up to 18.3 on 8 cores). Times are not reliable.**

|  | build_runner | drr | build_runner / drr |
|---|---|---|---|
| Cold build, seconds | 76.29 (75.86 to 79.52) | 3.22 (2.76 to 3.38) | 23.7x |
| One class changed, seconds | 5.95 (5.89 to 6.01) | 0.74 (0.71 to 0.74) | 8.1x |
| Peak RAM, cold, MB (all processes) | 2584 (2431 to 2590) | 622 (621 to 622) | 4.2x |
| Peak RAM, incremental, MB (all processes) | 502 (500 to 512) | 305 (304 to 309) | 1.6x |
| Largest single process, cold, MB | 2584 (2431 to 2590) | 622 (621 to 622) | 4.2x |
| Output files | 1653 | 1607 identical, 46 equal values, 0 different, 0 missing, 0 extra |  |

Median (minimum to maximum) of 3 runs. Load average before each run: 18.3, 18.3, 18.2, 18.2, 15.8, 11.1, 11.3, 12.2, 12.2, 12.2, 12.6, 13.7.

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
- Date: 2026-12-25.
