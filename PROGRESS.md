# PROGRESS

## Status: v1.0.0 — selesai dan teruji

Terakhir diperbarui: 2026-12-03

## Yang sudah jalan

- [x] Context menu muncul di KDE Plasma 6.8 (terverifikasi masuk cache `ksycoca6`)
- [x] Konversi PNG, JPEG, WebP, GIF, BMP, TIFF, SVG
- [x] Empat preset kualitas termasuk lossless
- [x] Batch multi-file
- [x] Nama file dengan spasi (`Foto Liburan.JPG` → `Foto Liburan.avif`)
- [x] Proteksi penimpaan (`nama-1.avif`)
- [x] File `.avif` yang sudah ada dilewati
- [x] Notifikasi hasil + daftar file gagal
- [x] Installer dan uninstaller

## Hasil pengujian

| Uji | Hasil |
|---|---|
| Batch 7 file campuran format | 2 detik, semua berhasil |
| Lossless (300×300) | 0 dari 90.000 piksel berbeda |
| Rasio ukuran JPG 440K q85 | 273K (hemat 38%) |
| Nama file berspasi | berhasil |
| Output sudah ada | jadi `-1.avif`, sumber tidak ditimpa |
| Format tidak didukung tanpa ImageMagick | gagal dengan pesan jelas, bukan crash |

## Catatan teknis penting

**Lokasi `~/.local/share/kio/servicemenus/` tidak dibaca kbuildsycoca6 di Plasma 6.8.**
Sudah diuji berulang dengan entri probe: menaruh file `.desktop` di sana tidak muncul di cache menu. Yang dipindai hanya `/usr/share/kio/servicemenus` (sistem) dan `~/.local/share/applications` (user). Karena itu menu dipasang ke `applications/`.

**`avifenc` hanya menerima PNG, JPEG, Y4M.**
WebP/BMP/GIF/TIFF/SVG harus didekode dulu lewat ImageMagick ke PNG sementara. Tanpa fallback ini, 5 dari 7 format yang diuji gagal.

**Pemotongan string di cache sycoca.**
Saat mendiagnosis, grep string panjang seperti `Kualitas Terbaik` selalu menghasilkan 0 karena tabel string menyimpan potongan per segmen. Gunakan pencarian per kata (`Kualitas`) atau minimal 3 karakter.

## Ide pengembangan berikutnya

- [ ] Opsi hapus file sumber otomatis setelah konversi (butuh konfirmasi dulu)
- [ ] Preset ukuran maksimum (resize saat konversi)
- [ ] Dukungan KDE Plasma 5 lewat `kbuildsycoca5` (sudah ada di installer, belum diuji)
- [ ] Mode rekursif untuk folder
- [ ] Integrasi `cavif` sebagai encoder alternatif bila tersedia
