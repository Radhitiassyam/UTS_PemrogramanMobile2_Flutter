# Aplikasi Profil Mahasiswa

Tugas Ujian Tengah Semester (UTS) mata kuliah **Pemrograman Mobile 2**.

| | |
|---|---|
| **Nama** | Radhitias |
| **NIM** | 24552011112 |
| **Kelas** | TIF K 24A |
| **Program Studi** | Teknik Informatika |
| **Mata Kuliah** | Pemrograman Mobile 2 (3 SKS) |
| **Dosen Pengampu** | Erryck Norrys, S.Kom. |
| **Kampus** | Universitas Teknologi Bandung |

---

## Deskripsi

Aplikasi ini merupakan aplikasi profil pribadi mahasiswa berbentuk *single page* yang dibangun menggunakan Flutter. Halaman utama menampilkan data diri berupa foto, nama, NIM, jurusan, status akademik, kontak, hobi, dan keterampilan (*skill*).

Selain menampilkan data, aplikasi juga dapat berinteraksi dengan pengguna. Pengguna dapat mengganti mode tampilan gelap dan terang, mengubah status mahasiswa, menyaring daftar *skill* berdasarkan kategori, serta menyalin informasi kontak. Tata letak aplikasi menyesuaikan lebar layar, sehingga tetap rapi ketika dibuka di ponsel, tablet, maupun browser.

## Fitur

1. **Header profil.** Foto profil diletakkan menumpuk di atas sampul bergradasi menggunakan `Stack`. Apabila foto belum tersedia, aplikasi menampilkan inisial nama sebagai gantinya.
2. **Status mahasiswa.** Badge status dapat ditekan untuk berganti secara berurutan: Aktif → Cuti → Lulus.
3. **Ringkasan.** Menampilkan jumlah hobi, jumlah *skill*, dan rata-rata tingkat penguasaan *skill*. Nilai-nilai ini dihitung dari data, bukan ditulis secara manual.
4. **Kontak.** Email, telepon, jurusan, dan kampus ditampilkan dalam bentuk kartu. Menekan salah satu kartu akan menyalin isinya ke *clipboard*.
5. **Hobi.** Ditampilkan dalam bentuk grid. Jumlah kolom berubah mengikuti lebar layar, yaitu 2, 3, atau 6 kolom. Menekan salah satu hobi akan menandai hobi tersebut dan memunculkan keterangannya.
6. **Skill.** Setiap *skill* ditampilkan beserta persentase, *progress bar*, dan keterangan tingkat penguasaan (Pemula, Dasar, Menengah, atau Mahir). Daftar *skill* dapat disaring per kategori: Pemrograman, Desain, dan Soft Skill.
7. **Mode gelap/terang.** Tombol di pojok kanan atas digunakan untuk mengganti tema aplikasi.

## Teknologi yang Digunakan

| Komponen | Keterangan |
|---|---|
| Flutter | Versi 3.27 atau lebih baru |
| Dart | Versi 3.6 atau lebih baru |
| `google_fonts` | Font Poppins untuk seluruh teks aplikasi |
| `flutter_bloc` | Pengelolaan *state* dengan Cubit |

Pada rancangan awal, aplikasi juga menggunakan package `font_awesome_flutter` untuk ikon. Package tersebut kemudian dihapus karena versi 10.x tidak kompatibel dengan Flutter terbaru: class `IconData` kini bersifat `final`, sehingga tidak dapat diturunkan (*extend*) oleh package lain. Sebagai gantinya, seluruh ikon menggunakan Material Icons bawaan Flutter.

## Struktur Proyek

```
lib/
├── main.dart                  Entry point, ThemeData, dan pengaturan mode gelap/terang
├── models/
│   ├── profile.dart           Class Profile, enum StatusMahasiswa, fungsi pengolahan data
│   ├── skill.dart             Class Skill dan enum KategoriSkill
│   ├── hobby.dart             Class Hobby
│   └── profile_data.dart      Data profil mahasiswa
├── widgets/
│   ├── profile_header.dart    Header profil (Stack: sampul dan foto)
│   ├── info_card.dart         Kartu kontak (Card dan ListTile)
│   ├── skill_item.dart        Item skill dengan progress bar
│   ├── hobby_item.dart        Item hobi untuk grid
│   ├── status_badge.dart      Badge status mahasiswa
│   ├── section_title.dart     Judul setiap bagian
│   └── stat_item.dart         Angka ringkasan
├── pages/
│   └── profil_page.dart       Halaman utama profil
├── cubit/
│   └── profile_cubit.dart     Cubit untuk status mahasiswa dan filter skill
└── theme/
    └── app_theme.dart         Palet warna dan tema terang/gelap
```

Folder `cubit/` dan `theme/` ditambahkan di luar struktur wajib (`models/`, `widgets/`, `pages/`). Tujuannya agar logika *state management* dan pengaturan tema tidak bercampur dengan file tampilan.

## Pemenuhan Ketentuan Soal

### 1. Struktur Proyek dan Arsitektur

| Ketentuan | Implementasi |
|---|---|
| Folder `models/`, `widgets/`, `pages/` | Tersedia di dalam `lib/` |
| `main.dart` sebagai entry point | `lib/main.dart` |
| `profil_page.dart` sebagai halaman utama | `lib/pages/profil_page.dart` |
| Widget custom (InfoCard, SkillItem, HobbyItem) | Tersedia di `lib/widgets/`, ditambah ProfileHeader, StatusBadge, SectionTitle, dan StatItem |
| Package eksternal | `google_fonts` dan `flutter_bloc` |

### 2. Logika dan Pemrograman Dart

| Ketentuan | Implementasi |
|---|---|
| Class `Profile` dengan atribut nama, nim, jurusan, email, telepon, hobi, skill, dan status | `lib/models/profile.dart` |
| Enum untuk status | `StatusMahasiswa` (Aktif, Cuti, Lulus). Selain itu digunakan `KategoriSkill` untuk kategori skill |
| Fungsi untuk menampilkan atau memanipulasi data | `inisial`, `rataRataSkill`, `skillTerbaik`, `skillBerdasarkan()`, `copyWith()`, `levelLabel` |
| Penggunaan List | `List<Hobby>` dan `List<Skill>` |

### 3. Tampilan UI (Widgets dan Layout)

| Widget | Lokasi Penggunaan |
|---|---|
| `Stack` | Header profil, yaitu foto yang menumpuk di atas sampul |
| `Text`, `Image`, `Icon` | Digunakan di seluruh widget; `Image.asset` untuk foto profil |
| `Row` dan `Column` | Ringkasan, item skill, header, dan judul bagian |
| `Container` | Sampul, bingkai foto, kotak ringkasan, dan bio |
| `Card` / `ListTile` | `InfoCard` (kontak) dan `SkillItem` |
| `ListView.builder` | Daftar kontak dan daftar skill |
| `GridView.builder` | Daftar hobi |
| Custom Widget | Seluruh file di dalam `lib/widgets/` |

### 4. Tema dan Styling

| Ketentuan | Implementasi |
|---|---|
| ThemeData global di `MaterialApp` | `theme` dan `darkTheme` pada `lib/main.dart`, didefinisikan di `lib/theme/app_theme.dart` |
| Palet warna konsisten | Primary `#3D3B8E` (ungu tua), secondary `#F2A541` (oranye), background `#F6F5FB` (terang) dan `#14131F` (gelap) |
| Font custom | Poppins melalui `google_fonts` |
| UI konsisten dan proporsional | Lebar konten dibatasi maksimal 720 px, sudut membulat seragam (16 px), dan jarak antarelemen konsisten |

### 5. State Management

| Ketentuan | Implementasi |
|---|---|
| `StatefulWidget` | `ProfilApp` (`main.dart`) dan `ProfilPage` (`profil_page.dart`) |
| **(Bonus)** Mode gelap/terang dengan `setState()` | Method `_gantiTema()` pada `ProfilApp` mengubah nilai `_modeGelap`, lalu `MaterialApp` memperbarui `themeMode` |
| **(Bonus)** Cubit/Bloc sederhana | `ProfileCubit` menangani perubahan status mahasiswa (`gantiStatus()`) dan filter kategori skill (`pilihKategori()`). Tampilan diperbarui melalui `BlocBuilder` |

### 6. Optimasi dan Builder

| Ketentuan | Implementasi |
|---|---|
| `ListView.builder` | Item kontak dan skill dibuat sesuai jumlah data |
| `GridView.builder` | Item hobi dibuat sesuai jumlah data, dengan jumlah kolom yang responsif |
| Custom widget untuk menghindari duplikasi kode | Tampilan kartu, judul bagian, dan item hanya ditulis satu kali, kemudian dipakai berulang |

## Cara Menjalankan

1. Clone repository ini.
   ```
   git clone https://github.com/Radhitiassyam/UTS_PemrogramanMobile2_Flutter
   cd profil_mahasiswa
   ```
2. Unduh seluruh dependensi.
   ```
   flutter pub get
   ```
3. Jalankan aplikasi.
   ```
   flutter run -d chrome
   ```
   Untuk emulator Android atau perangkat fisik, cukup gunakan perintah `flutter run`.

Catatan untuk pengguna Windows: aktifkan **Developer Mode** (Settings → For developers) terlebih dahulu, karena Flutter membutuhkan dukungan *symlink* untuk menjalankan plugin.

## Mengubah Data Profil

Seluruh data diri tersimpan di `lib/models/profile_data.dart`. Foto profil diletakkan di `assets/images/foto.png`. Setelah data diubah, lakukan *hot restart* (tekan `R` di terminal) agar perubahan tampil.
