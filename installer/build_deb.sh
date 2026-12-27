#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
./installer/build_unix.sh
PKG="file-organizer_1.0.0_amd64"
rm -rf "/tmp/$PKG"
mkdir -p "/tmp/$PKG/DEBIAN" "/tmp/$PKG/usr/bin" "/tmp/$PKG/usr/share/applications"
cp dist/FileOrganizer "/tmp/$PKG/usr/bin/file-organizer"
chmod 755 "/tmp/$PKG/usr/bin/file-organizer"
cat > "/tmp/$PKG/DEBIAN/control" <<EOF
Package: file-organizer
Version: 1.0.0
Section: utils
Priority: optional
Architecture: amd64
Maintainer: File Organizer
Description: Automatic file organizer by extension
EOF
cat > "/tmp/$PKG/usr/share/applications/file-organizer.desktop" <<EOF
[Desktop Entry]
Name=File Organizer
Exec=/usr/bin/file-organizer
Type=Application
Terminal=false
Categories=Utility;
EOF
dpkg-deb --build "/tmp/$PKG" dist/file-organizer_1.0.0_amd64.deb
echo "Built dist/file-organizer_1.0.0_amd64.deb"
