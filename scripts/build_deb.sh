#!/usr/bin/env bash
# Wraps the Rust Tidings binary into a .deb.   scripts/build_deb.sh <tidings binary> <version> <out dir>
set -euo pipefail
bin=$1 version=$2 out=$3
here=$(cd "$(dirname "$0")/.." && pwd)
id=io.github.quezka.Tidings
arch=$(dpkg --print-architecture)
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
install -Dm755 "$bin" "$stage/usr/bin/tidings"
install -Dm644 "$here/packaging/$id.desktop" "$stage/usr/share/applications/$id.desktop"
install -Dm644 "$here/packaging/$id.metainfo.xml" "$stage/usr/share/metainfo/$id.metainfo.xml"
install -Dm644 "$here/packaging/icon.svg" "$stage/usr/share/icons/hicolor/scalable/apps/$id.svg"
mkdir -p "$stage/usr/share/doc/quezka-tidings"
cat > "$stage/usr/share/doc/quezka-tidings/copyright" <<COPY
Format: https://www.debian.org/doc/packaging-manuals/copyright-format/1.0/
Upstream-Name: Tidings
Source: https://github.com/Quezka/tidings

Files: *
Copyright: $(date +%Y) Quezka <arsdom15@gmail.com>
License: GPL-3.0-only
 On Debian systems, the full text of the GNU General Public License version 3
 can be found in /usr/share/common-licenses/GPL-3.
COPY
size=$(du -sk "$stage/usr" | cut -f1)
mkdir -p "$stage/DEBIAN"
cat > "$stage/DEBIAN/control" <<CONTROL
Package: quezka-tidings
Version: $version
Architecture: $arch
Maintainer: Quezka <arsdom15@gmail.com>
Installed-Size: $size
Depends: libc6, curl, libxkbcommon0, libwayland-client0, libvulkan1 | libegl1
Section: news
Priority: optional
Homepage: https://github.com/Quezka/tidings
Description: Your own news reader
 Tidings pulls news from the sources you choose, groups the same story
 across them, shows which side isn't covering it, and follows the stocks
 you care about. Everything stays on your computer.
CONTROL
mkdir -p "$out"
dpkg-deb --root-owner-group -Zxz --build "$stage" "$out/quezka-tidings_${version}_${arch}.deb"
