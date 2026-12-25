#!/usr/bin/env python3
"""Compares Dart's build_runner with drr on the packages of tools/stress.py.

  tools/benchmark.py --size small|medium|large   time, RAM and accuracy
  tools/benchmark.py --all-versions              accuracy of every listed version
  tools/benchmark.py --tag v0.2.0                accuracy of a release
  tools/benchmark.py --all-tags

Raw data and diffs go to local/stress, the report to example/stress/RESULTS.md
(--report). The report holds the latest result of each kind and size.
Each build takes one of the two slots that tools/matrix.py also uses.
"""
import argparse
import contextlib
import datetime
import difflib
import fcntl
import hashlib
import json
import os
import pathlib
import platform
import re
import shutil
import signal
import statistics
import subprocess
import sys
import time

import stress

ROOT = pathlib.Path(__file__).resolve().parent.parent
WORK = ROOT / "local/stress"
RESULTS = WORK / "results"
HOME = str(pathlib.Path.home())
ENVIRONMENT = {**os.environ, "DRR_STRESS_VAR": "from the system"}
OUTPUTS = (".g.dart", ".freezed.dart")
GENERATORS = ["freezed", "retrofit", "envied", "envied (random keys)", "json_serializable"]
# Dropped one after the other when versions do not resolve together.
DROP_ORDER = ["json_serializable", "envied_generator", "retrofit_generator"]


def clean(text):
    """Removes the paths of this machine."""
    return text.replace(str(ROOT), ".").replace(HOME, "~")


def relative(path):
    return clean(str(path))


@contextlib.contextmanager
def heavy():
    """Waits for one of the two slots of tools/matrix.py."""
    files = [open(ROOT / "local" / name, "w")
             for name in ("build_runner.lock", "build_runner_2.lock")]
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


def tree_rss(root):
    """Resident bytes of the processes below [root], from one `ps` call."""
    table = subprocess.run(["ps", "-axo", "pid=,ppid=,pgid=,rss="],
                           capture_output=True, text=True).stdout
    rows = [tuple(map(int, line.split())) for line in table.splitlines()]
    tree = {root} | {pid for pid, _, group, _ in rows if group == root}
    size = 0
    while size != len(tree):
        size = len(tree)
        tree |= {pid for pid, parent, _, _ in rows if parent in tree}
    return sum(rss for pid, _, _, rss in rows if pid in tree and pid != root) * 1024


def measure(command, folder, log, timeout):
    """Wall time and peak memory of a command and all its processes."""
    usage = log.with_suffix(".time")
    load = os.getloadavg()[0]
    with open(log, "w") as file:
        start = time.monotonic()
        process = subprocess.Popen(
            ["/usr/bin/time", "-l", "-o", usage, *command], cwd=folder, env={**ENVIRONMENT, "DRR_CACHE": str(drr_cache(folder))},
            stdin=subprocess.DEVNULL, stdout=file, stderr=subprocess.STDOUT,
            start_new_session=True,
        )
        peak, samples = 0, 0
        try:
            while process.poll() is None:
                peak, samples = max(peak, tree_rss(process.pid)), samples + 1
                if time.monotonic() - start > timeout:
                    file.write("\ntimeout\n")
                    break
                with contextlib.suppress(subprocess.TimeoutExpired):
                    process.wait(0.1)
            wall = time.monotonic() - start
        finally:
            if process.poll() is None:
                os.killpg(process.pid, signal.SIGKILL)  # only the group started here
                process.wait()
    found = re.search(r"(\d+)\s+maximum resident set size",
                      usage.read_text() if usage.exists() else "")
    largest = int(found[1]) if found else 0
    # A short run can have its peak between two samples.
    return {"seconds": wall, "tree_bytes": max(peak, largest), "samples": samples, "load": load,
            "process_bytes": largest, "code": process.returncode}


def sdk_of(dart, arguments):
    if arguments.sdk:
        return pathlib.Path(arguments.sdk).expanduser()
    sdks = json.loads((ROOT / "local/sdks.json").read_text())
    return pathlib.Path(sdks[dart]).expanduser()


def pub_get(folder, sdk):
    log = folder / "pub.log"
    with open(log, "w") as file:
        for offline in (["--offline"], []):
            done = subprocess.run([sdk / "bin/dart", "pub", "get", *offline], cwd=folder,
                                  stdin=subprocess.DEVNULL, stdout=file,
                                  stderr=subprocess.STDOUT, timeout=600)
            if done.returncode == 0:
                return True
    return False


def prepare(profile, size, without, folder, arguments):
    """Writes and resolves the input package. Returns what had to be left out."""
    sdk = sdk_of(profile["dart"], arguments)
    dropped = []
    while True:
        stress.generate(profile, size, folder, without)
        if pub_get(folder, sdk):
            return profile, dropped
        candidates = [g for g in DROP_ORDER if g in profile["generators"]]
        if not candidates:
            raise SystemExit(f"cannot resolve, see {relative(folder / 'pub.log')}")
        dropped.append(candidates[0])
        generators = {k: v for k, v in profile["generators"].items() if k != candidates[0]}
        profile = {**profile, "generators": generators}


def copy(source, target, sdk):
    shutil.rmtree(target, ignore_errors=True)
    shutil.copytree(source, target, ignore=shutil.ignore_patterns(".dart_tool", "*.log"))
    # The package configuration has to be of this folder.
    if not pub_get(target, sdk):
        raise SystemExit(f"cannot resolve, see {relative(target / 'pub.log')}")


def outputs(folder):
    return {str(f.relative_to(folder)): f.read_bytes()
            for f in sorted(folder.glob("lib/**/*.dart")) if f.name.endswith(OUTPUTS)}


def drr_cache(folder):
    return folder / ".dart_tool/drr"


def make_cold(folder):
    shutil.rmtree(drr_cache(folder), ignore_errors=True)
    shutil.rmtree(folder / ".dart_tool/build", ignore_errors=True)
    for name in outputs(folder):
        (folder / name).unlink()


def generator_of(name):
    if name.endswith(".freezed.dart"):
        return "freezed"
    folder = pathlib.PurePath(name).parent.name
    return {"retrofit": "retrofit", "envied": "envied", "envied_random": "envied (random keys)",
            "json": "json_serializable"}.get(folder, "freezed")


# envied_generator 0.3 writes the lists without `<int>`.
LIST = re.compile(r"_envied(key|data)(\w+) = (<int>)?\[(.*?)\];", re.S)
KEY = re.compile(r"_enviedkey(\w+)\s*=\s*(-?\d+|true|false);")
XOR = re.compile(r"(\w+)\s*=\s*_enviedkey(\w+)\s*\^\s*(-?\d+|true|false);")


def decode(text):
    """The values of an obfuscated envied output, by class and field."""
    values = {}
    parts = re.split(r"^(?:final )?class (\w+)", text, flags=re.M)
    number = lambda s: {"true": 1, "false": 0}[s] if s in ("true", "false") else int(s)
    for cls, body in zip(parts[1::2], parts[2::2]):
        lists = {(kind, field): [int(n) for n in re.findall(r"-?\d+", items)]
                 for kind, field, _, items in LIST.findall(body)}
        for (kind, field), key in lists.items():
            data = lists.get(("data", field))
            if kind == "key" and data is not None and len(data) == len(key):
                values[cls, field] = [a ^ b for a, b in zip(key, data)]
        keys = dict(KEY.findall(body))
        for field, name, other in XOR.findall(body):
            values[cls, field] = number(keys[name]) ^ number(other)
    return values


def without_keys(text):
    text = LIST.sub(r"_envied\1\2 = \3[];", text)
    text = KEY.sub(r"_enviedkey\1 = N;", text)
    text = XOR.sub(r"\1 = _enviedkey\2 ^ N;", text)
    return re.sub(r",(?=[)\]}])", "", re.sub(r"\s+", "", text))


def same_values(expected, got):
    a, b = expected.decode(), got.decode()
    values = decode(a)
    return bool(values) and values == decode(b) and without_keys(a) == without_keys(b)


def compare(expected, got, diffs):
    """Counts by generator, and the unified diffs of the different files."""
    shutil.rmtree(diffs, ignore_errors=True)
    keys = ("expected", "identical", "equal_values", "different", "missing", "extra")
    counts, different, missing, extra = {}, [], [], []
    for name in sorted(expected.keys() | got.keys()):
        row = counts.setdefault(generator_of(name), dict.fromkeys(keys, 0))
        if name not in expected:
            row["extra"] += 1
            extra.append(name)
            continue
        row["expected"] += 1
        if name not in got:
            row["missing"] += 1
            missing.append(name)
        elif got[name] == expected[name]:
            row["identical"] += 1
        elif generator_of(name) == "envied (random keys)" and same_values(expected[name], got[name]):
            row["equal_values"] += 1
        else:
            row["different"] += 1
            diff = "".join(difflib.unified_diff(
                expected[name].decode(errors="replace").splitlines(True),
                got[name].decode(errors="replace").splitlines(True),
                f"build_runner/{name}", f"drr/{name}"))
            target = diffs / (name + ".diff")
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_text(diff)
            different.append({"file": name, "diff": "\n".join(diff.splitlines()[:30])})
    return {"counts": counts, "different": different, "missing": missing[:20], "extra": extra[:20]}


def total(comparison, key):
    return sum(row[key] for row in comparison["counts"].values())


def br_command(sdk):
    return [sdk / "bin/dart", "run", "build_runner", "build", "--delete-conflicting-outputs"]


def br_failed(folder, run):
    log = (folder.parent / run["log"]).read_text(errors="replace")
    return run["code"] != 0 or "[SEVERE]" in log


def cache_key(folder, dart):
    digest = hashlib.sha256(dart.encode())
    files = [folder / "pubspec.lock", folder / "build.yaml", *folder.glob("env/*"),
             *(f for f in folder.glob("lib/**/*.dart") if not f.name.endswith(OUTPUTS))]
    for file in sorted(files):
        if file.exists():
            digest.update(str(file.relative_to(folder)).encode() + b"\0" + file.read_bytes())
    return digest.hexdigest()[:24]


def save_reference(source, built, dart):
    """Keeps the output of build_runner while the inputs and versions stay."""
    cache = WORK / "cache" / cache_key(source, dart)
    shutil.rmtree(cache, ignore_errors=True)
    for name, content in outputs(built).items():
        target = cache / name
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(content)
    (cache / "done").parent.mkdir(parents=True, exist_ok=True)
    (cache / "done").write_text("")


def reference(source, work, dart, sdk, arguments):
    """The output of build_runner for [source], or an error."""
    cache = WORK / "cache" / cache_key(source, dart)
    if (cache / "done").exists():
        return outputs(cache), None
    folder = work / "br"
    copy(source, folder, sdk)
    with heavy():
        run = measure(br_command(sdk), folder, work / "br.log", arguments.timeout)
    run["log"] = "br.log"
    if br_failed(folder, run):
        return None, f"build_runner fails: {relative(work / 'br.log')}"
    save_reference(source, folder, dart)
    result = outputs(folder)
    shutil.rmtree(folder)
    return result, None


def drr_error(log):
    lines = [line for line in log.read_text(errors="replace").splitlines()
             if line.startswith(("error", "Caused", "  "))]
    return clean(" ".join(lines))[:300]


def accuracy(profile, size, drr, label, arguments):
    """One run of each tool, only for the output. build_runner is cached."""
    work = WORK / "accuracy" / f"{profile['name']}-{size}"
    source = work / "input"
    profile, dropped = prepare(profile, size, arguments.without, source, arguments)
    sdk = sdk_of(profile["dart"], arguments)
    row = {"label": label, "profile": profile["name"], "dart": profile["dart"],
           "generators": profile["generators"], "dropped": dropped}
    expected, error = reference(source, work, profile["dart"], sdk, arguments)
    if error:
        return {**row, "error": error}
    folder = work / "drr"
    copy(source, folder, sdk)
    with heavy():
        run = measure([drr, "build", ".", "--sdk", sdk], folder, work / "drr.log", arguments.timeout)
    row["comparison"] = compare(expected, outputs(folder), WORK / "diffs" / label)
    if run["code"] != 0:
        row["drr_error"] = drr_error(work / "drr.log")
    if not arguments.keep:
        shutil.rmtree(folder)
    return row


def output_of(*command):
    done = subprocess.run(command, capture_output=True, text=True, cwd=ROOT)
    return (done.stdout or done.stderr).strip()


def computer(drr, sdk):
    """No host name, user name, serial number or path."""
    sysctl = lambda key: output_of("sysctl", "-n", key)
    dirty = output_of("git", "status", "--porcelain", "--", "crates")
    return {
        "chip": sysctl("machdep.cpu.brand_string"),
        "performance cores": sysctl("hw.perflevel0.physicalcpu"),
        "efficiency cores": sysctl("hw.perflevel1.physicalcpu"),
        "RAM": f"{int(sysctl('hw.memsize')) / 2**30:.0f} GB",
        "macOS": platform.mac_ver()[0],
        "Dart": re.search(r"version: (\S+)", output_of(sdk / "bin/dart", "--version"))[1],
        "drr": output_of(drr, "--version") if drr else "see the tags",
        "git commit": output_of("git", "rev-parse", "--short", "HEAD")
        + (" with local changes in crates" if dirty else ""),
    }


def edit(folders, number):
    """The incremental case: one more field in one class."""
    for folder in folders:
        path = folder / stress.EDIT_FILE
        text = path.read_text()
        assert stress.EDIT_LINE in text
        path.write_text(text.replace(
            stress.EDIT_LINE, f"{stress.EDIT_LINE}    String? edited{number},\n", 1))


def analyze(folder, sdk):
    with heavy():
        done = subprocess.run([sdk / "bin/dart", "analyze", "--format=machine", "."], cwd=folder,
                              capture_output=True, text=True, timeout=900)
    errors = {}
    for line in (done.stdout + done.stderr).splitlines():
        part = line.split("|")
        if len(part) >= 8 and part[0] == "ERROR":
            name = part[3].split(str(folder.resolve()) + "/")[-1]
            entry = errors.setdefault(part[2], {"count": 0, "example": clean(f"{name}:{part[4]} {part[7]}")})
            entry["count"] += 1
    return errors


def benchmark(arguments, drr):
    profile = stress.load_profile(arguments.profile)
    size = arguments.size
    runs = arguments.runs or (1 if size == "large" else 3)
    work = WORK / "bench" / f"{arguments.profile}-{size}"
    source = work / "input"
    profile, dropped = prepare(profile, size, arguments.without, source, arguments)
    sdk = sdk_of(profile["dart"], arguments)
    folders = {"build_runner": work / "br", "drr": work / "drr"}
    commands = {"build_runner": br_command(sdk), "drr": [drr, "build", ".", "--sdk", sdk]}
    for folder in folders.values():
        copy(source, folder, sdk)
    data = {"kind": "bench", "profile": profile["name"], "size": size, "without": arguments.without,
            "dropped": dropped, "generators": profile["generators"],
            "libraries": sum(1 for _ in source.glob("lib/**/*.dart")),
            "computer": computer(drr, sdk), "runs": {"cold": [], "incremental": []}}

    def run_both(case, number):
        results = {}
        for tool in sorted(folders, reverse=number % 2 == 1):
            if case == "cold":
                make_cold(folders[tool])
            log = work / f"{tool}-{case}-{number}.log"
            with heavy():
                run = measure(commands[tool], folders[tool], log, arguments.timeout)
            run.update(tool=tool, log=log.name)
            if tool == "build_runner" and br_failed(folders[tool], run):
                raise SystemExit(f"build_runner fails: {relative(log)}")
            if tool == "drr" and run["code"] != 0:
                data["drr_error"] = drr_error(log)
            results[tool] = run
            print(f"{case} {number + 1} {tool}: {run['seconds']:.1f}s "
                  f"{run['tree_bytes'] / 2**20:.0f} MB, load {run['load']:.1f}", file=sys.stderr, flush=True)
        data["runs"][case] += results.values()

    for number in range(runs):
        run_both("cold", number)
    label = f"bench-{profile['name']}-{size}"
    data["cold"] = compare(outputs(folders["build_runner"]), outputs(folders["drr"]),
                           WORK / "diffs" / label)
    save_reference(source, folders["build_runner"], profile["dart"])
    if not arguments.no_analyze:
        data["analyze"] = analyze(folders["build_runner"], sdk)
    for number in range(runs):
        edit(folders.values(), number)
        run_both("incremental", number)
    data["incremental"] = compare(outputs(folders["build_runner"]), outputs(folders["drr"]),
                                  WORK / "diffs" / (label + "-incremental"))
    if not arguments.keep:
        for folder in folders.values():
            shutil.rmtree(folder)
    return [(f"bench-{profile['name']}-{size}", data)]


def version_profiles():
    """Walks the version lists side by side: as many packages as the longest."""
    files = {"freezed": "freezed", "retrofit_generator": "retrofit",
             "envied_generator": "envied", "json_serializable": "json"}
    bases = {p["dart"]: p for p in
             (stress.load_profile(f.stem) for f in sorted((stress.EXAMPLE / "profiles").glob("*.json")))}
    out, notes = [], []
    for dart, base in sorted(bases.items(), reverse=True):
        lists = {}
        for package, file in files.items():
            path = ROOT / f"fixtures/{file}.json"
            if path.exists():
                found = {v: e.get("pins", {}) for e in json.loads(path.read_text())
                         if dart in e["dart"] for v in e["versions"]}
            else:
                found = {base["generators"][package]: {}} if package in base["generators"] else {}
                notes.append(f"no fixtures/{file}.json: only the version of the profile")
            if found:
                lists[package] = list(found.items())
        for i in range(max(map(len, lists.values()))):
            picked = {package: entries[i % len(entries)] for package, entries in lists.items()}
            pins = {name: base["pins"][name] for name in ("meta", "collection")}
            retrofit = picked.get("retrofit_generator")
            # retrofit 4.6 added what old generators do not know.
            if retrofit and stress.version(retrofit[0]) < (8,):
                pins["retrofit"] = "<4.6.0"
            for package, (_, extra) in picked.items():
                # The json fixtures pin a freezed for themselves.
                if package == "json_serializable" and "freezed" in picked:
                    extra = {k: v for k, v in extra.items()
                             if k not in ("freezed", "freezed_annotation")}
                pins.update(extra)
            out.append({"name": f"all-{dart}-{i:02d}", "dart": dart, "pins": pins,
                        "generators": {p: v for p, (v, _) in picked.items()}})
    return out, sorted(set(notes))


def alone(profile, dropped):
    """A package for each generator that had to be left out, so that its version
    is covered too."""
    if len(profile["generators"]) < 2:
        return []
    return [{**profile, "name": f"{profile['name']}-{g.split('_')[0]}",
             "generators": {g: profile["generators"][g]}} for g in dropped]


def all_versions(arguments, drr):
    profiles, notes = version_profiles()
    data = {"kind": "versions", "size": arguments.size, "notes": notes, "rows": [],
            "computer": computer(drr, sdk_of("3.5", arguments))}
    queue = profiles[:arguments.limit]
    for profile in queue:  # grows while it runs
        try:
            row = accuracy(profile, arguments.size, drr, profile["name"], arguments)
        except SystemExit as error:
            row = {"label": profile["name"], "dart": profile["dart"],
                   "generators": profile["generators"], "error": str(error)}
        queue += alone(profile, row.get("dropped", []))
        print(profile["name"], summary(row), file=sys.stderr, flush=True)
        data["rows"].append(row)
    return [(f"versions-{arguments.size}", data)]


def dry_run(arguments):
    """Prints and resolves the packages of --all-versions. Builds nothing."""
    profiles, notes = version_profiles()
    folder, failed = WORK / "dry-run", 0
    queue = profiles[:arguments.limit]
    for profile in queue:  # grows while it runs
        versions = " ".join(f"{k.split('_')[0]}={v}" for k, v in profile["generators"].items())
        try:
            _, dropped = prepare(profile, arguments.size, arguments.without, folder, arguments)
            state = f"without {', '.join(dropped)}" if dropped else "resolves"
            queue += alone(profile, dropped)
        except (SystemExit, subprocess.TimeoutExpired):
            state = "does not resolve"
            failed += 1
        print(f"{profile['name']} {versions}: {state}", flush=True)
    shutil.rmtree(folder, ignore_errors=True)
    print(*notes, f"{len(queue)} packages, {failed} do not resolve", sep="\n")


def build_tag(tag):
    """The program of a release, built from `git archive` outside the tree."""
    folder = WORK / "tags" / tag
    program = folder / "drr"
    commit = output_of("git", "rev-parse", f"{tag}^{{commit}}")
    stamp = folder / "commit"
    if program.exists() and stamp.exists() and stamp.read_text() == commit:
        return program
    shutil.rmtree(folder, ignore_errors=True)
    (folder / "src").mkdir(parents=True)
    archive = subprocess.run(["git", "archive", commit], cwd=ROOT, capture_output=True, check=True)
    subprocess.run(["tar", "-x", "-C", folder / "src"], input=archive.stdout, check=True)
    cargo = shutil.which("cargo") or str(pathlib.Path(HOME) / ".cargo/bin/cargo")
    with heavy(), open(folder / "build.log", "w") as log:
        subprocess.run([cargo, "build", "--release"], cwd=folder / "src", check=True,
                       stdout=log, stderr=subprocess.STDOUT,
                       env={**os.environ, "CARGO_TARGET_DIR": str(folder / "target")})
    shutil.copy(folder / "target/release/drr", program)
    shutil.rmtree(folder / "target")
    shutil.rmtree(folder / "src")
    stamp.write_text(commit)
    return program


def tags(arguments):
    names = output_of("git", "tag", "--sort=v:refname").split() if arguments.all_tags else arguments.tag
    profiles = [stress.load_profile(f.stem)
                for f in sorted((stress.EXAMPLE / "profiles").glob("*.json"), reverse=True)]
    result = []
    for tag in names:
        program = build_tag(tag)
        data = {"kind": "tag", "tag": tag, "size": arguments.size, "rows": [],
                "computer": computer(program, sdk_of("3.5", arguments))}
        for profile in profiles:
            label = f"{tag}-{profile['name']}"
            if stress.version(tag) < stress.version(profile["since"]):
                data["rows"].append({"label": label, "profile": profile["name"], "unsupported": True})
                continue
            row = accuracy({**profile, "drr": tag}, arguments.size, program, label, arguments)
            print(tag, profile["name"], summary(row), file=sys.stderr, flush=True)
            data["rows"].append(row)
        result.append((f"tag-{tag}-{arguments.size}", data))
    return result


def summary(row):
    if row.get("unsupported"):
        return "not supported by this release"
    if "error" in row:
        return row["error"]
    c = row["comparison"]
    json_missing = c["counts"].get("json_serializable", {}).get("missing", 0)
    text = (f"{total(c, 'identical')} identical, {total(c, 'equal_values')} equal values, "
            f"{total(c, 'different')} different, {total(c, 'missing')} missing "
            f"({json_missing} of json_serializable), {total(c, 'extra')} extra")
    return text + (f"; drr: {row['drr_error']}" if "drr_error" in row else "")


def table(header, rows):
    out = ["| " + " | ".join(header) + " |", "|" + "---|" * len(header)]
    return out + ["| " + " | ".join(str(v).replace("|", "\\|") for v in row) + " |" for row in rows] + [""]


def stat(runs, key, scale, digits):
    values = [run[key] / scale for run in runs]
    if not values:
        return "-"
    median = f"{statistics.median(values):.{digits}f}"
    if len(values) == 1:
        return median
    return f"{median} ({min(values):.{digits}f} to {max(values):.{digits}f})"


def render_bench(data):
    cores = int(data["computer"]["performance cores"]) + int(data["computer"]["efficiency cores"])
    loads = [run["load"] for runs in data["runs"].values() for run in runs]
    out = [f"## Benchmark, size {data['size']} ({data['libraries']} libraries, {data['profile']})", ""]
    if max(loads) > cores / 2:
        out += [f"**Warning: the machine was busy (load up to {max(loads):.1f} on {cores} cores). "
                "Times are not reliable.**", ""]
    if data["without"] or data["dropped"]:
        out += [f"Left out: {', '.join(data['without'] + data['dropped'])}.", ""]
    of = lambda case, tool: [r for r in data["runs"][case] if r["tool"] == tool]
    rows = []
    for title, case, key, scale, digits in (
            ("Cold build, seconds", "cold", "seconds", 1, 2),
            ("One class changed, seconds", "incremental", "seconds", 1, 2),
            ("Peak RAM, cold, MB (all processes)", "cold", "tree_bytes", 2**20, 0),
            ("Peak RAM, incremental, MB (all processes)", "incremental", "tree_bytes", 2**20, 0),
            ("Largest single process, cold, MB", "cold", "process_bytes", 2**20, 0)):
        a, b = of(case, "build_runner"), of(case, "drr")
        low = statistics.median(r[key] for r in b)
        ratio = f"{statistics.median(r[key] for r in a) / low:.1f}x" if low else "-"
        rows.append([title, stat(a, key, scale, digits), stat(b, key, scale, digits), ratio])
    c = data["cold"]
    rows.append(["Output files", total(c, "expected"),
                 f"{total(c, 'identical')} identical, {total(c, 'equal_values')} equal values, "
                 f"{total(c, 'different')} different, {total(c, 'missing')} missing, "
                 f"{total(c, 'extra')} extra", ""])
    out += table(["", "build_runner", "drr", "build_runner / drr"], rows)
    out += [f"Median (minimum to maximum) of {len(of('cold', 'drr'))} runs. Load average before each "
            f"run: {', '.join(f'{v:.1f}' for v in loads)}.", ""]
    if "drr_error" in data:
        out += [f"drr failed: `{data['drr_error']}`", ""]
    for title, key in (("Cold build", "cold"), ("After the changes", "incremental")):
        c = data[key]
        out += [f"### Accuracy: {title.lower()}", ""]
        out += table(["Generator", "Expected", "Identical", "Equal values", "Different", "Missing", "Extra"],
                     [[g, *c["counts"][g].values()] for g in GENERATORS if g in c["counts"]])
        for entry in c["different"][:3]:
            out += [f"`{entry['file']}` differs:", "", "```diff", entry["diff"], "```", ""]
        if len(c["different"]) > 3:
            out += [f"{len(c['different']) - 3} more files differ: see local/stress/diffs.", ""]
    if "analyze" in data:
        out += ["### `dart analyze` on the output of build_runner", ""]
        if not data["analyze"]:
            out += ["No errors.", ""]
        else:
            out += table(["Error", "Count", "Example"],
                         [[k, v["count"], v["example"]] for k, v in sorted(data["analyze"].items())])
    return out


def accuracy_rows(rows, label):
    out = []
    for row in rows:
        if "comparison" not in row:
            text = "not supported" if row.get("unsupported") else row["error"]
            out.append([*label(row), "-", "-", "-", "-", text])
            continue
        c = row["comparison"]
        json_missing = c["counts"].get("json_serializable", {}).get("missing", 0)
        note = row.get("drr_error", "")
        if row.get("dropped"):
            note = f"left out: {', '.join(row['dropped'])}. {note}"
        out.append([*label(row), total(c, "identical"), total(c, "equal_values"), total(c, "different"),
                    f"{total(c, 'missing')} ({json_missing} json)", note])
    return out


def render(path):
    found = [json.loads(f.read_text()) for f in sorted(RESULTS.glob("*.json"))]
    of = lambda kind: [d for d in found if d["kind"] == kind]
    bench = sorted(of("bench"), key=lambda d: d["libraries"])
    if not found:
        return
    out = ["# Stress test results", "", "Written by `tools/benchmark.py`.", ""]
    out += table(["Computer", ""], (bench or found)[-1]["computer"].items())
    for data in bench:
        out += render_bench(data)
    columns = ["Identical", "Equal values", "Different", "Missing", "Note"]
    if of("tag"):
        out += ["## Releases", ""]
        rows = [row for data in of("tag") for row in accuracy_rows(
            data["rows"], lambda r, d=data: [f"{d['tag']} ({d['size']})", r["profile"]])]
        out += table(["Release", "Profile", *columns], rows)
    for data in of("versions"):
        out += [f"## Every version, size {data['size']}", ""]
        short = lambda r: ", ".join(f"{k.split('_')[0]} {v}" for k, v in r["generators"].items())
        out += table(["Dart", "Versions", *columns],
                     accuracy_rows(data["rows"], lambda r: [r["dart"], short(r)]))
        out += [f"Note: {note}." for note in data["notes"]] + [""]
    out += ["## How to read this", "",
            "- Cold: without `.dart_tool/build` and without outputs, so build_runner also compiles "
            "its build script.",
            "- Peak RAM: the sum of the resident memory of all processes, sampled about every 100 ms "
            "with `ps`, the same way for both. Shared pages are counted once for each process. "
            "A very short run has few samples.",
            "- Largest single process: `maximum resident set size` of `/usr/bin/time -l`.",
            "- Equal values: envied without `randomSeed` uses new keys in each run. The files are "
            "not identical, but the decoded values and the rest of the code are the same.",
            f"- Date: {datetime.date.today()}.", ""]
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text("\n".join(out))


def main():
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--size", choices=stress.SIZES, default="small")
    parser.add_argument("--profile", default="dart35")
    parser.add_argument("--without", action="append", default=[], choices=["json"])
    parser.add_argument("--drr", default=ROOT / "target/release/drr")
    parser.add_argument("--sdk", help="Dart SDK folder. Default: from local/sdks.json")
    parser.add_argument("--runs", type=int, help="default: 3, or 1 for large")
    parser.add_argument("--timeout", type=int, default=3600, help="seconds for one build")
    parser.add_argument("--report", type=pathlib.Path, default=stress.EXAMPLE / "RESULTS.md")
    parser.add_argument("--no-analyze", action="store_true")
    parser.add_argument("--keep", action="store_true", help="keep the work copies")
    parser.add_argument("--all-versions", action="store_true")
    parser.add_argument("--limit", type=int, help="only the first packages of --all-versions")
    parser.add_argument("--dry-run", action="store_true",
                        help="with --all-versions: only resolve the packages")
    parser.add_argument("--tag", action="append")
    parser.add_argument("--all-tags", action="store_true")
    arguments = parser.parse_args()
    drr = pathlib.Path(arguments.drr).resolve()
    is_tag = bool(arguments.tag) or arguments.all_tags
    if arguments.dry_run:
        if not arguments.all_versions:
            parser.error("--dry-run needs --all-versions")
        return dry_run(arguments)
    if not is_tag and not drr.exists():
        parser.error(f"no program at {relative(drr)}: run `cargo build --release` or pass --drr")
    RESULTS.mkdir(parents=True, exist_ok=True)
    if is_tag:
        results = tags(arguments)
    elif arguments.all_versions:
        results = all_versions(arguments, drr)
    else:
        results = benchmark(arguments, drr)
    for name, data in results:
        (RESULTS / f"{name}.json").write_text(json.dumps(data, indent=1) + "\n")
    render(arguments.report.resolve())
    print(f"report: {relative(arguments.report.resolve())}")


if __name__ == "__main__":
    main()
