import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/profile.dart';
import '../models/skill.dart';

/// State yang dikelola ProfileCubit.
class ProfileState {
  final Profile profile;
  final KategoriSkill? filter; // null = tampilkan semua skill

  const ProfileState({required this.profile, this.filter});

  /// Daftar skill yang sudah disaring sesuai filter aktif.
  List<Skill> get skillTampil => profile.skillBerdasarkan(filter);
}

/// Cubit sederhana untuk mengubah status mahasiswa dan filter skill.
class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(Profile profile) : super(ProfileState(profile: profile));

  /// Mengganti status ke status berikutnya (Aktif -> Cuti -> Lulus -> Aktif).
  void gantiStatus() {
    final p = state.profile;
    emit(ProfileState(
      profile: p.copyWith(status: p.status.berikutnya),
      filter: state.filter,
    ));
  }

  /// Mengatur filter kategori skill. Null berarti semua.
  void pilihKategori(KategoriSkill? kategori) {
    emit(ProfileState(profile: state.profile, filter: kategori));
  }
}
