# Why the output is correct

`drr` does less work than `build_runner` in two ways: it links only a part of
the program, and it reuses outputs of earlier runs. This page shows why neither
can change an output, and what the argument rests on.

There are two separate claims:

1. **The fast way gives the same as the complete way** (`--no-cache`, which
   links all code and reuses nothing). This is proved below, from the
   assumptions A1 to A5.
2. **The complete way gives the same as the original generators.** This cannot
   be proved: the originals have no specification. It is tested, byte for byte,
   for each supported version (`tools/matrix.py`). Code that is known not to be
   covered is refused with an error.

## Definitions

A program *P* is a set of files. Each file has directives and top level
declarations. For a declaration *d*:

- *N(d)*: the names that lead to *d*. Its own name; for an extension also the
  names of its members; for a function `serializeX` also `X`.
- *U(d)*: every identifier in *d*, except names that *d* only declares, and
  except function bodies. Bodies inside of the value of a variable, a default
  value or an annotation do count, because a type can be inferred from them.

For a library *L*, the closure *K(L)* is the least set of declarations with:

- **(own)** all declarations of the files of *L* are in *K*;
- **(use)** if *d* is in *K*, and *N(e)* and *U(d)* have a name in common, then
  *e* is in *K*, for every *e* in any file of *P*;
- **(fixed)** each *e* with a name in the fixed set *I* is in *K*. *I* has the
  names that generators look for by themselves, and one for extensions with
  operators or `call`, which code uses without a name;
- **(constants)** if a class with a constant constructor is in *K*, then so are
  all declarations with constants in its library.

It exists and is unique: the rules only add declarations (they are monotone),
and *P* is finite. A work list computes it, and each name is handled once.

The slice *P|K* has the files of *P* with only the declarations of *K*. What is
left out becomes spaces, so that everything else keeps its offset: a generator
can compare the places of two declarations. An
import or export stays if its target still provides something, directly or
through exports. An import with a prefix always stays in a file that has a
declaration of *K*: the prefix hides other declarations with its name. A file in
which the parser finds an error is kept complete or not at all, since the parser
could read a part of it in another way. The Dart SDK is always complete.

## Assumptions

- **A1, locality.** The analyzer and the generators get from one declaration to
  another only by looking up a name from *U(d)*, by looking at members of a
  declaration that they already have, or by a lookup that the rules (fixed) and
  (constants) or the name `serializeX` cover.
- **A2, bodies.** The output does not depend on function bodies of declarations,
  except for those that count in *U*.
- **A3, files.** A file that was written to has another size, inode, or time of
  its last change (`ctime`, which programs cannot set back). A clock can have
  coarse steps, so a file that changed in the last three seconds is read again
  in the next run. On systems without `ctime`, the content is compared. The
  files of one Dart SDK version do not change. Those of Flutter's `sky_engine`
  (`dart:ui`) can, so their state is in the key.
- **A4, hashes.** Different inputs have different MD5 hashes. For *n* inputs that
  nobody chose to collide, the chance of a collision is at most *n²/2¹²⁹*. For a
  million inputs that is less than 10⁻²⁶. The files of the cache have a 64-bit
  checksum against damage.
- **A5, slices.** The text of a declaration is parsed the same in a slice as in
  its file. The parser has no state between top level declarations, except for
  the language version, which slices keep, and after errors, see above.

## Theorem 1: a slice gives the same output

*For each library L, the generators give the same output for P and for P|K(L).*

**Lemma.** Let *d* be in *K* and *x* in *U(d)*. Looking up *x* from *d* gives the
same in *P* and in *P|K*.

*Proof.* By (use), every declaration in *P* with the name *x* is in *K*, whatever
file it is in. So the slice has the same candidates. A candidate is visible
through a chain of an import and exports. Every library on that chain provides
the candidate, so all its directives on the chain stay, with their unchanged
`show`, `hide` and prefix. Conversely, the slice has no declaration and no
directive that *P* does not have. What it lacks could only make something new
visible if it hid it: a declaration with the name *x*, but these are all in *K*,
or an import prefix *x*, but imports with a prefix stay. The set of
visible candidates is the same. So is the result, also when it is "ambiguous" or
"not found". ∎

*Proof of the theorem.* By induction over the steps of the computation. It starts
in *L*, whose files are the same in both programs (own). Assume that all steps so
far gave the same, and only declarations of *K*. By A1, the next step is one of:

- a lookup of a name of *U(d)*: the same by the lemma, and the result is in *K*
  by (use);
- a look at a member of a declaration in *K*: the text is the same, as slices
  keep declarations whole;
- a lookup without a name in the code: in *K* by (fixed), (constants) or (use)
  for `serializeX`.

So the next step gives the same too, and all steps do. This includes the
inference of types that depend on each other: a cycle that is reached from *K*
has only declarations of *K*, by (use), so it is the same cycle in both. ∎

**Corollary.** The same holds for any set *S* of declarations that contains
*K(L)* and is closed under the rules. So several libraries can be linked together
with the union of their closures: a union of closed sets is closed, since each
rule has a single declaration as its condition.

The names are compared over the whole program, without looking at imports. This
makes *K* larger than needed. That costs time, and never correctness: by the
corollary, a larger closed set is as good.

## Theorem 2: a saved output is still right

The key of *L* is a hash of: the program `drr` itself, the SDK version, the
package configuration, `pubspec.yaml`, `pubspec.lock`, `build.yaml`; the content
of all files of *L*; for each declaration in *K(L)* its file and its text without
bodies; the directives of these files and of the libraries that they are parts of, each
with the paths of its targets, and their language version; and the same for all
files with an `export`.

*If the key of L is the same in two runs, then so is the output.*

*Proof.* By A4, equal keys mean equal inputs of the hash. These determine the
declarations of *P|K(L)*, up to bodies, and every directive that the lemma uses:
the import is in a file of *K* or of *L*, and all other links of the chain are
exports. The paths of the targets matter: with another package configuration,
the same directive leads to another file. So every step in the proof of theorem 1 gives the same in both runs,
where A2 covers the bodies. ∎

The closure is computed again in each run, from the present files. So a new
declaration anywhere in the program that has a used name changes the key.

Outputs that depend on something else are never saved: `@GenerateAdapters` of hive_ce (its
schema), envied (`.env` files, the environment, random keys), `@JsonLiteral` (a JSON
file), and classes for which json_serializable orders fields by their offsets in
files of other libraries, which are not in the key. Errors are not saved either. A result is also not saved when a file of the library or the
configuration of the package changed during the run.

The index of names is reused for a file only when A3 says that it is unchanged.

## Generators that need the whole package

The config file of injectable depends on the services of all libraries. `drr`
saves one result for each library, with the rules above: its services, and for
each type the element and not the import. The config file itself is made anew in
each run, from these results.
The registrar of hive_ce and the routers of auto_route are made in the same way.

An import is the first library in the order of the whole program that exports
the element. A slice does not have that order, so it comes from the directives
of all files, which the index always has.

## Mistakes that were found

Earlier versions of this proof were wrong in six places. They missed that an
import prefix hides names, that the key needs the targets of directives, that
the offsets of a file with a byte order mark must fit its slice, that
json_serializable compares offsets of different files, that `dart:ui` is not a
part of the Dart SDK, and that the analyzer treats a file that is not UTF-8 as
empty. A library that imports such a file is now refused.

## What supports the assumptions

A proof is only as good as its assumptions. A1 is the one that a new generator
version could break, so it is tested in several ways:

| Test | What it does |
|---|---|
| `cargo test` | Generates every fixture with the slice and with all code, and compares both with the original |
| `crates/drr_cli/tests/cache.rs` | Changes one thing at a time that the output of another file depends on |
| `tools/cache_test.py` | Makes random changes, also ones that break the code, and compares each result with `--no-cache` |

When you port a version, look for code that gets to an element without a name in
the source: lists of all elements of a library, or names that are put together
from text. Such a lookup needs a rule in `index.rs` or `graph.rs`.

`drr check --no-cache` tests the theorems on your own package at any time.
