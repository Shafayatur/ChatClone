import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color darkBlue = Color(0xFF0B1B3A);
  static const Color lighterBlue = Color(0xFF162D55);
  static const Color glassmorphismColor = Color(0x33FFFFFF);
  static const Color cyanAccent = Color(0xFF00E5FF);
  static const Color gradientStart = Color(0xFF00E5FF);
  static const Color gradientEnd = Color(0xFF0077FF);
  static const Color textLight = Color(0xFFE2E8F0);

  static ThemeData get theme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBlue,
      primaryColor: cyanAccent,
      textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme).apply(
        bodyColor: textLight,
        displayColor: Colors.white,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ),
    );
  }
}
