# avifi

Context menu KDE Plasma untuk mengonversi gambar apa pun ke format **AVIF** lewat `avifenc`.

Klik kanan satu atau beberapa gambar di Dolphin, pilih **Convert ke AVIF**, lalu tentukan kualitasnya. Hasil `.avif` disimpan di folder yang sama.

## Fitur

- Empat preset kualitas: q95, q85, q70, dan Lossless
- Konversi banyak file sekaligus
- Mendukung PNG, JPEG, WebP, GIF, BMP, TIFF, SVG, ICNS, XCF, HEIC, JXL, dan format ImageMagick lainnya
- Tidak pernah menimpa file: output yang sudah ada otomatis diberi akhiran `-1`, `-2`, dst.
- Notifikasi desktop setiap selesai, lengkap dengan daftar file yang gagal
- Nama file dengan spasi dan karakter non-ASCII aman

## Kebutuhan

| Paket | Kegunaan | Wajib |
|---|---|---|
| `libavif` (`avifenc`) | encoder AVIF utama | ya |
| `imagemagick` (`magick`) | dekode format selain PNG/JPEG | disarankan |
| `kdialog` | notifikasi desktop | opsional |
| KDE Plasma 6 + Dolphin | context menu | ya |

Install di Arch/CachyOS:

```bash
sudo pacman -S libavif imagemagick
```

Debian/Ubuntu:

```bash
sudo apt install libavif-bin imagemagick
```

Fedora:

```bash
sudo dnf install libavif-tools ImageMagick
```

## Instalasi

```bash
git clone https://github.com/budi-imam-prasetyo/avifi.git
cd avifi
./install.sh
```

Installer menyalin dua file:

- `avif-convert` → `~/.local/bin/avif-convert`
- `convert-to-avif.desktop` → `~/.local/share/applications/convert-to-avif.desktop`

Setelah itu `kbuildsycoca6` dijalankan ulang otomatis.

Jika menu belum muncul, restart Dolphin:

```bash
kbuildsycoca6 --noincremental && pkill dolphin
```

## Uninstall

```bash
./uninstall.sh
```

**Paling sering terlewat: Dolphin punya whitelist `~/.config/kservicemenurc`.** Menu yang tidak tercantum di sana tidak dirender sama sekali, walaupun sudah benar masuk cache `ksycoca6` dan MIME-nya cocok. `install.sh` menambahkan entri `convert-to-avif=true` otomatis; kalau memasang manual, tambahkan sendiri di bawah `[Show]`.

## Pemakaian lewat terminal

Script-nya juga bisa dipanggil langsung:

```bash
avif-convert 85 foto.jpg desain.png
avif-convert 100 artwork.png     # lossless
```

Argumen pertama adalah kualitas (0–100), sisanya daftar file.

## Preset kualitas

| Preset | `-q` | Kapan dipakai |
|---|---|---|
| Kualitas Terbaik | 95 | arsitektur, foto detail tinggi, siap cetak |
| Kualitas Tinggi | 85 | default sehari-hari, penghematan besar tanpa kerusakan terlihat |
| Kualitas Sedang | 70 | thumbnail, gambar web, prioritas ukuran terkecil |
| Lossless | — | butuh piksel identik (sudah diuji 0 dari 90.000 piksel berbeda) |

## Catatan teknis

**`avifenc` hanya bisa membaca PNG, JPEG, dan Y4M.** File WebP, GIF, BMP, TIFF, SVG, dan lainnya didekode dulu oleh ImageMagick ke PNG sementara, lalu di-encode. Tanpa ImageMagick, format tersebut akan gagal dengan pesan jelas.

**Encoding memakai `--speed 10`.** Pengujian pada PNG 1600×1200 menunjukkan speed 10 hanya butuh 0,29 detik sementara speed 6 butuh 0,79 detik, dengan selisih ukuran output di bawah 1%. Lossless diturunkan ke speed 8 karena masih dalam batas wajar.

**Lokasi file `.desktop` sengaja di `~/.local/share/applications/`,** bukan `~/.local/share/kio/servicemenus/`. Pada Plasma 6.8, `kbuildsycoca6` tidak memindai folder `kio/servicemenus` milik user — hanya versi sistem di `/usr/share/kio/servicemenus`. Ini sudah diverifikasi dengan entri uji. Menaruhnya di `applications/` membuatnya benar-benar masuk cache menu.

## Struktur repo

```
avifi/
├── avif-convert              # script konverter
├── convert-to-avif.desktop   # definisi context menu
├── install.sh                # pemasang
├── uninstall.sh              # pencabut
├── README.md
├── CHANGELOG.md
├── PROGRESS.md
└── LICENSE
```

## Lisensi

MIT — lihat [LICENSE](LICENSE).
