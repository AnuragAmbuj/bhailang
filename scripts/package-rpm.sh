#!/usr/bin/env bash
# Build an RPM package for bhaic.
#
# Usage:
#   scripts/package-rpm.sh [version]
#
# Output:
#   dist/bhaic-<version>-1.x86_64.rpm
#   dist/bhaic-x86_64.rpm             (latest alias)
#
# rpmbuild is required. Set RPMBUILD=/path/to/rpmbuild if it is not in PATH.

set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=package-common.sh
source "$script_dir/package-common.sh" "${1:-dev}"

require_binary

rpmbuild_bin="${RPMBUILD:-rpmbuild}"
if ! command -v "$rpmbuild_bin" >/dev/null 2>&1; then
    die "rpmbuild not found; install rpm or set RPMBUILD=/path/to/rpmbuild"
fi
rpmbuild_bin="$(command -v "$rpmbuild_bin")"

# Support a relocatable local RPM toolchain, such as one unpacked with
# dpkg-deb into a temporary prefix.
prefix="$(cd "$(dirname "$rpmbuild_bin")/.." && pwd)"
if [ -z "${RPM_CONFIGDIR:-}" ] && [ -d "$prefix/lib/rpm" ]; then
    export RPM_CONFIGDIR="$prefix/lib/rpm"
fi
if [ -d "$prefix/lib/x86_64-linux-gnu" ]; then
    export LD_LIBRARY_PATH="$prefix/lib/x86_64-linux-gnu${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
fi

rpm_version="${version//-/_}"
topdir="$build/rpm"
rm -rf "$topdir"
mkdir -p "$topdir/BUILD" "$topdir/RPMS" "$topdir/SOURCES" \
    "$topdir/SPECS" "$topdir/SRPMS" "$topdir/BUILDROOT"

spec="$topdir/SPECS/bhaic.spec"
cat >"$spec" <<EOF
Name:           bhaic
Version:        $rpm_version
Release:        1
Summary:        Compiler for Serious Bhailang
License:        Proprietary
URL:            https://github.com/AnuragAmbuj/bhailang
Requires:       binutils
BuildArch:      x86_64

%description
bhaic compiles Hinglish-flavoured .bhai source into standalone,
statically linked Linux x86-64 executables. The compiler itself is
written in pure x86-64 assembly and has no shared-library dependencies.

GNU binutils (as and ld) is required to compile programs.

%install
rm -rf %{buildroot}
mkdir -p %{buildroot}/usr/bin
install -m 755 "$root/bhaic" %{buildroot}/usr/bin/bhaic
mkdir -p %{buildroot}/usr/share/man/man1
install -m 644 "$root/man/bhaic.1" %{buildroot}/usr/share/man/man1/bhaic.1
mkdir -p %{buildroot}/usr/share/doc/bhaic
install -m 644 "$root/README.md" %{buildroot}/usr/share/doc/bhaic/README.md
cp -R "$root/examples" %{buildroot}/usr/share/doc/bhaic/examples
cp -R "$root/docs" %{buildroot}/usr/share/doc/bhaic/docs

%files
%defattr(-,root,root,-)
/usr/bin/bhaic
/usr/share/man/man1/bhaic.1
/usr/share/doc/bhaic/README.md
/usr/share/doc/bhaic/examples
/usr/share/doc/bhaic/docs

%changelog
* $(LC_ALL=C date '+%a %b %d %Y') Anurag Ambuj <anuragambuj000@gmail.com> - $rpm_version-1
- Release $version.
EOF

mkdir -p "$dist"
"$rpmbuild_bin" -bb \
    --define "_topdir $topdir" \
    --define "__os_install_post %{nil}" \
    "$spec"

built="$topdir/RPMS/x86_64/bhaic-${rpm_version}-1.x86_64.rpm"
if [ ! -f "$built" ]; then
    echo "error: expected $built" >&2
    find "$topdir/RPMS" -type f >&2
    exit 1
fi

rpm="$dist/bhaic-${rpm_version}-1.x86_64.rpm"
install -m 644 "$built" "$rpm"
install -m 644 "$built" "$dist/bhaic-x86_64.rpm"

update_checksums

echo "Created:"
ls -lh "$rpm" "$dist/bhaic-x86_64.rpm"
