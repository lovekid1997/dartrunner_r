#!/usr/bin/env bash
# The steps of a release. Each one stops at the first problem.
#   tools/release.sh ready <run>     on the release branch: is every job of this CI run green, for this commit?
#                                    Then builds the package in pub/ and tries to publish it.
#   tools/release.sh publish <run>   on main, after the merge: tags the commit and publishes pub/.
# DART is the program for `pub publish`, by default `dart`.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
step=${1:-} run=${2:-}
fail() {
  echo "release: $*" >&2
  exit 1
}
[ -n "$run" ] || fail "usage: tools/release.sh ready|publish <run>"
version=$(sed -n 's/^version = "\(.*\)"/\1/p' Cargo.toml)
[ -z "$(git status --porcelain)" ] || fail "there are changes that are not committed"

# A job without a step did not run: GitHub had no machine for it.
jobs=$(gh run view "$run" --json jobs --jq '.jobs[] | [.conclusion, (.steps | length), .name] | @tsv')
[ -n "$jobs" ] || fail "run $run has no jobs"
bad=$(printf '%s\n' "$jobs" | awk -F'\t' '!($1 == "success" && $2 > 0) && !($1 == "skipped" && $3 == "originals")')
[ -z "$bad" ] || fail "not green in run $run:
$bad"
tested=$(gh run view "$run" --json headSha --jq .headSha)
git cat-file -e "$tested^{commit}" 2>/dev/null || fail "commit $tested is not here: git fetch"
# For `publish`, the merge commit has another name but must have the same files.
git diff --quiet "$tested" HEAD || fail "the files of HEAD are not those of run $run"
grep -q "^## $version\$" CHANGELOG.md || fail "CHANGELOG.md has no section for $version"
if git ls-remote --exit-code --tags origin "v$version" >/dev/null; then
  fail "the tag v$version is already there"
fi

programs_are_those_of_ci() {
  for file in linux_arm64/drr linux_x64/drr windows_x64/drr.exe; do
    cmp "$1/$file" "pub/lib/src/$file" || fail "pub/lib/src/$file is not from run $run"
  done
  [ "$(pub/lib/src/macos_arm64/drr --version)" = "drr_cli $version" ] || fail "the program for macOS is not $version"
}
folder=$(mktemp -d)
trap 'rm -rf "$folder"' EXIT
gh run download "$run" -D "$folder"

case $step in
  ready)
    sh tools/pub_package.sh "$folder"
    programs_are_those_of_ci "$folder"
    (cd pub && "${DART:-dart}" pub publish --dry-run)
    echo "$version is ready: merge, then tools/release.sh publish $run"
    ;;
  publish)
    [ "$(git branch --show-current)" = main ] || fail "not on main"
    git fetch -q origin main
    [ "$(git rev-parse HEAD)" = "$(git rev-parse origin/main)" ] || fail "main is not that of origin"
    programs_are_those_of_ci "$folder"
    (cd pub && "${DART:-dart}" pub publish --dry-run) >/dev/null
    git tag "v$version"
    git push origin "v$version"
    (cd pub && "${DART:-dart}" pub publish --force)
    ;;
  *) fail "no step $step" ;;
esac
