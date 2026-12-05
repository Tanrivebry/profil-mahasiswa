# Profil Mahasiswa

Aplikasi profil pribadi mahasiswa (single page app) yang dibuat dengan **Flutter**. Menampilkan foto, nama, NIM, jurusan, kontak, hobi, dan skill dengan tampilan yang menarik, interaktif, dan responsif, serta mendukung mode terang dan gelap.

## Screenshot

| Mode Terang | Mode Gelap |
|:-----------:|:----------:|
| ![Mode Terang](<img width="549" height="636" alt="light png" src="https://github.com/user-attachments/assets/95095c25-ab51-4666-a163-772219ce01a1" />
) | 
| ![Mode Gelap](<img width="549" height="636" alt="light png" src="https://github.com/user-attachments/assets/d1685774-77b9-497d-9c86-ca52867414ed" />
) |

> Letakkan screenshot di folder `docs/screenshots/` dengan nama `light.png` dan `dark.png`.

## Fitur

- **Header profil** dengan gradient dan foto bulat (Stack). Jika foto belum ada, otomatis tampil inisial nama.
- **Statistik ringkas**: jumlah skill, jumlah hobi, dan rata-rata penguasaan skill.
- **Informasi & kontak**: NIM, jurusan, email, dan telepon. Ketuk NIM, email, atau telepon untuk menyalin ke clipboard.
- **Skill** dengan progress bar beranimasi dan label tingkat (Pemula, Menengah, Mahir).
- **Hobi** dalam bentuk grid. Hobi bisa ditambah lewat tombol **+** dan dihapus lewat ikon **x**.
- **Status mahasiswa** (Aktif, Cuti, Lulus) yang bisa diubah lewat badge.
- **Mode gelap/terang** lewat tombol di header, memakai `setState()`.
- **Responsif**: 2 kolom di layar lebar (>= 700 px), 1 kolom di layar sempit.

## Teknologi

- Flutter (Material 3) dan Dart 3
- [`google_fonts`](https://pub.dev/packages/google_fonts) untuk font Poppins

## Struktur Proyek

```
lib/
├── main.dart                  # entry point + pengaturan ThemeMode
├── models/
│   ├── profile.dart           # enum StatusMahasiswa, class Skill, class Profile
│   └── profile_data.dart      # data profil (ubah data dirimu di sini)
├── pages/
│   └── profil_page.dart       # halaman utama profil
├── widgets/
│   ├── app_card.dart          # kartu dasar yang dipakai ulang
│   ├── info_card.dart         # Card + ListTile untuk informasi kontak
│   ├── skill_item.dart        # item skill + progress bar
│   ├── hobby_item.dart        # item hobi
│   ├── stat_tile.dart         # kotak statistik
│   ├── status_badge.dart      # badge status mahasiswa
│   ├── section_title.dart     # judul tiap bagian
│   └── profile_header.dart    # header: gradient + foto
└── theme/
    └── app_theme.dart         # ThemeData terang dan gelap
assets/
└── images/
    └── foto.jpg               # foto profil (tambahkan sendiri)
```

## Cara Menjalankan

**Prasyarat:** [Flutter SDK](https://docs.flutter.dev/get-started/install) sudah terpasang (cek dengan `flutter doctor`).

```bash
# 1. Clone repository
git clone https://github.com/Tanrivebry/profil-mahasiswa.git
cd profil-mahasiswa

# 2. (Hanya jika folder android/ios/web belum ada) buat file platform
flutter create .

# 3. Ambil dependency
flutter pub get

# 4. Jalankan
flutter run
```

Untuk menjalankan di browser: `flutter run -d chrome`.

## Kustomisasi

1. **Data diri**: ubah nama, NIM, jurusan, email, telepon, hobi, dan skill di `lib/models/profile_data.dart`.
2. **Foto**: simpan fotomu sebagai `assets/images/foto.jpg`. Jika memakai format lain, ubah nilai `fotoAsset` di `lib/models/profile.dart`.
3. **Warna dan font**: atur di `lib/theme/app_theme.dart`.

## Konsep yang Diterapkan

- **Dart**: `enum` (status), `class` (Profile dan Skill), `List`, dan fungsi untuk memanipulasi data.
- **Widget**: Stack, Text, Image, Icon, Row, Column, Container, Card, ListTile, `ListView.builder`, `GridView.builder`, dan custom widget.
- **Tema**: `ThemeData` global dengan palet warna konsisten dan font custom.
- **State management**: `StatefulWidget` dan `setState()`.

## Pembuat

- Nama: *Tanri Vebriansyah*
- NIM: *23552011384*
- Kampus: *Universitas Teknologi Bandung*
- GitHub: [@Tanrivebry](https://github.com/Tanrivebry)
