#!/usr/bin/env bash
# Uninstaller untuk KDE Plasma "Convert ke AVIF" context menu.

set -euo pipefail

BIN_DIR="${XDG_BIN_HOME:-$HOME/.local/bin}"
MENU_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/kio/servicemenus"

rm -f "$BIN_DIR/avif-convert"
rm -f "$MENU_DIR/convert-to-avif.desktop"
# Bersihkan sisa pemasangan lama (lokasi salah di Plasma 5 / versi installer awal)
rm -f "${XDG_DATA_HOME:-$HOME/.local/share}/applications/convert-to-avif.desktop"

# Hapus dari whitelist Dolphin
RC="${XDG_CONFIG_HOME:-$HOME/.config}/kservicemenurc"
if [ -f "$RC" ]; then
    sed -i '/^convert-to-avif=true$/d' "$RC"
fi

if command -v kbuildsycoca6 >/dev/null 2>&1; then
    kbuildsycoca6 --noincremental >/dev/null 2>&1 || true
fi

echo "Dihapus:"
echo "  $BIN_DIR/avif-convert"
echo "  $MENU_DIR/convert-to-avif.desktop"
