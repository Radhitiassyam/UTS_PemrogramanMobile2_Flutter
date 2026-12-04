import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Palet warna aplikasi.
class AppColors {
  static const primary = Color(0xFF3D3B8E);
  static const secondary = Color(0xFFF2A541);
  static const backgroundLight = Color(0xFFF6F5FB);
  static const surfaceLight = Colors.white;
  static const backgroundDark = Color(0xFF14131F);
  static const surfaceDark = Color(0xFF211F33);
}

/// ThemeData global untuk mode terang dan gelap.
class AppTheme {
  static ThemeData get terang => _buat(Brightness.light);
  static ThemeData get gelap => _buat(Brightness.dark);

  static ThemeData _buat(Brightness brightness) {
    final gelap = brightness == Brightness.dark;

    final skema = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: brightness,
    ).copyWith(
      primary: gelap ? const Color(0xFFB4B2F0) : AppColors.primary,
      secondary: AppColors.secondary,
      surface: gelap ? AppColors.surfaceDark : AppColors.surfaceLight,
    );

    final dasar = ThemeData(brightness: brightness, useMaterial3: true);

    return dasar.copyWith(
      colorScheme: skema,
      scaffoldBackgroundColor:
          gelap ? AppColors.backgroundDark : AppColors.backgroundLight,
      textTheme: GoogleFonts.poppinsTextTheme(dasar.textTheme),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      chipTheme: dasar.chipTheme.copyWith(
        labelStyle: GoogleFonts.poppins(fontSize: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
    );
  }
}
