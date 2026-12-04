import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/profile_cubit.dart';
import '../models/hobby.dart';
import '../models/profile.dart';
import '../models/skill.dart';
import '../widgets/hobby_item.dart';
import '../widgets/info_card.dart';
import '../widgets/profile_header.dart';
import '../widgets/section_title.dart';
import '../widgets/skill_item.dart';
import '../widgets/stat_item.dart';

/// Halaman utama profil mahasiswa.
class ProfilPage extends StatefulWidget {
  final bool modeGelap;
  final VoidCallback onGantiTema;

  const ProfilPage({
    super.key,
    required this.modeGelap,
    required this.onGantiTema,
  });

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  /// Hobi yang sedang dipilih (ditandai di grid).
  int? _hobiTerpilih;

  /// Menyusun daftar kontak dari data profil.
  List<({IconData ikon, String label, String nilai})> _daftarKontak(
      Profile p) {
    return [
      (ikon: Icons.email_rounded, label: 'Email', nilai: p.email),
      (ikon: Icons.phone_rounded, label: 'Telepon', nilai: p.telepon),
      (ikon: Icons.school_rounded, label: 'Jurusan', nilai: p.jurusan),
      (ikon: Icons.account_balance_rounded, label: 'Kampus', nilai: p.kampus),
    ];
  }

  void _salin(String label, String nilai) {
    Clipboard.setData(ClipboardData(text: nilai));
    _tampilkanPesan('$label disalin: $nilai');
  }

  void _tampilkanPesan(String pesan) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(pesan)));
  }

  void _pilihHobi(int index, Hobby hobi) {
    setState(() => _hobiTerpilih = index);
    _tampilkanPesan('${hobi.nama}: ${hobi.keterangan}');
  }

  /// Jumlah kolom grid menyesuaikan lebar layar (responsif).
  int _jumlahKolom(double lebar) {
    if (lebar >= 600) return 6;
    if (lebar >= 400) return 3;
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          final profil = state.profile;
          final cubit = context.read<ProfileCubit>();

          return ListView(
            padding: const EdgeInsets.only(bottom: 32),
            children: [
              ProfileHeader(
                profile: profil,
                modeGelap: widget.modeGelap,
                onGantiTema: widget.onGantiTema,
                onStatusTap: () {
                  cubit.gantiStatus();
                  _tampilkanPesan(
                      'Status diubah menjadi ${profil.status.berikutnya.label}');
                },
              ),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        _ringkasan(profil),
                        const SectionTitle(
                          judul: 'Tentang Saya',
                          ikon: Icons.person_rounded,
                        ),
                        _bio(profil),
                        const SectionTitle(
                          judul: 'Kontak',
                          ikon: Icons.contact_mail_rounded,
                        ),
                        _kontak(profil),
                        const SectionTitle(
                          judul: 'Hobi',
                          ikon: Icons.favorite_rounded,
                        ),
                        _hobi(profil),
                        const SectionTitle(
                          judul: 'Skill',
                          ikon: Icons.bolt_rounded,
                        ),
                        _filterSkill(state, cubit),
                        const SizedBox(height: 6),
                        _skill(state),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _ringkasan(Profile p) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          StatItem(nilai: '${p.hobi.length}', label: 'Hobi'),
          StatItem(nilai: '${p.skill.length}', label: 'Skill'),
          StatItem(
            nilai: '${p.rataRataSkill.toStringAsFixed(0)}%',
            label: 'Rata-rata Skill',
          ),
        ],
      ),
    );
  }

  Widget _bio(Profile p) {
    final skema = Theme.of(context).colorScheme;
    final terbaik = p.skillTerbaik;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: skema.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(p.bio, style: const TextStyle(height: 1.5)),
          if (terbaik != null) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.star_rounded, size: 18, color: skema.secondary),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Skill terkuat: ${terbaik.nama} (${terbaik.level}%)',
                    style: TextStyle(
                      fontSize: 13,
                      color: skema.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _kontak(Profile p) {
    final kontak = _daftarKontak(p);
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: kontak.length,
      itemBuilder: (context, i) {
        final k = kontak[i];
        return InfoCard(
          ikon: k.ikon,
          label: k.label,
          nilai: k.nilai,
          onTap: () => _salin(k.label, k.nilai),
        );
      },
    );
  }

  Widget _hobi(Profile p) {
    final skema = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemCount: p.hobi.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: _jumlahKolom(constraints.maxWidth),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.1,
          ),
          itemBuilder: (context, i) {
            final hobi = p.hobi[i];
            final dipilih = _hobiTerpilih == i;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: dipilih ? skema.secondary : Colors.transparent,
                  width: 2,
                ),
              ),
              child: HobbyItem(
                hobi: hobi,
                onTap: () => _pilihHobi(i, hobi),
              ),
            );
          },
        );
      },
    );
  }

  Widget _filterSkill(ProfileState state, ProfileCubit cubit) {
    // null = "Semua", lalu semua nilai enum KategoriSkill.
    final pilihan = <KategoriSkill?>[null, ...KategoriSkill.values];
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: pilihan.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final kategori = pilihan[i];
          return ChoiceChip(
            label: Text(kategori?.label ?? 'Semua'),
            selected: state.filter == kategori,
            onSelected: (_) => cubit.pilihKategori(kategori),
          );
        },
      ),
    );
  }

  Widget _skill(ProfileState state) {
    final daftar = state.skillTampil;
    if (daftar.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Text('Belum ada skill di kategori ini.'),
      );
    }
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: daftar.length,
      itemBuilder: (context, i) => SkillItem(skill: daftar[i]),
    );
  }
}
