#!/usr/bin/env python3
"""Compares drr with the original generators, version by version.

  tools/matrix.py freezed                      all entries of fixtures/freezed.json
  tools/matrix.py freezed 2.4.1 2.5.7          only these versions
  tools/matrix.py freezed --dart 3.5           only this Dart version
  tools/matrix.py freezed --originals          write the original output only
  tools/matrix.py freezed --entries x.json     other entries, with paths of packages

fixtures/<name>.json holds the entries: which versions run on which fixture
package and with which Dart versions, also `pins` (versions of other packages)
`name` (for a second entry with the same version and fixture),
`language` (the language version of the package, by default that of Dart),
`exclude` (files of the fixture to leave out) and
`line_breaks` (outputs where only line breaks may differ, by Dart version). For each one, the tool makes a package in
local/matrix, resolves it, runs the original generator with build_runner and
then the example `check` of the crate. Original output is kept until an input
changes. At most two build_runners run at a time, also with several matrix.py.

Dart SDKs come from local/sdks.json: {"3.5": "/path/to/dart-sdk", ...}.
"""
import argparse
import contextlib
import fcntl
import hashlib
import json
import os
import pathlib
import re
import shutil
import signal
import subprocess
import sys
import time
from concurrent.futures import ThreadPoolExecutor

ROOT = pathlib.Path(__file__).resolve().parent.parent
PACKAGES = {
    "freezed": ("freezed", "drr_freezed", ".freezed.dart"),
    "retrofit": ("retrofit_generator", "drr_retrofit", ".g.dart"),
    "envied": ("envied_generator", "drr_envied", ".g.dart"),
    "riverpod": ("riverpod_generator", "drr_riverpod", ".g.dart"),
    "mockito": ("mockito", "drr_mockito", ".mocks.dart"),
    "json": ("json_serializable", "drr_json", ".g.dart"),
    "flutter_gen": ("flutter_gen_runner", "drr_flutter_gen", ".gen.dart"),
    "hive": ("hive_generator", "drr_hive", ".g.dart"),
    "hive_ce": ("hive_ce_generator", "drr_hive_ce", ".g.dart,.g.yaml"),
    "auto_route": ("auto_route_generator", "drr_auto_route", ".gr.dart"),
    "go_router": ("go_router_builder", "drr_go_router", ".g.dart"),
    "injectable": ("injectable_generator", "drr_injectable", ".config.dart,.module.dart"),
}
# What the Flutter SDK with this Dart version pins.
FLUTTER_PINS = {
    "2.18": {"meta": "1.8.0", "collection": "1.16.0"},
    "3.5": {"meta": "1.15.0", "collection": "1.18.0"},
}
LOCKS = ("build_runner.lock", "build_runner_2.lock")
GENERATED = (".g.dart", ".freezed.dart", ".mocks.dart", ".config.dart", ".module.dart", ".gr.dart", ".gen.dart", ".g.yaml")
# go_router_builder asks for a version of Flutter, and for nothing else of it.
ENVIRONMENT = {
    "FLUTTER_ROOT": str(ROOT / "fixtures/flutter_sdk_stub"),
    **os.environ,
    "DRR_FIXTURE_VAR": "from the system",
}


def pubspec(fixture, generator, version, dart, pins, language=None):
    """The pubspec of the fixture, without its pins, for another version."""
    text = (fixture / "pubspec.yaml").read_text()
    section, dependencies, dev, overrides = None, {}, {}, {}
    lines = text.splitlines()
    for i, line in enumerate(lines):
        if re.match(r"\w", line):
            section = line.split(":")[0]
            continue
        entry = re.match(r"  (\w+): *(.*)", line)
        if entry and section in ("dependencies", "dev_dependencies", "dependency_overrides"):
            name, value = entry.groups()
            if not value:
                path = re.match(r"    path: (.*)", lines[i + 1])[1]
                value = "{path: %s}" % (fixture / path).resolve()
            elif section == "dev_dependencies" or name != "http_parser":
                value = "any"
            if section == "dependency_overrides":
                overrides[name] = value
            else:
                (dependencies if section == "dependencies" else dev)[name] = value
    dev[generator] = version
    # In both sections, the version of `dependencies` counts.
    for name, value in {**FLUTTER_PINS.get(dart, {}), **pins}.items():
        (dev if name in dev else dependencies)[name] = value
    major, minor = map(int, dart.split("."))
    sdk = f">={dart}.0 <3.0.0" if major == 2 else ">=3.0.0 <4.0.0"
    if (major, minor) > (3, 5):
        sdk = f">={language or dart}.0 <4.0.0"
    out = [f"name: {fixture.name}_fixtures", "publish_to: none", "environment:", f'  sdk: "{sdk}"']
    sections = {"dependencies": dependencies, "dev_dependencies": dev, "dependency_overrides": overrides}
    for title, entries in sections.items():
        if not entries:
            continue
        out += [f"{title}:"] + [f"  {k}: {v}" for k, v in sorted(entries.items())]
    # flutter_gen reads these sections.
    other, is_kept = [], False
    for line in lines:
        if re.match(r"\w", line):
            is_kept = line.startswith("flutter")
        if is_kept:
            other.append(line)
    return "\n".join(out + other) + "\n"


def run(command, folder, log, silence=120):
    """Stops a command that writes nothing for [silence] seconds: old
    analyzers can hang after an internal error."""
    with open(log, "w") as file:
        process = subprocess.Popen(
            command, cwd=folder, stdin=subprocess.DEVNULL, stdout=file,
            stderr=subprocess.STDOUT, env=ENVIRONMENT, start_new_session=True,
        )
        try:
            size, since = 0, time.monotonic()
            while process.poll() is None:
                time.sleep(0.2)
                if log.stat().st_size != size:
                    size, since = log.stat().st_size, time.monotonic()
                elif time.monotonic() - since > silence:
                    file.write(f"\n[SEVERE] no output for {silence} seconds: stopped\n")
                    return False
        finally:
            if process.poll() is None:
                os.killpg(process.pid, signal.SIGTERM)
                process.wait()
        return process.returncode == 0


@contextlib.contextmanager
def slot():
    """Waits for one of two slots: build_runner needs much memory."""
    files = [open(ROOT / "local" / name, "w") for name in LOCKS]
    try:
        while True:
            for file in files:
                try:
                    fcntl.flock(file, fcntl.LOCK_EX | fcntl.LOCK_NB)
                except BlockingIOError:
                    continue
                yield
                return
            time.sleep(0.2)
    finally:
        for file in files:
            file.close()


def original(folder, fixture, spec, dart, exclude=()):
    """Fills [folder] with the output of the original. Returns an error."""
    files = sorted(
        f for f in fixture.rglob("*")
        if f.is_file()
        and not {".dart_tool", "build"} & set(f.relative_to(fixture).parts)
        and f.name not in ("pubspec.yaml", "pubspec.lock")
        and not f.name.endswith(GENERATED)
        and str(f.relative_to(fixture)) not in exclude
    )
    digest = hashlib.sha256((spec + str(dart)).encode())
    for file in files:
        digest.update(str(file.relative_to(fixture)).encode() + file.read_bytes())
    stamp = folder / "stamp"
    if stamp.exists() and stamp.read_text() == digest.hexdigest():
        return None
    shutil.rmtree(folder, ignore_errors=True)
    for file in files:
        target = folder / file.relative_to(fixture)
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy(file, target)
        if target.suffix == ".in":
            # An output that is also an input, as it was before.
            shutil.copy(file, target.with_suffix(""))
    (folder / "pubspec.yaml").write_text(spec)
    log = folder / "build.log"
    if not run([dart, "pub", "get"], folder, log):
        return "cannot resolve: " + " ".join(log.read_text().split())[:300]
    with slot():
        # freezed 2.4.8 can fail when the analyzer gets new files meanwhile:
        # A second run only does what is missing.
        for _ in range(2):
            is_ok = run([dart, "run", "build_runner", "build", "-d"], folder, log)
            is_ok = is_ok and "[SEVERE]" not in log.read_text()
            if is_ok or "LateInitializationError" not in log.read_text():
                break
    if not is_ok:
        return f"the original fails: {log}"
    # Only the output and the package configuration are needed from now on.
    for name in ("build", "pub", "build_resolvers"):
        shutil.rmtree(folder / ".dart_tool" / name, ignore_errors=True)
    stamp.write_text(digest.hexdigest())
    return None


def main():
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("generator", choices=PACKAGES)
    parser.add_argument("versions", nargs="*")
    parser.add_argument("--dart", action="append")
    parser.add_argument("--originals", action="store_true")
    parser.add_argument("--entries", help="another file than fixtures/<name>.json")
    arguments = parser.parse_args()
    generator, crate, extension = PACKAGES[arguments.generator]
    sdks = json.loads((ROOT / "local/sdks.json").read_text())
    entries = arguments.entries or ROOT / f"fixtures/{arguments.generator}.json"
    entries = json.loads(pathlib.Path(entries).read_text())
    results, folders, jobs = [], {}, []
    for entry in entries:
        for version in entry["versions"]:
            for dart in entry["dart"]:
                if arguments.versions and version not in arguments.versions:
                    continue
                if arguments.dart and dart not in arguments.dart:
                    continue
                name = f"{version} with Dart {dart}"
                folder = ROOT / "local/matrix" / arguments.generator / f"{version}@{dart}"
                if sum(version in e["versions"] for e in entries) > 1:
                    name += f" on {entry['fixture']}"
                    folder = folder.with_name(f"{folder.name}-{pathlib.Path(entry['fixture']).name}")
                if "name" in entry:
                    name += f", {entry['name']}"
                    folder = folder.with_name(f"{folder.name}-{entry['name'].replace(' ', '-')}")
                fixture = ROOT / "fixtures" / entry["fixture"]
                spec = pubspec(fixture, generator, version, dart, entry.get("pins", {}),
                               entry.get("language"))
                sdk = pathlib.Path(sdks[dart]).expanduser()
                make = (folder, fixture, spec, sdk / "bin/dart", entry.get("exclude", ()))
                jobs.append((name, make, (folder, sdk, entry.get("line_breaks", {}).get(dart, []))))

    def prepare(job):
        name, make, _ = job
        error = original(*make)
        print(f"{name}: {error or 'original ready'}", file=sys.stderr, flush=True)
        return error

    # As many as there are slots for build_runner.
    with ThreadPoolExecutor(len(LOCKS)) as pool:
        for (name, _, ready), error in zip(jobs, pool.map(prepare, jobs)):
            if error:
                results.append((name, "ERROR", error))
            else:
                folders[name] = ready
    if not arguments.originals and folders:
        build = ["cargo", "build", "--release", "-q", "-p", crate, "--example", "check"]
        target = pathlib.Path(os.environ.get("CARGO_TARGET_DIR", ROOT / "target"))
        # The example has the same name in all crates: another matrix.py would replace it.
        program = ROOT / "local/matrix" / arguments.generator / f"check-{os.getpid()}"
        with open(ROOT / "local/matrix.lock", "w") as lock:
            fcntl.flock(lock, fcntl.LOCK_EX)
            subprocess.run(build, cwd=ROOT, check=True)
            shutil.copy(target / "release/examples/check", program)
        for name, (folder, sdk, line_breaks) in folders.items():
            check = subprocess.run(
                [program, extension, folder, *line_breaks], capture_output=True, text=True,
                env={**ENVIRONMENT, "DRR_SDK": str(sdk)},
            )
            is_same = check.returncode == 0
            detail = "" if is_same else (check.stdout + check.stderr)
            results.append((name, "same" if is_same else "DIFFERENT", detail))
        program.unlink()
    for name, verdict, detail in results:
        lines = detail.strip().splitlines()
        print(f"{verdict:9} {name}", *lines[:40], sep="\n    ")
        if len(lines) > 40:
            print(f"    ... {len(lines) - 40} more lines")
    same = sum(v == "same" for _, v, _ in results)
    print(f"{same} of {len(results)} are the same")
    return 0 if same == len(results) else 1


if __name__ == "__main__":
    sys.exit(main())
