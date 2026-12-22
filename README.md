# CatatBayar

Aplikasi mobile pencatat tagihan bulanan berbasis Flutter. Pengguna dapat mencatat tagihan (listrik, air, internet, kos, dan lainnya), memantau tagihan yang belum dibayar, dan melihat penanda untuk tagihan yang terlambat.

## Masalah yang Diselesaikan

Tagihan bulanan sering terlupa atau terlambat dibayar karena tidak tercatat di satu tempat. CatatBayar membantu mencatat tagihan, memantau status pembayaran, dan melihat tagihan yang mendekati atau melewati jatuh tempo.

## Identitas

- Nama: Rasti Farisyah
- NIM: 701240106
- Kelas: SI 5D
- Mata kuliah: Pemrograman Mobile (SIF65005)
- Dosen pengampu: Ahmad Nasukha, S.Hum., M.S.I

## Fitur

- Tambah, lihat, ubah, dan hapus tagihan (hapus dilengkapi dialog konfirmasi)
- Form input dengan validasi (nama, nominal, dan tanggal jatuh tempo wajib diisi)
- Tandai tagihan sudah dibayar atau belum dibayar
- Beranda berisi total tagihan yang belum dibayar dan tagihan dengan jatuh tempo terdekat
- Pencarian berdasarkan nama tagihan dan filter status (semua, belum bayar, lunas)
- Penanda tagihan yang terlambat
- Data tersimpan permanen di perangkat menggunakan SQLite
- Penanganan keadaan memuat (loading), data kosong, dan galat (error)

## Screenshot

| Beranda | Daftar Tagihan |
|---|---|
| ![Beranda](screenshots/01_beranda.jpg) | ![Daftar Tagihan](screenshots/02_daftar_tagihan.jpg) |

| Form Tagihan | Detail Tagihan |
|---|---|
| ![Form Tagihan](screenshots/03_form_tagihan.jpg) | ![Detail Tagihan](screenshots/04_detail_tagihan.jpg) |

| Dialog Konfirmasi Hapus |
|---|
| ![Dialog Hapus](screenshots/05_dialog_hapus.jpg) |

## Teknologi dan Paket

- Flutter 3.47.5 dan Dart 3.13.4 (Material 3)
- Penyimpanan data: SQLite
- Paket pub.dev:
  - `provider`: state management
  - `sqflite`: database SQLite
  - `path`: pengelolaan lokasi berkas database
  - `intl`: format rupiah dan tanggal
  - `flutter_launcher_icons`: pembuat ikon aplikasi (dev dependency)
- Ikon aplikasi dibuat dengan bantuan AI (Claude)
- Gaya tampilan terinspirasi dari referensi desain UI "Mood Diary - Desert" (hanya gaya warna dan bentuk kartu, tanpa memakai aset aslinya)

## Struktur Folder

```
lib/
├── models/       # class model data (Tagihan)
├── providers/    # state management (TagihanProvider)
├── screens/      # halaman aplikasi
├── services/     # akses database SQLite
├── theme/        # warna dan tema
├── widgets/      # komponen yang dipakai ulang
└── main.dart
```

## Cara Menjalankan

1. Pastikan Flutter sudah terpasang, lalu clone repositori ini:
   ```
   git clone https://github.com/rastifarisyah/uas-mobile-701240106-catatbayar.git
   cd uas-mobile-701240106-catatbayar
   ```
2. Pasang dependensi:
   ```
   flutter pub get
   ```
3. Sambungkan HP Android (USB debugging aktif) atau jalankan emulator Android, lalu:
   ```
   flutter run
   ```

Catatan: paket `sqflite` tidak berjalan di web, jadi gunakan perangkat atau emulator Android.

## Unduh APK

Unduh file APK release di halaman Releases:
[CatatBayar v1.0.0](https://github.com/rastifarisyah/uas-mobile-701240106-catatbayar/releases/tag/v1.0.0)

Pada halaman tersebut, klik file `CatatBayar_701240106_v1.0.0.apk` di bagian Assets untuk mengunduh.

## Video Penjelasan

<tautan-video>

## Pemakaian AI

Alat bantu AI (Claude dan Gemini) dipakai untuk membantu penulisan kode, perancangan tampilan, dan pembuatan ikon. Rincian bagian yang dibantu AI dicantumkan pada lampiran laporan.