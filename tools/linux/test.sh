#!/bin/sh
# Runs all tests in a Linux container with the Dart SDK of the Flutter image.
# The repository is mounted at /src and copied: nothing here is changed.
set -eu
mkdir -p /work
cd /src
# Only tracked files, without the package configurations of the host.
git -c safe.directory=/src ls-files -z | tar --null -T - -cf - | tar -xf - -C /work
cd /work
for package in fixtures/*/pubspec.yaml; do
  folder=$(dirname "$package")
  (cd "$folder" && dart pub get --offline >/dev/null 2>&1 || dart pub get >/dev/null) ||
    echo "pub get failed: $folder"
done
git -c safe.directory=/src -C /src diff --quiet HEAD -- fixtures || echo "note: fixtures have local changes"
export DRR_SDK="${DRR_SDK:-/sdk}"
cargo test --release --locked 2>&1 | grep -E "^error|FAILED|panicked|test result: .* [1-9][0-9]* (passed|failed)" -A3
