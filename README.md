# Profil Mahasiswa – UTS Pemrograman Mobile 2

Aplikasi profil pribadi mahasiswa (single page) dengan Flutter.

## Cara menjalankan

1. Ekstrak folder ini, lalu buka terminal di dalamnya.
2. Buat folder platform (android, ios, web, dll):
   ```
   flutter create . --project-name profil_mahasiswa
   ```
3. Ambil package:
   ```
   flutter pub get
   ```
4. (Opsional) Taruh foto di `assets/images/foto.png`.
5. Jalankan:
   ```
   flutter run
   ```

Butuh Flutter 3.27 atau lebih baru (`flutter --version`).
Data diri (NIM, email, telepon, hobi, skill) diubah di `lib/models/profile_data.dart`.

## Struktur folder

```
lib/
├── main.dart                  entry point, ThemeData, toggle dark mode (setState)
├── models/
│   ├── profile.dart           class Profile + enum StatusMahasiswa + fungsi olah data
│   ├── skill.dart             class Skill + enum KategoriSkill
│   ├── hobby.dart             class Hobby
│   └── profile_data.dart      data profil
├── widgets/
│   ├── profile_header.dart    header (Stack: sampul + foto)
│   ├── info_card.dart         Card + ListTile untuk kontak
│   ├── skill_item.dart        item skill + progress bar
│   ├── hobby_item.dart        item hobi untuk grid
│   ├── status_badge.dart      badge status (enum)
│   ├── section_title.dart     judul bagian
│   └── stat_item.dart         angka ringkasan
├── pages/
│   └── profil_page.dart       halaman utama
├── cubit/
│   └── profile_cubit.dart     Cubit: ganti status & filter skill
└── theme/
    └── app_theme.dart         palet warna + font Poppins (google_fonts)
```

## Pemetaan ketentuan soal

| Ketentuan | Letak |
|---|---|
| Struktur models / widgets / pages | `lib/` |
| Package eksternal | google_fonts, flutter_bloc |
| Class Profile (nama, nim, jurusan, email, telepon, hobi, skill, status) | `models/profile.dart` |
| Enum status | `StatusMahasiswa` (Aktif/Cuti/Lulus), plus `KategoriSkill` |
| Fungsi olah data | `inisial`, `rataRataSkill`, `skillTerbaik`, `skillBerdasarkan()`, `copyWith()` |
| List | `List<Hobby>`, `List<Skill>` |
| Stack | `ProfileHeader` (foto menumpuk di sampul) |
| Text, Image, Icon, Row, Column, Container | dipakai di semua widget |
| Card / ListTile | `InfoCard`, `SkillItem` |
| ListView.builder | daftar kontak & daftar skill |
| GridView.builder | daftar hobi (jumlah kolom ikut lebar layar) |
| Custom widget | semua file di `widgets/` |
| ThemeData global + palet warna + font custom | `theme/app_theme.dart`, dipasang di `MaterialApp` |
| StatefulWidget | `ProfilApp`, `ProfilPage` |
| Bonus: dark mode dengan setState | tombol bulan/matahari di header |
| Bonus: Cubit | `ProfileCubit` (tap badge status, chip filter skill) |

## Interaksi

- Tombol bulan/matahari: ganti mode gelap/terang.
- Tap badge status: status berganti Aktif → Cuti → Lulus.
- Tap kartu kontak: nilai disalin ke clipboard.
- Tap hobi: hobi ditandai dan keterangannya muncul.
- Chip kategori skill: menyaring skill per kategori.
