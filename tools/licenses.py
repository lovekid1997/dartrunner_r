"""Writes the licenses of all crates that are linked into drr."""
import json
import pathlib
import subprocess
import sys


def cargo(*args):
    return subprocess.run(["cargo", *args], check=True, capture_output=True, text=True).stdout


TARGETS = ["aarch64-apple-darwin", "aarch64-unknown-linux-gnu", "x86_64-unknown-linux-gnu", "x86_64-pc-windows-msvc"]
linked = {
    tuple(line.split()[:2])
    for line in cargo("tree", "-p", "drr_cli", "-e", "normal", "--prefix", "none", *(a for t in TARGETS for a in ("--target", t))).splitlines()
    if line
}
texts = {}
missing = []
for package in json.loads(cargo("metadata", "--format-version", "1"))["packages"]:
    name = f"{package['name']} {package['version']}"
    if package["source"] is None or (package["name"], "v" + package["version"]) not in linked:
        continue
    folder = pathlib.Path(package["manifest_path"]).parent
    files = [
        f
        for d in (folder, *list(folder.parents)[:2])
        for f in sorted(d.iterdir())
        if f.is_file() and f.name.upper().startswith(("LICENSE", "LICENCE", "COPYING", "NOTICE", "UNLICENSE"))
    ]
    label = f"{name} ({package['license']}) {package['repository'] or ''}".strip()
    if not files:
        missing.append(label)
    for file in files:
        texts.setdefault(file.read_text(errors="replace").strip(), []).append(label)
for text, names in sorted(texts.items(), key=lambda t: t[1]):
    print("=" * 78, *sorted(set(names)), "-" * 78, text, "", sep="\n")
if missing:
    print("no license file:", *missing, sep="\n", file=sys.stderr)
