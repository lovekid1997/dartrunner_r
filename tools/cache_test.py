#!/usr/bin/env python3
"""Changes a package at random and checks that `drr` with its cache writes the
same as `drr --no-cache`, which links all code and reads nothing saved.

    tools/cache_test.py <package> [--steps 40] [--seed 1] [--drr target/release/drr]

The package is copied first. It needs `.dart_tool/package_config.json`.
"""

import argparse
import json
import pathlib
import random
import re
import shutil
import subprocess
import tempfile

TYPES = ["int", "String?", "List<String>", "Map<String, int>", "DateTime", "double"]


def write(file, text):
    """Without a change of the line ends."""
    file.write_bytes(text.encode())


def sources(root):
    files = sorted((root / "lib").rglob("*.dart"))
    return [f for f in files if not re.search(r"\.(g|freezed)\.dart$", f.name)]


def replace_one(rng, text, pattern, new):
    """Replaces a random match of [pattern] with the result of [new]."""
    found = list(re.finditer(pattern, text))
    if not found:
        return None
    m = rng.choice(found)
    return text[: m.start()] + new(m) + text[m.end():]


def edits(rng, files):
    """The kinds of changes: a name, and text -> text or None."""
    number = rng.randrange(10**6)
    names = sorted({m for f in files for m in re.findall(r"\b(?:class|enum|mixin) (\w+)", f.read_bytes().decode())})
    return {
        "type of a field": lambda t: replace_one(
            rng, t, r"\b(int|String|double|bool|DateTime)\b(?= \w+[;,)])", lambda m: rng.choice(TYPES)),
        "name of a field": lambda t: replace_one(
            rng, t, r"(?<=[\w>?] )([a-z]\w*)(?=[;,])", lambda m: f"{m[1]}{number}"),
        "text of a constant": lambda t: replace_one(
            rng, t, r"'([a-z][\w-]*)'", lambda m: f"'{m[1]}{number}'"),
        "value of a constant": lambda t: replace_one(
            rng, t, r"\b(true|false)\b", lambda m: "false" if m[1] == "true" else "true"),
        "name of a class": lambda t: replace_one(
            rng, t, r"(?<=class )(\w+)", lambda m: f"{m[1]}{number}"),
        "another superclass": lambda t: replace_one(
            rng, t, r"(?<=extends )(\w+)", lambda m: rng.choice(names)),
        "new declaration with a used name": lambda t: t + f"\nclass {rng.choice(names)} {{}}\n",
        "new extension": lambda t: t + f"\nextension on {rng.choice(names)} {{ Map<String, dynamic> toJson() => {{}}; }}\n",
        "body of a function": lambda t: replace_one(
            rng, t, r"=> ([^;{}]+);", lambda m: "=> throw 1;"),
        "deleted import": lambda t: replace_one(rng, t, r"import '[^']+'[^;]*;\n", lambda m: ""),
        "deleted export": lambda t: replace_one(rng, t, r"export '[^']+'[^;]*;\n", lambda m: ""),
        "import becomes export": lambda t: replace_one(
            rng, t, r"import ('[^']+');\n", lambda m: f"import {m[1]};\nexport {m[1]};\n"),
        "language version": lambda t: None if "@dart" in t else "// @dart=2.17\n" + t,
        "syntax error": lambda t: t[: rng.randrange(len(t) + 1)],
        "byte order mark": lambda t: t[1:] if t[0] == "\ufeff" else "\ufeff" + t,
        "Windows line ends": lambda t: t.replace("\r\n", "\n") if "\r" in t else t.replace("\n", "\r\n"),
        "prefix that hides a type": lambda t: replace_one(
            rng, t, r"(import '[^']+')(?=;)", lambda m: f"{m[1]} as {rng.choice(names)}"),
        "text that is not ASCII": lambda t: replace_one(
            rng, t, r"(?=\n(?:class|enum|@))", lambda m: "\n// é 😀 漢"),
        "comment": lambda t: t + f"\n// {number}\n",
    }


def run(drr, package, sdk, output, cache, *options):
    shutil.rmtree(output, ignore_errors=True)
    output.mkdir()
    command = [drr, "build", str(package), "--output", str(output), *options]
    if sdk:
        command += ["--sdk", sdk]
    env = {"DRR_CACHE": str(cache), "HOME": str(pathlib.Path.home()), "PATH": "/usr/bin:/bin"}
    result = subprocess.run(command, capture_output=True, text=True, env=env)
    files = {str(f.relative_to(output)): f.read_bytes().decode() for f in output.rglob("*") if f.is_file()}
    message = re.sub(r" in [\d.]+s", "", result.stdout)
    return files, message, sorted(result.stderr.splitlines()), result.returncode


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("package", type=pathlib.Path)
    parser.add_argument("--steps", type=int, default=40)
    parser.add_argument("--seed", type=int, default=1)
    parser.add_argument("--drr", default="target/release/drr")
    parser.add_argument("--sdk")
    parser.add_argument("--random", default="envied_random",
                        help="part of the paths of outputs with random keys")
    options = parser.parse_args()
    drr = str(pathlib.Path(options.drr).resolve())
    rng = random.Random(options.seed)
    different, changed, counts = 0, 0, {}
    with tempfile.TemporaryDirectory(prefix="drr_cache_test_") as folder:
        folder = pathlib.Path(folder).resolve()
        package = folder / "package"
        source = options.package.resolve()
        shutil.copytree(source, package, ignore=shutil.ignore_patterns("build"))
        config = package / ".dart_tool/package_config.json"
        data = json.loads(config.read_bytes().decode())
        for entry in data["packages"]:
            uri = entry["rootUri"]
            if not uri.startswith("file:") and uri not in ("../", ".."):
                entry["rootUri"] = (source / ".dart_tool" / uri).resolve().as_uri()
        config.write_text(json.dumps(data))
        cache = folder / "cache"
        original = {f: f.read_bytes().decode() for f in sources(package)}
        before = None
        for step in range(options.steps + 1):
            kind = "nothing"
            if step:
                file = rng.choice(list(original))
                if rng.random() < 0.25:
                    kind = "deleted file" if file.exists() else "file is back"
                    file.unlink() if file.exists() else write(file, original[file])
                elif rng.random() < 0.3:
                    kind = "original again"
                    write(file, original[file])
                elif file.exists():
                    all_edits = edits(rng, sources(package))
                    kind = rng.choice(list(all_edits))
                    text = all_edits[kind](file.read_bytes().decode())
                    if text is None:
                        continue
                    write(file, text)
                kind += f" in {file.relative_to(package)}"
            cached = run(drr, package, options.sdk, folder / "a", cache)
            complete = run(drr, package, options.sdk, folder / "b", cache, "--no-cache")
            counts[kind.split(" in ")[0]] = counts.get(kind.split(" in ")[0], 0) + 1
            for files in (cached[0], complete[0]):
                for name in [n for n in files if options.random in n]:
                    files[name] = "random"
            changed += complete != before
            before = complete
            if cached != complete:
                different += 1
                print(f"step {step} ({kind}): the cache gives another result")
                for name in sorted({*cached[0], *complete[0]}):
                    if cached[0].get(name) != complete[0].get(name):
                        print(f"  {name}")
                for a, b in zip(cached[1:], complete[1:]):
                    if a != b:
                        print(f"  cached:   {str(a)[:600]}\n  complete: {str(b)[:600]}")
    done = sum(counts.values())
    print(f"{options.package.name}, seed {options.seed}: {done} steps, {changed} with other "
          f"outputs than before, {different} differences")
    raise SystemExit(different > 0)


if __name__ == "__main__":
    main()
