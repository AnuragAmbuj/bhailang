#!/usr/bin/env bash
# Package bhaic for a GitHub release.
#
# Usage:
#   scripts/package-release.sh <version>
#
# Produces, under dist/:
#   bhaic-<version>-x86_64-linux        raw static binary
#   bhaic-<version>-x86_64-linux.tar.gz bundle (versioned)
#   bhaic-x86_64-linux                  raw static binary (latest alias)
#   bhaic-x86_64-linux.tar.gz           bundle (latest alias)
#   sha256sums.txt                      checksums for all of the above
#
# The bundle contains the compiler, man page, README, examples, and docs.

set -euo pipefail

version="${1:-dev}"
version="${version#v}"
version="${version//\//-}"
if [ -z "$version" ]; then
    version="dev"
fi

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"

binary="bhaic"
if [ ! -x "$binary" ]; then
    echo "error: $binary not found; run 'make' first" >&2
    exit 1
fi

arch="$(uname -m)"
if [ "$arch" != "x86_64" ]; then
    echo "error: release artifacts must be built on x86_64 (got $arch)" >&2
    exit 1
fi

if ! file "$binary" | grep -q "statically linked"; then
    echo "error: $binary is not statically linked" >&2
    file "$binary" >&2
    exit 1
fi

if ldd "$binary" 2>&1 | grep -qE '=>|libc\.so|libpthread|libdl'; then
    echo "error: $binary has shared-library dependencies" >&2
    ldd "$binary" >&2
    exit 1
fi

dist="$root/dist"
work="$root/build/release"
stage="$work/bhaic-x86_64-linux"

rm -rf "$stage"
mkdir -p "$stage" "$dist"

install -m 755 "$binary" "$stage/bhaic"
install -m 644 man/bhaic.1 "$stage/bhaic.1"
install -m 644 README.md "$stage/README.md"
cp -R examples "$stage/examples"
cp -R docs "$stage/docs"

# Build deterministic tarballs. The staging directory always has the stable
# name, so the extraction path is the same for versioned and latest archives.
make_tar() {
    local out="$1"
    tar -C "$work" \
        --sort=name \
        --mtime='UTC 2020-01-01' \
        --owner=0 \
        --group=0 \
        --numeric-owner \
        -cf - "bhaic-x86_64-linux" | gzip -n > "$out"
}

make_tar "$dist/bhaic-${version}-x86_64-linux.tar.gz"
make_tar "$dist/bhaic-x86_64-linux.tar.gz"

install -m 755 "$binary" "$dist/bhaic-${version}-x86_64-linux"
install -m 755 "$binary" "$dist/bhaic-x86_64-linux"

(
    cd "$dist"
    sha256sum \
        "bhaic-${version}-x86_64-linux" \
        "bhaic-${version}-x86_64-linux.tar.gz" \
        "bhaic-x86_64-linux" \
        "bhaic-x86_64-linux.tar.gz" \
        >sha256sums.txt
)

echo "Created release artifacts:"
ls -lh \
    "$dist/bhaic-${version}-x86_64-linux" \
    "$dist/bhaic-${version}-x86_64-linux.tar.gz" \
    "$dist/bhaic-x86_64-linux" \
    "$dist/bhaic-x86_64-linux.tar.gz" \
    "$dist/sha256sums.txt"
