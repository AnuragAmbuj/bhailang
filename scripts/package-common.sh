#!/usr/bin/env bash
# Shared setup for the Bhailang package scripts.
#
# Source this file, do not execute it:
#   source scripts/package-common.sh "${1:-dev}"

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
dist="$root/dist"
build="$root/build/release"

die() {
    echo "error: $*" >&2
    exit 1
}

require_binary() {
    [ -x "$binary" ] || die "$binary not found; run 'make' first"
    [ "$(uname -m)" = "x86_64" ] ||
        die "release artifacts must be built on x86_64 (got $(uname -m))"
    if ! file "$binary" | grep -q "statically linked"; then
        file "$binary" >&2
        die "$binary is not statically linked"
    fi
    if ldd "$binary" 2>&1 | grep -qE '=>|libc\.so|libpthread|libdl'; then
        ldd "$binary" >&2
        die "$binary has shared-library dependencies"
    fi
}

update_checksums() {
    mkdir -p "$dist"
    (
        cd "$dist"
        find . -maxdepth 1 -type f ! -name 'sha256sums.txt' -printf '%f\n' |
            LC_ALL=C sort |
            xargs -r sha256sum >sha256sums.txt
    )
}

print_artifacts() {
    echo "Release artifacts:"
    ls -lh "$dist"
    echo
    cat "$dist/sha256sums.txt"
}
