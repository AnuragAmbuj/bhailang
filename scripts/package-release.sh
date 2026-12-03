#!/usr/bin/env bash
# Package bhaic for a GitHub release.
#
# Usage:
#   scripts/package-release.sh [version]
#
# Produces, under dist/:
#   bhaic-<version>-x86_64-linux        raw static binary
#   bhaic-<version>-x86_64-linux.tar.gz bundle (versioned)
#   bhaic-x86_64-linux                  raw static binary (latest alias)
#   bhaic-x86_64-linux.tar.gz           bundle (latest alias)
#   bhaic_<version>_amd64.deb           Debian package
#   bhaic_amd64.deb                     Debian package (latest alias)
#   bhaic-<version>-1.x86_64.rpm        RPM package
#   bhaic-x86_64.rpm                    RPM package (latest alias)
#   sha256sums.txt                      checksums for all of the above
#
# The bundle contains the compiler, man page, README, examples, and docs.
# Native packages are built when dpkg-deb and rpmbuild are available.

set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=package-common.sh
source "$script_dir/package-common.sh" "${1:-dev}"

require_binary

# Start clean so checksums only cover this release.
rm -rf "$dist"
mkdir -p "$dist"

stage="$build/bhaic-x86_64-linux"
rm -rf "$stage"
mkdir -p "$stage"

install -m 755 "$binary" "$stage/bhaic"
install -m 644 man/bhaic.1 "$stage/bhaic.1"
install -m 644 README.md "$stage/README.md"
cp -R examples "$stage/examples"
cp -R docs "$stage/docs"

# Build deterministic tarballs. The staging directory always has the stable
# name, so the extraction path is the same for versioned and latest archives.
make_tar() {
    local out="$1"
    tar -C "$build" \
        --sort=name \
        --mtime='UTC 2020-01-01' \
        --owner=0 \
        --group=0 \
        --numeric-owner \
        -cf - "bhaic-x86_64-linux" | gzip -n >"$out"
}

make_tar "$dist/bhaic-${version}-x86_64-linux.tar.gz"
make_tar "$dist/bhaic-x86_64-linux.tar.gz"

install -m 755 "$binary" "$dist/bhaic-${version}-x86_64-linux"
install -m 755 "$binary" "$dist/bhaic-x86_64-linux"

if command -v dpkg-deb >/dev/null 2>&1; then
    "$script_dir/package-deb.sh" "$version"
else
    echo "skipping .deb (dpkg-deb not found)"
fi

rpmbuild_bin="${RPMBUILD:-rpmbuild}"
if command -v "$rpmbuild_bin" >/dev/null 2>&1; then
    "$script_dir/package-rpm.sh" "$version"
else
    echo "skipping .rpm (rpmbuild not found; set RPMBUILD=/path/to/rpmbuild)"
fi

update_checksums
print_artifacts
