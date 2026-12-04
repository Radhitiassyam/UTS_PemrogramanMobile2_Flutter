import 'package:flutter/material.dart';

import 'hobby.dart';
import 'skill.dart';

/// Status akademik mahasiswa.
enum StatusMahasiswa {
  aktif('Aktif', Colors.green),
  cuti('Cuti', Colors.orange),
  lulus('Lulus', Colors.blue);

  const StatusMahasiswa(this.label, this.warna);
  final String label;
  final Color warna;

  /// Status berikutnya (dipakai saat badge status ditekan).
  StatusMahasiswa get berikutnya =>
      StatusMahasiswa.values[(index + 1) % StatusMahasiswa.values.length];
}

/// Model data diri mahasiswa.
class Profile {
  final String nama;
  final String nim;
  final String jurusan;
  final String kampus;
  final String email;
  final String telepon;
  final String bio;
  final String foto;
  final List<Hobby> hobi;
  final List<Skill> skill;
  final StatusMahasiswa status;

  const Profile({
    required this.nama,
    required this.nim,
    required this.jurusan,
    required this.kampus,
    required this.email,
    required this.telepon,
    required this.bio,
    required this.foto,
    required this.hobi,
    required this.skill,
    required this.status,
  });

  /// Inisial nama, dipakai kalau foto gagal dimuat. Contoh: "Radhitias" -> "R".
  String get inisial {
    final bagian = nama.trim().split(RegExp(r'\s+'));
    return bagian.take(2).map((k) => k[0].toUpperCase()).join();
  }

  /// Rata-rata level seluruh skill.
  double get rataRataSkill {
    if (skill.isEmpty) return 0;
    final total = skill.fold<int>(0, (jumlah, s) => jumlah + s.level);
    return total / skill.length;
  }

  /// Skill dengan level paling tinggi.
  Skill? get skillTerbaik {
    if (skill.isEmpty) return null;
    return skill.reduce((a, b) => a.level >= b.level ? a : b);
  }

  /// Menyaring skill berdasarkan kategori, diurutkan dari level tertinggi.
  /// Jika [kategori] null, semua skill dikembalikan.
  List<Skill> skillBerdasarkan(KategoriSkill? kategori) {
    final hasil = kategori == null
        ? List<Skill>.from(skill)
        : skill.where((s) => s.kategori == kategori).toList();
    hasil.sort((a, b) => b.level.compareTo(a.level));
    return hasil;
  }

  Profile copyWith({StatusMahasiswa? status}) {
    return Profile(
      nama: nama,
      nim: nim,
      jurusan: jurusan,
      kampus: kampus,
      email: email,
      telepon: telepon,
      bio: bio,
      foto: foto,
      hobi: hobi,
      skill: skill,
      status: status ?? this.status,
    );
  }
}
