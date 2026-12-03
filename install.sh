#!/usr/bin/env bash
# Installer untuk KDE Plasma "Convert ke AVIF" context menu.

set -euo pipefail

SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="${XDG_BIN_HOME:-$HOME/.local/bin}"
MENU_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/kio/servicemenus"

echo "==> Memeriksa dependensi"
missing=0
for cmd in avifenc; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo "    [!] $cmd tidak ditemukan"
        missing=1
    fi
done
command -v magick >/dev/null 2>&1 || echo "    [!] ImageMagick (magick) tidak ada — format selain PNG/JPEG akan gagal"
command -v kdialog >/dev/null 2>&1 || echo "    [!] kdialog tidak ada — notifikasi akan dilewati"

if [ "$missing" -eq 1 ]; then
    echo
    echo "Install dependensi dulu:"
    echo "  Arch/CachyOS : sudo pacman -S libavif imagemagick"
    echo "  Debian/Ubuntu: sudo apt install libavif-bin imagemagick"
    echo "  Fedora       : sudo dnf install libavif-tools ImageMagick"
    exit 1
fi

echo "==> Memasang script"
install -Dm755 "$SRC_DIR/avif-convert" "$BIN_DIR/avif-convert"
echo "    $BIN_DIR/avif-convert"

echo "==> Memasang context menu"
# Plasma 6 membaca service menu dari kio/servicemenus, bukan applications/.
# File HARUS executable (bit +x), kalau tidak Dolphin mengabaikannya diam-diam.
install -Dm755 "$SRC_DIR/convert-to-avif.desktop" "$MENU_DIR/convert-to-avif.desktop"
echo "    $MENU_DIR/convert-to-avif.desktop"

echo "==> Mendaftarkan menu ke whitelist Dolphin (kservicemenurc)"
# Dolphin hanya menampilkan servicemenu yang tercantum di ~/.config/kservicemenurc.
# Tanpa entri ini menu terdaftar di sycoca tapi tidak pernah dirender.
RC="${XDG_CONFIG_HOME:-$HOME/.config}/kservicemenurc"
touch "$RC"
if ! grep -qx 'convert-to-avif=true' "$RC"; then
    if grep -q '^\[Show\]' "$RC"; then
        printf 'convert-to-avif=true\n' >> "$RC"
    else
        printf '[Show]\nconvert-to-avif=true\n' >> "$RC"
    fi
    echo "    ditambahkan ke $RC"
else
    echo "    sudah terdaftar"
fi

echo "==> Menyegarkan cache menu KDE"
if command -v kbuildsycoca6 >/dev/null 2>&1; then
    kbuildsycoca6 --noincremental >/dev/null 2>&1 || true
elif command -v kbuildsycoca5 >/dev/null 2>&1; then
    kbuildsycoca5 --noincremental >/dev/null 2>&1 || true
fi

echo
echo "Selesai. Klik kanan gambar di Dolphin -> 'Convert ke AVIF'."
echo "Jika menu belum muncul, jalankan: kbuildsycoca6 --noincremental && pkill dolphin"
