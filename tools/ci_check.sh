#!/usr/bin/env bash
# For CI: runs a built program on each fixture, as a user would.
# Usage: tools/ci_check.sh <program> <Dart SDK>
set -euo pipefail
program=$1
sdk=$2
cd "$(dirname "$0")/.."
export DRR_FIXTURE_VAR='from the system'
failed=0
for lock in fixtures/*/pubspec.lock; do
  folder=$(dirname "$lock")
  case "$program $folder" in
    # The assets are in another order there.
    *.exe\ */flutter_gen_order) continue ;;
  esac
  if result=$("$program" check "$folder" --sdk "$sdk" --no-cache 2>&1); then
    echo "ok $folder: $(tail -1 <<<"$result")"
  else
    echo "FAILED $folder"
    tail -20 <<<"$result"
    failed=1
  fi
done
exit $failed
