import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit/profile_cubit.dart';
import 'models/profile_data.dart';
import 'pages/profil_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const ProfilApp());
}

/// Root aplikasi. StatefulWidget supaya mode gelap/terang
/// bisa diganti dengan setState().
class ProfilApp extends StatefulWidget {
  const ProfilApp({super.key});

  @override
  State<ProfilApp> createState() => _ProfilAppState();
}

class _ProfilAppState extends State<ProfilApp> {
  bool _modeGelap = false;

  void _gantiTema() {
    setState(() => _modeGelap = !_modeGelap);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProfileCubit(dataProfil),
      child: MaterialApp(
        title: 'Profil Mahasiswa',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.terang,
        darkTheme: AppTheme.gelap,
        themeMode: _modeGelap ? ThemeMode.dark : ThemeMode.light,
        home: ProfilPage(
          modeGelap: _modeGelap,
          onGantiTema: _gantiTema,
        ),
      ),
    );
  }
}
