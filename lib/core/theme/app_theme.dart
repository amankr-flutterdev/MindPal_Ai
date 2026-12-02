import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MP {
  static const purple = Color(0xFF6C35E8);
  static const purple2 = Color(0xFFA78BFA);
  static const lavender = Color(0xFFF3EEFF);
  static const ink = Color(0xFF171329);
  static const muted = Color(0xFF77738A);
  static const green = Color(0xFF22C55E);
  static const red = Color(0xFFEF4444);
  static const canvas = Color(0xFFFAF9FF);
  static const line = Color(0xFFECE8F5);
}

class AppTheme {
  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: MP.purple,
        primary: MP.purple,
        surface: Colors.white,
      ),
      scaffoldBackgroundColor: MP.canvas,
    );
    return base.copyWith(
      textTheme: GoogleFonts.poppinsTextTheme(base.textTheme).apply(
        bodyColor: MP.ink,
        displayColor: MP.ink,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: MP.canvas,
        foregroundColor: MP.ink,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.poppins(
          color: MP.ink, fontWeight: FontWeight.w700, fontSize: 18,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        hintStyle: GoogleFonts.poppins(color: MP.muted, fontSize: 13),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: MP.line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: MP.line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: MP.purple, width: 1.4),
        ),
      ),
    );
  }
}
