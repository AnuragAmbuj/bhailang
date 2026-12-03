#!/usr/bin/env bash
# Build a Debian package for bhaic.
#
# Usage:
#   scripts/package-deb.sh [version]
#
# Output:
#   dist/bhaic_<version>_amd64.deb
#   dist/bhaic_amd64.deb            (latest alias)

set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=package-common.sh
source "$script_dir/package-common.sh" "${1:-dev}"

require_binary

if ! command -v dpkg-deb >/dev/null 2>&1; then
    die "dpkg-deb not found; install dpkg"
fi

pkgdir="$build/deb/bhaic_${version}_amd64"
rm -rf "$pkgdir"
mkdir -p \
    "$pkgdir/DEBIAN" \
    "$pkgdir/usr/bin" \
    "$pkgdir/usr/share/man/man1" \
    "$pkgdir/usr/share/doc/bhaic"

install -m 755 "$binary" "$pkgdir/usr/bin/bhaic"
gzip -9 -n -c man/bhaic.1 >"$pkgdir/usr/share/man/man1/bhaic.1.gz"
install -m 644 README.md "$pkgdir/usr/share/doc/bhaic/README.md"
cp -R examples "$pkgdir/usr/share/doc/bhaic/examples"
cp -R docs "$pkgdir/usr/share/doc/bhaic/docs"

cat >"$pkgdir/usr/share/doc/bhaic/copyright" <<'EOF'
Format: https://www.debian.org/doc/packaging-manuals/copyright-format/1.0/
Upstream-Name: bhailang
Source: https://github.com/AnuragAmbuj/bhailang

Files: *
Copyright: 2026 Anurag Ambuj
License: unlicensed
 This repository does not currently include a license file. All rights
 are reserved by the copyright holder.
EOF

changelog="$(mktemp)"
cat >"$changelog" <<EOF
bhaic ($version) unstable; urgency=medium

  * Release $version.

 -- Anurag Ambuj <anuragambuj000@gmail.com>  $(LC_ALL=C date -R)
EOF
gzip -9 -n -c "$changelog" >"$pkgdir/usr/share/doc/bhaic/changelog.Debian.gz"
rm -f "$changelog"
chmod 644 \
    "$pkgdir/usr/share/doc/bhaic/README.md" \
    "$pkgdir/usr/share/doc/bhaic/changelog.Debian.gz" \
    "$pkgdir/usr/share/doc/bhaic/copyright"

# Generate the optional-but-recommended DEBIAN/md5sums file.
(
    cd "$pkgdir"
    find . -type f ! -path './DEBIAN/*' -printf '%P\n' |
        LC_ALL=C sort |
        xargs -r md5sum >DEBIAN/md5sums
)

installed_size="$(du -sk "$pkgdir" | cut -f1)"
cat >"$pkgdir/DEBIAN/control" <<EOF
Package: bhaic
Version: $version
Section: devel
Priority: optional
Architecture: amd64
Depends: binutils
Installed-Size: $installed_size
Maintainer: Anurag Ambuj <anuragambuj000@gmail.com>
Homepage: https://github.com/AnuragAmbuj/bhailang
Description: compiler for Serious Bhailang
 bhaic compiles Hinglish-flavoured .bhai source into standalone,
 statically linked Linux x86-64 executables. The compiler itself is
 written in pure x86-64 assembly and has no shared-library
 dependencies.
 .
 GNU binutils (as and ld) is required to compile programs.
EOF

mkdir -p "$dist"
deb="$dist/bhaic_${version}_amd64.deb"
dpkg-deb --build --root-owner-group "$pkgdir" "$deb" >/dev/null
install -m 644 "$deb" "$dist/bhaic_amd64.deb"

update_checksums

echo "Created:"
ls -lh "$deb" "$dist/bhaic_amd64.deb"
