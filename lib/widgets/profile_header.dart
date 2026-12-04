import 'package:flutter/material.dart';

import '../models/profile.dart';
import 'status_badge.dart';

/// Header profil: sampul bergradasi, foto yang menumpuk di atasnya (Stack),
/// lalu nama, NIM, jurusan, dan badge status.
class ProfileHeader extends StatelessWidget {
  final Profile profile;
  final VoidCallback onStatusTap;
  final bool modeGelap;
  final VoidCallback onGantiTema;

  const ProfileHeader({
    super.key,
    required this.profile,
    required this.onStatusTap,
    required this.modeGelap,
    required this.onGantiTema,
  });

  static const double _tinggiSampul = 190;
  static const double _ukuranFoto = 120;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Column(
      children: [
        SizedBox(
          height: _tinggiSampul + _ukuranFoto / 2,
          child: Stack(
            children: [
              // Sampul
              Container(
                height: _tinggiSampul,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF3D3B8E), Color(0xFF6A67CE)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(32),
                  ),
                ),
              ),
              // Lingkaran dekorasi
              Positioned(
                top: -30,
                right: -20,
                child: _lingkaran(130, Colors.white.withValues(alpha: 0.08)),
              ),
              Positioned(
                top: 90,
                left: -40,
                child: _lingkaran(100, Colors.white.withValues(alpha: 0.06)),
              ),
              // Judul + tombol mode gelap/terang
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 8, 0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Profil Radhitias',
                            style: teks.titleLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: modeGelap ? 'Mode terang' : 'Mode gelap',
                          onPressed: onGantiTema,
                          color: Colors.white,
                          icon: Icon(
                            modeGelap
                                ? Icons.light_mode_rounded
                                : Icons.dark_mode_rounded,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Foto profil
              Positioned(
                left: 0,
                right: 0,
                top: _tinggiSampul - _ukuranFoto / 2,
                child: Center(
                  child: Container(
                    width: _ukuranFoto,
                    height: _ukuranFoto,
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      shape: BoxShape.circle,
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        profile.foto,
                        fit: BoxFit.cover,
                        // Jika foto belum ada, tampilkan inisial nama.
                        errorBuilder: (_, __, ___) => Container(
                          color: skema.secondary,
                          alignment: Alignment.center,
                          child: Text(
                            profile.inisial,
                            style: teks.headlineMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          profile.nama,
          style: teks.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 2),
        Text(
          'NIM ${profile.nim}',
          style: teks.bodyMedium?.copyWith(color: skema.onSurfaceVariant),
        ),
        const SizedBox(height: 2),
        Text(
          '${profile.jurusan} · ${profile.kampus}',
          style: teks.bodySmall?.copyWith(color: skema.onSurfaceVariant),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 10),
        StatusBadge(status: profile.status, onTap: onStatusTap),
      ],
    );
  }

  Widget _lingkaran(double ukuran, Color warna) {
    return Container(
      width: ukuran,
      height: ukuran,
      decoration: BoxDecoration(color: warna, shape: BoxShape.circle),
    );
  }
}
