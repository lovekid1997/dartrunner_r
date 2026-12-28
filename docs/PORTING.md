# Porting a version

The original generator is the specification. `drr` must write the same bytes.

## Layout

- `crates/drr_core`: package files, linked libraries, constants, output files,
  and `run`, which runs generators in the order of `build_runner`.
- `crates/drr_<generator>`: one crate for each generator, with a `load`
  function, an enum `Version` of behaviors, and the list `VERSIONS` that maps
  each released version to a behavior.
- `fixtures/<generator>_<version>` and `fixtures/<generator>_options`: inputs,
  and the files that the original wrote. Each generator crate compares them in
  `tests/fixtures.rs`, with the slice and with all code linked.
- A file `x.in` in a fixture is `x` before the first run, for an output
  that is also an input.
- `fixtures/<generator>.json`: which versions run on which fixture and with
  which Dart versions, for `tools/matrix.py`. The name is `json.json` for
  json_serializable. An entry can also have `pins`, `exclude` and
  `line_breaks`, see the top of `tools/matrix.py`.

## Steps

1. Add the versions to `fixtures/<generator>.json`.
2. `tools/matrix.py <generator> <version>` resolves a package with that version,
   runs the original generator, and compares. The sources of the original are
   then in the pub cache.
3. Compare the sources of two versions in the pub cache to find what changed.
   The same version can also write other code with another `analyzer`,
   `source_gen` or `dart_style`: ask `Package::is_older`.
4. Port the change. Mark it where it happens, with a match on `Version`.
5. Add an input for each changed branch, so that a mistake in it fails a test.
6. A version goes into `VERSIONS` only after the matrix shows it as the same.
7. Update the lists in `docs/SUPPORT.md`, and the ranges in `README.md`, `AGENTS.md`
   and `pub/README.md`, which is `README.md` with full links.

`drr` links only a part of the program. When the new code gets to an element
without a name in the source, the linker needs a rule for it. See
[CORRECTNESS.md](CORRECTNESS.md).

A new generator of shared parts also goes into the lists of ported builders in
`drr_core` (`PORTED_SHARED` in `package.rs`, `NO_SHARED_PART` in `run.rs`).

Never edit an expected file by hand. Code that is not supported must be an
error, never a guess. Behavior that looks wrong but is kept goes into
`QUIRKS.md`.
