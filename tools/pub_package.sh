#!/bin/sh
# Builds the programs and completes the pub.dev package in pub/. Publishes
# nothing. The programs for Linux and Windows come from the CI run of this commit:
#   gh run download <run> -D <folder>
#   tools/pub_package.sh <folder>
# Without a folder, Docker builds them.
set -eu
programs=${1:-}
[ -z "$programs" ] || programs=$(cd "$programs" && pwd)
cd "$(git rev-parse --show-toplevel)"
version=$(sed -n 's/^version = "\(.*\)"/\1/p' Cargo.toml)
grep -qx "version: $version" pub/pubspec.yaml || {
  echo "the versions in Cargo.toml and pub/pubspec.yaml differ" >&2
  exit 1
}
command -v cargo >/dev/null || {
  echo "cargo is not on PATH" >&2
  exit 1
}
# Nothing of an older release may stay when a step fails.
for folder in macos_arm64 linux_arm64 linux_x64 windows_x64; do
  rm -rf "pub/lib/src/$folder"
done
# The program must not contain the paths of this machine.
RUSTFLAGS="--remap-path-prefix=$HOME=/build" CARGO_TARGET_DIR=target/pub \
  cargo build --release --locked --target aarch64-apple-darwin
mkdir -p pub/lib/src/macos_arm64
cp target/pub/aarch64-apple-darwin/release/drr pub/lib/src/macos_arm64/drr
strip -x pub/lib/src/macos_arm64/drr
codesign --force --sign - pub/lib/src/macos_arm64/drr
if [ -n "$programs" ]; then
  for folder in linux_arm64 linux_x64; do
    mkdir -p "pub/lib/src/$folder"
    cp "$programs/$folder/drr" "pub/lib/src/$folder/drr"
    chmod 755 "pub/lib/src/$folder/drr"
  done
  mkdir -p pub/lib/src/windows_x64
  cp "$programs/windows_x64/drr.exe" pub/lib/src/windows_x64/drr.exe
else
  echo "without the program for Windows: only CI builds it" >&2
  docker build -q -t drr-build tools/linux >/dev/null
  docker run --rm -v "$PWD:/src:ro" -v drr-target:/target \
    -v drr-cargo:/usr/local/cargo/registry -v drr-git:/usr/local/cargo/git \
    drr-build cargo build --release --locked \
    --target aarch64-unknown-linux-gnu --target x86_64-unknown-linux-gnu
  for system in linux_arm64:aarch64:strip linux_x64:x86_64:x86_64-linux-gnu-strip; do
    IFS=: read -r folder cpu strip <<EOF
$system
EOF
    mkdir -p "pub/lib/src/$folder"
    # Through a pipe: the container cannot write to the repository.
    docker run --rm -v drr-target:/target:ro drr-build sh -c \
      "$strip -o /tmp/drr /target/$cpu-unknown-linux-gnu/release/drr && cat /tmp/drr" \
      >"pub/lib/src/$folder/drr"
    chmod 755 "pub/lib/src/$folder/drr"
  done
fi
python3 tools/licenses.py >pub/THIRD_PARTY_LICENSES.txt
# The tab "Example" of pub.dev.
mkdir -p pub/example
{
  printf '# Example\n\n'
  printf 'Add the package, then write the generated files:\n\n'
  printf '```sh\ndart pub add --dev dartrunner_r\ndart run dartrunner_r build\n```\n\n'
  printf 'A `build.yaml` with options of all generators:\n\n```yaml\n'
  cat example/build.yaml
  printf '```\n'
} >pub/example/README.md
cp AGENTS.md CHANGELOG.md LICENSE THIRD_PARTY_NOTICES.md pub/
for program in pub/lib/src/*/drr*; do
  grep -qa "$version" "$program" || {
    echo "$program is not version $version" >&2
    exit 1
  }
done
if grep -rnaoiE --exclude-dir=.dart_tool -e '/Users/[a-z]+' -f local/blocked_terms.txt pub; then
  echo "private information in pub/" >&2
  exit 1
fi
