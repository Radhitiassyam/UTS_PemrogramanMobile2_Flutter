/// Kategori skill (enhanced enum Dart 3).
enum KategoriSkill {
  pemrograman('Pemrograman'),
  desain('Desain'),
  softSkill('Soft Skill');

  const KategoriSkill(this.label);
  final String label;
}

/// Model satu skill beserta tingkat penguasaannya (0 - 100).
class Skill {
  final String nama;
  final int level;
  final KategoriSkill kategori;

  const Skill({
    required this.nama,
    required this.level,
    required this.kategori,
  });

  /// Nilai 0.0 - 1.0 untuk LinearProgressIndicator.
  double get persen => level / 100;

  /// Mengubah angka level menjadi keterangan.
  String get levelLabel {
    if (level >= 80) return 'Mahir';
    if (level >= 60) return 'Menengah';
    if (level >= 40) return 'Dasar';
    return 'Pemula';
  }
}
