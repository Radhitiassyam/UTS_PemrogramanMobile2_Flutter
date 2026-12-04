import 'package:flutter/material.dart';

import 'hobby.dart';
import 'profile.dart';
import 'skill.dart';

/// Data profil. Ganti isinya dengan data diri masing-masing.
const Profile dataProfil = Profile(
  nama: 'Radhitias Salman Syam',
  nim: '24552011112',
  jurusan: 'Teknik Informatika',
  kampus: 'Universitas Teknologi Bandung',
  email: 'radhitiassyam@gmail.com',
  telepon: '0819-2889-5359',
  bio: 'Mahasiswa yang akhir akhir ini lagi suka ngulik perangkat audio.',
  foto: 'assets/images/Radhit de Rock.jpeg',
  status: StatusMahasiswa.aktif,
  hobi: [
    Hobby(
      nama: 'Musik',
      ikon: Icons.music_note_rounded,
      keterangan: 'Bermain Bass dan menulis lagu sendiri.',
    ),
    Hobby(
      nama: 'Ngoding',
      ikon: Icons.code_rounded,
      keterangan: 'Membuat proyek kecil-kecilan',
    ),
    Hobby(
      nama: 'Gaming',
      ikon: Icons.sports_esports_rounded,
      keterangan: 'Mobile Legend Gas.. Genshin Gas..',
    ),
    Hobby(
      nama: 'Menggambar',
      ikon: Icons.brush_rounded,
      keterangan: 'Menggambar si dia.',
    ),
    Hobby(
      nama: 'Fotografi',
      ikon: Icons.photo_camera_rounded,
      keterangan: 'Jepret aja dulu.',
    ),
    Hobby(
      nama: 'Kopi',
      ikon: Icons.coffee_rounded,
      keterangan: 'Ngopi dulu biar nyalse.',
    ),
  ],
  skill: [
    Skill(nama: 'Flutter & Dart', level: 80, kategori: KategoriSkill.pemrograman),
    Skill(nama: 'HTML, CSS, JavaScript', level: 85, kategori: KategoriSkill.pemrograman),
    Skill(nama: 'PHP & MySQL', level: 70, kategori: KategoriSkill.pemrograman),
    Skill(nama: 'Figma', level: 75, kategori: KategoriSkill.desain),
    Skill(nama: 'UML', level: 65, kategori: KategoriSkill.desain),
    Skill(nama: 'Kerja Tim', level: 85, kategori: KategoriSkill.softSkill),
    Skill(nama: 'Public Speaking', level: 60, kategori: KategoriSkill.softSkill),
  ],
);
