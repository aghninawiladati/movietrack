
# MovieTrack 🎬

MovieTrack adalah aplikasi mobile berbasis Flutter yang digunakan untuk mencatat dan mengelola daftar film. Pengguna dapat menambahkan film, melihat detail film, mengubah informasi, menghapus film, serta mencari film berdasarkan judul.

## Identitas Pengembang

- **Nama:** Aghnina Wiladati
- **NIM:** 701240102
- **Kelas:** SI 5D
- **Program Studi:** Sistem Informasi
- **Fakultas:** Fakultas Sains dan Teknologi
- **Perguruan Tinggi:** UIN Sulthan Thaha Saifuddin Jambi
- **Aplikasi:** MovieTrack
  
## Fitur Aplikasi

- Dashboard untuk melihat ringkasan jumlah film.
- Menambahkan film baru.
- Melihat daftar dan detail film.
- Mengedit informasi film.
- Menghapus film dengan konfirmasi.
- Mencari film berdasarkan judul.
- Mengatur status film: Sudah Ditonton dan Belum Ditonton.
- Menyimpan data secara permanen menggunakan SQLite.

## Teknologi dan Paket

- **Framework:** Flutter
- **Bahasa Pemrograman:** Dart
- **Database:** SQLite
- **State Management:** Provider
- **Paket yang Digunakan:**
  - sqflite
  - path
  - provider
  - cupertino_icons
  - flutter_test
  - flutter_lints
  - flutter_launcher_icons
- **Versi Dart SDK:** ^3.13.4
- **Versi Flutter:** 3.47.5

## Struktur Folder

```text
lib/
├── models/
├── providers/
├── screens/
├── services/
├── widgets/
└── main.dart
```

## Tampilan Aplikasi

### 1. Dashboard
![Dashboard](screenshots/dashboard.png)

### 2. Daftar Film
![Daftar Film](screenshots/daftar_film.png)

### 3. Form Tambah Film
![Form Tambah Film](screenshots/form_film.png)

### 4. Detail Film
![Detail Film](screenshots/detail_film.png)

### 5. Pencarian Film
![Pencarian Film](screenshots/pencarian_film.png)

## Cara Menjalankan Aplikasi

1. Clone repository ini.
2. Buka folder proyek di Visual Studio Code.
3. Jalankan perintah:

```bash
flutter pub get
```

4. Hubungkan perangkat Android.
5. Jalankan aplikasi:

```bash
flutter run
```

## Download APK

## Download APK

[Download MovieTrack v1.0.0](https://github.com/aghninawiladati/uas-mobile-701240102-movietrack/releases/tag/v1.0.0)

## Video Presentasi

Link video presentasi akan ditambahkan setelah selesai dibuat.

## Referensi

- Flutter: https://flutter.dev
- Dart: https://dart.dev
- Provider: https://pub.dev/packages/provider
- Sqflite: https://pub.dev/packages/sqflite
- Path: https://pub.dev/packages/path
- Cupertino Icons: https://pub.dev/packages/cupertino_icons
- Flutter Launcher Icons: https://pub.dev/packages/flutter_launcher_icons
