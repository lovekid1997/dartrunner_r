#!/usr/bin/env bash
# For CI: gets the Dart SDKs that the lock files in fixtures/ need, and runs
# `pub get` in each fixture.
# Usage: tools/ci_setup.sh <folder for the SDKs>
set -euo pipefail
sdks=$1
mkdir -p "$sdks"
sdks=$(cd "$sdks" && pwd)
cd "$(dirname "$0")/.."
case "$(uname -s)" in
  Darwin) system=macos ;;
  Linux) system=linux ;;
  *) system=windows ;;
esac
case "$(uname -m)" in
  arm64 | aarch64) cpu=arm64 ;;
  *) cpu=x64 ;;
esac
get_sdk() {
  [ -d "$sdks/$1/dart-sdk" ] && return
  mkdir -p "$sdks/$1"
  curl -fsSL --retry 3 -o "$sdks/$1/sdk.zip" \
    "https://storage.googleapis.com/dart-archive/channels/stable/release/$1/sdk/dartsdk-$system-$cpu-release.zip"
  if [ $system = windows ]; then
    # Reads zip files, and there is no unzip.
    /c/Windows/System32/tar.exe -xf "$(cygpath -w "$sdks/$1/sdk.zip")" -C "$(cygpath -w "$sdks/$1")"
  else
    unzip -q "$sdks/$1/sdk.zip" -d "$sdks/$1"
  fi
  rm "$sdks/$1/sdk.zip"
}
for version in 2.18.5 3.5.4 3.10.9 3.13.7; do get_sdk $version & done
for job in $(jobs -p); do wait "$job"; done
get_packages() {
  need=$(grep -A1 '^sdks' "fixtures/$1/pubspec.lock" | tail -1 | sed 's/.*">=\([0-9]*\.[0-9]*\).*/\1/')
  case $need in
    2.*) version=2.18.5 ;;
    3.[0-5]) version=3.5.4 ;;
    3.1[1-9]) version=3.13.7 ;;
    *) version=3.10.9 ;;
  esac
  cd "fixtures/$1"
  "$sdks/$version/dart-sdk/bin/dart" pub get >/dev/null || {
    echo "pub get failed: $1" >&2
    exit 1
  }
}
# go_router_builder asks for a version of Flutter.
FLUTTER_ROOT=$PWD/fixtures/flutter_sdk_stub
[ $system = windows ] && FLUTTER_ROOT=$(cygpath -m "$FLUTTER_ROOT")
export FLUTTER_ROOT
export -f get_packages
export sdks
# xargs fails when one of them fails.
ls fixtures/*/pubspec.lock | xargs -n1 dirname | xargs -n1 basename | xargs -P 4 -I{} bash -c 'get_packages {}'
git diff --exit-code --stat -- fixtures
