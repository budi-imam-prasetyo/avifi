# Changelog

Semua perubahan penting pada proyek ini didokumentasikan di file ini.
Format mengikuti [Keep a Changelog](https://keepachangelog.com/id/1.1.0/) dan [Semantic Versioning](https://semver.org/lang/id/).

## [1.0.0] - 2026-12-03

### Ditambahkan
- Context menu KDE Plasma "Convert ke AVIF" dengan empat preset kualitas (q95, q85, q70, Lossless)
- `avif-convert`: script konverter berbasis `avifenc` yang mendukung banyak file sekaligus
- Fallback ImageMagick untuk format yang tidak bisa dibaca `avifenc` (WebP, GIF, BMP, TIFF, SVG, dan lainnya)
- Notifikasi `kdialog` untuk hasil konversi dan daftar file yang gagal
- Proteksi penimpaan: output yang sudah ada diberi akhiran `-1`, `-2`, dst.
- `install.sh` dan `uninstall.sh` beserta pemeriksaan dependensi
- Deteksi file `.avif` yang sudah ada dan melewatinya

### Catatan
- Lokasi pasang context menu memakai `~/.local/share/applications/`, karena `kbuildsycoca6` di Plasma 6.8 tidak memindai `~/.local/share/kio/servicemenus/`
- Encoding memakai `--speed 10` (lossless: `--speed 8`) setelah uji performa menunjukkan waktu turun ~63% dengan selisih ukuran <1%
