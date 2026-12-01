#!/usr/bin/env bash
set -euo pipefail

# Build a Debian amd64 .deb package for GhostView.
# Usage: ./packaging/build_deb.sh <version> <binary_path> <output_dir>

VERSION="${1:-1.0.1}"
VERSION="${VERSION#v}"
BINARY_PATH="${2:-./GhostView}"
OUT_DIR="${3:-./dist}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

if [ ! -f "$BINARY_PATH" ]; then
    echo "Error: Binary not found at $BINARY_PATH" >&2
    exit 1
fi

ARCH="amd64"
PKG_NAME="ghostview_${VERSION}_${ARCH}"
WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT

PKG_ROOT="$WORK_DIR/$PKG_NAME"
mkdir -p "$PKG_ROOT/DEBIAN" \
         "$PKG_ROOT/usr/bin" \
         "$PKG_ROOT/usr/share/applications" \
         "$PKG_ROOT/usr/share/icons/hicolor/256x256/apps"

cp -f "$BINARY_PATH" "$PKG_ROOT/usr/bin/ghostview"
chmod 0755 "$PKG_ROOT/usr/bin/ghostview"
ln -sf ghostview "$PKG_ROOT/usr/bin/GhostView"

if [ -f "$ROOT_DIR/assets/ghostview.png" ]; then
    cp -f "$ROOT_DIR/assets/ghostview.png" "$PKG_ROOT/usr/share/icons/hicolor/256x256/apps/ghostview.png"
    chmod 0644 "$PKG_ROOT/usr/share/icons/hicolor/256x256/apps/ghostview.png"
fi

cat << 'DESKTOP_EOF' > "$PKG_ROOT/usr/share/applications/ghostview.desktop"
[Desktop Entry]
Version=1.0
Type=Application
Name=GhostView
GenericName=Image & GIF Viewer
GenericName[tr]=Resim ve GIF Görüntüleyici
Comment=Ultra-lightweight GPU-accelerated floating photo and GIF viewer
Comment[tr]=Ultra hafif donanım hızlandırmalı fotoğraf ve GIF görüntüleyici
TryExec=/usr/bin/ghostview
Exec=/usr/bin/ghostview %U
Icon=ghostview
Terminal=false
Categories=Graphics;Viewer;2DGraphics;RasterGraphics;Photography;
StartupNotify=true
MimeType=image/jpeg;image/jpg;image/pjpeg;image/png;image/x-png;image/gif;image/webp;image/bmp;image/x-bmp;image/x-ms-bmp;image/tiff;image/x-tiff;image/vnd.microsoft.icon;image/x-icon;image/x-ico;image/x-tga;image/x-icb;image/x-pcx;image/x-portable-anymap;image/x-portable-bitmap;image/x-portable-graymap;image/x-portable-pixmap;image/x-xbitmap;image/x-xpixmap;image/avif;image/heif;image/heic;
DESKTOP_EOF
chmod 0644 "$PKG_ROOT/usr/share/applications/ghostview.desktop"

INSTALLED_SIZE=$(du -sk "$PKG_ROOT/usr" | awk '{print $1}')

cat << CONTROL_EOF > "$PKG_ROOT/DEBIAN/control"
Package: ghostview
Version: $VERSION
Section: graphics
Priority: optional
Architecture: $ARCH
Maintainer: SkySoft / geataa <ilterurgup@gmail.com>
Homepage: https://github.com/geataa/GhostView
Installed-Size: $INSTALLED_SIZE
Depends: libc6, libstdc++6, libx11-6, libgl1
Recommends: zenity | kdialog, fonts-dejavu-core
Description: Ultra-lightweight floating photo and GIF viewer
 GhostView is a fast, frameless, translucent photo and animated GIF viewer
 with GPU acceleration, interactive crop toolbar, aspect ratio presets,
 symmetric resizing, and magic color eraser.
CONTROL_EOF
chmod 0644 "$PKG_ROOT/DEBIAN/control"

cat << 'POSTINST_EOF' > "$PKG_ROOT/DEBIAN/postinst"
#!/bin/sh
set -e
if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database -q /usr/share/applications || true
fi
if command -v gtk-update-icon-cache >/dev/null 2>&1; then
    gtk-update-icon-cache -q -t -f /usr/share/icons/hicolor || true
fi
exit 0
POSTINST_EOF
chmod 0755 "$PKG_ROOT/DEBIAN/postinst"

cat << 'POSTRM_EOF' > "$PKG_ROOT/DEBIAN/postrm"
#!/bin/sh
set -e
if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database -q /usr/share/applications || true
fi
if command -v gtk-update-icon-cache >/dev/null 2>&1; then
    gtk-update-icon-cache -q -t -f /usr/share/icons/hicolor || true
fi
exit 0
POSTRM_EOF
chmod 0755 "$PKG_ROOT/DEBIAN/postrm"

mkdir -p "$OUT_DIR"
dpkg-deb --build --root-owner-group "$PKG_ROOT" "$OUT_DIR/$PKG_NAME.deb"
echo "Created $OUT_DIR/$PKG_NAME.deb"
