<div align="center">

# 💊 MedTime

**Tepat Waktu, Tepat Dosis, Sehat Selalu**

Aplikasi pengingat minum obat berbasis Flutter dan Firebase.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![Material 3](https://img.shields.io/badge/Material_3-757575?style=for-the-badge&logo=materialdesign&logoColor=white)

</div>

---

## 📖 Tentang Proyek

**MedTime** membantu pengguna mengonsumsi obat secara teratur. Pengguna mencatat obat beserta dosis, aturan pakai, dan foto resep, lalu membuat jadwal harian untuk rentang tanggal tertentu. Saat waktunya tiba, aplikasi menampilkan pengingat yang bisa ditandai selesai. Jadwal yang tidak ditanggapi dalam **5 menit** otomatis dicatat sebagai terlewat.

Proyek ini dibuat sebagai tugas praktikum mata kuliah **Pemrograman Aplikasi Bergerak**.

## ✨ Fitur Utama

| Fitur | Deskripsi |
| --- | --- |
| 🔐 **Autentikasi** | Registrasi dan login email/password, verifikasi email, serta reset kata sandi |
| 💊 **Manajemen obat** | Tambah, ubah, hapus obat dengan foto resep (zoom layar penuh) dan cek nama ganda |
| 🗓️ **Jadwal massal** | Satu kali input untuk rentang tanggal, tersimpan sekaligus lewat `WriteBatch` |
| ⏰ **Pengingat & notifikasi** | Riwayat pengingat, badge notifikasi belum dibaca, tombol *Tandai Selesai* |
| 📊 **Beranda ringkas** | Statistik jadwal (terlewat, sudah diminum, mendatang) dan dua pengingat terdekat |
| 🧹 **Auto-sweep** | Jadwal yang lewat 5 menit otomatis berubah menjadi *terlewat* |
| 🔄 **Realtime** | Seluruh data diperbarui langsung lewat listener Firestore |
| 👤 **Profil** | Ubah nama dan foto profil |

## 🧰 Teknologi

| Teknologi | Kegunaan |
| --- | --- |
| Flutter (Dart) | Antarmuka dan logika aplikasi |
| Firebase Authentication | Login, registrasi, verifikasi email |
| Cloud Firestore | Basis data NoSQL (users, obat, jadwal, notifikasi) |
| Firebase Cloud Messaging | Izin notifikasi dan token perangkat |
| `google_fonts`, `intl` | Font Poppins dan format tanggal Indonesia |
| `image_picker` | Foto resep dan foto profil dari kamera/galeri |
| `flutter_local_notifications` | Notifikasi lokal |

## 📸 Tangkapan Layar

> Ganti placeholder berikut dengan screenshot aplikasi di folder `docs/screenshots/`.

| Login | Beranda | Daftar Obat |
| :---: | :---: | :---: |
| ![Login](docs/screenshots/login.png) | ![Beranda](docs/screenshots/home.png) | ![Obat](docs/screenshots/drugs.png) |

| Tambah Jadwal | Notifikasi | Profil |
| :---: | :---: | :---: |
| ![Jadwal](docs/screenshots/add-schedule.png) | ![Notifikasi](docs/screenshots/notification.png) | ![Profil](docs/screenshots/profile.png) |

## 🗂️ Struktur Proyek

```
lib/
├── core/
│   ├── constants/
│   │   └── colors.dart              # Palet warna aplikasi
│   └── utils/
│       ├── schedule_status.dart     # Logika status jadwal (toleransi 5 menit)
│       └── snackbar.dart            # Helper snackbar sukses/galat
├── screens/
│   ├── account/                     # Profil dan edit profil
│   ├── auth/                        # Login, registrasi, komponen input
│   ├── drug/                        # Daftar, tambah, ubah obat
│   ├── home/                        # Beranda
│   ├── main/                        # Wadah halaman dan navbar bawah
│   ├── notification/                # Riwayat notifikasi
│   └── schedule/                    # Daftar, tambah, ubah jadwal
├── firebase_options.dart            # Dibuat oleh FlutterFire CLI
└── main.dart                        # Titik masuk dan auth gate
```

## 🗃️ Struktur Data Firestore

| Collection | Field utama |
| --- | --- |
| `users` | `uid`, `nama`, `email`, `foto_profil` (Base64), `fcm_token`, `created_at` |
| `obat` | `pengguna_id`, `nama_obat`, `dosis`, `aturan_pakai`, `resep_obat` (Base64), `created_at`, `updated_at` |
| `jadwal` | `pengguna_id`, `obat_id`, `tanggal`, `jam`, `status`, `created_at` |
| `notifikasi` | `pengguna_id`, `jadwal_id`, `title`, `message`, `type`, `status`, `is_read`, `waktu_tampil`, `created_at` |

Status jadwal: `mendatang` → `selesai` atau `terlewat`.

## 🚀 Cara Menjalankan

### Prasyarat

- [Flutter SDK](https://docs.flutter.dev/get-started/install) dan Dart
- Akun Google untuk [Firebase Console](https://console.firebase.google.com/)
- [Firebase CLI](https://firebase.google.com/docs/cli) dan FlutterFire CLI

### Langkah

1. **Clone repositori**

   ```bash
   git clone https://github.com/<username>/medtime.git
   cd medtime
   ```

2. **Pasang dependensi**

   ```bash
   flutter pub get
   ```

3. **Siapkan project Firebase milikmu sendiri**
   - Buat project baru di Firebase Console.
   - Aktifkan **Authentication** dengan provider *Email/Password*.
   - Buat database **Cloud Firestore**.

4. **Hubungkan dengan FlutterFire CLI**

   ```bash
   dart pub global activate flutterfire_cli
   firebase login
   flutterfire configure --project=<PROJECT_ID>
   ```

   Perintah ini membuat ulang `lib/firebase_options.dart` untuk project Firebase-mu. Untuk Android, letakkan juga `google-services.json` di `android/app/`.

5. **Atur Security Rules Firestore**

   ```
   rules_version = '2';
   service cloud.firestore {
     match /databases/{database}/documents {
       match /{document=**} {
         allow read, write: if request.auth != null;
       }
     }
   }
   ```

6. **Buat composite index**

   | Collection | Field |
   | --- | --- |
   | `jadwal` | `obat_id` (asc), `tanggal` (asc) |
   | `obat` | `pengguna_id` (asc), `nama_obat` (asc) |
   | `notifikasi` | `pengguna_id` (asc), `waktu_tampil` (desc) |

   Jika Firestore meminta indeks lain, log konsol akan menampilkan tautan untuk membuatnya langsung.

7. **Jalankan aplikasi**

   ```bash
   flutter run
   ```

## 🔄 Alur Penggunaan

1. Daftar akun, lalu klik tautan verifikasi yang dikirim ke email.
2. Masuk ke aplikasi.
3. Tambahkan obat di tab **Obat** (nama, dosis, aturan pakai, foto resep).
4. Buat jadwal di tab **Jadwal** dengan memilih obat, rentang tanggal, dan jam.
5. Saat waktunya tiba, buka **Notifikasi** lalu tekan **Tandai Selesai**.
6. Pantau ringkasan jadwal di **Beranda**.

## ⚠️ Catatan

- Foto disimpan sebagai string Base64 di Firestore (tanpa Firebase Storage), sehingga ukuran dokumen perlu dijaga. Aplikasi memampatkan foto dengan `imageQuality: 40`.
- `firebase_options.dart` saat ini hanya dikonfigurasi untuk Web, Android, dan Windows. iOS, macOS, dan Linux perlu dikonfigurasi ulang dengan FlutterFire CLI.
- Gunakan project Firebase sendiri dan batasi API key lewat Firebase Console sebelum aplikasi dipublikasikan.

## 🗺️ Rencana Pengembangan

- [ ] Notifikasi push saat aplikasi ditutup (FCM + Cloud Functions)
- [ ] Security Rules yang membatasi akses per pengguna
- [ ] Dukungan iOS
- [ ] Mode gelap

## 👤 Penulis

**[Nama Kamu]** — [@username](https://github.com/username)

Dibuat untuk tugas praktikum Pemrograman Aplikasi Bergerak.

## 📄 Lisensi

Didistribusikan di bawah lisensi MIT. Lihat berkas `LICENSE` untuk informasi lebih lanjut.
