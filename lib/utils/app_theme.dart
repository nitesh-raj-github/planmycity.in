import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primaryBlue    = Color(0xFF007AFF);
  static const Color secondaryBlue  = Color(0xFF0A84FF);
  static const Color accentGreen    = Color(0xFF34C759);
  static const Color accentOrange   = Color(0xFFFF9500);
  static const Color accentRed      = Color(0xFFFF3B30);
  static const Color accentPurple   = Color(0xFFAF52DE);
  static const Color accentTeal     = Color(0xFF5AC8FA);
  static const Color accentPink     = Color(0xFFFF2D55);
  static const Color accentYellow   = Color(0xFFFFCC00);
  static const Color accentIndigo   = Color(0xFF5856D6);

  static const Color backgroundPrimary   = Color(0xFFF2F2F7);
  static const Color backgroundSecondary = Color(0xFFFFFFFF);
  static const Color backgroundTertiary  = Color(0xFFEFEFF4);

  static const Color textPrimary   = Color(0xFF1C1C1E);
  static const Color textSecondary = Color(0xFF6C6C70);
  static const Color textTertiary  = Color(0xFFAEAEB2);
  static const Color separator     = Color(0xFFC6C6C8);

  // Dark mode
  static const Color darkBackground        = Color(0xFF1C1C1E);
  static const Color darkBackgroundCard    = Color(0xFF2C2C2E);
  static const Color darkBackgroundSection = Color(0xFF3A3A3C);
  static const Color darkTextPrimary       = Color(0xFFFFFFFF);
  static const Color darkTextSecondary     = Color(0xFFAEAEB2);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryBlue,
        brightness: Brightness.light,
        primary: primaryBlue,
        secondary: accentGreen,
        surface: backgroundSecondary,
      ),
      scaffoldBackgroundColor: backgroundPrimary,
      textTheme: GoogleFonts.poppinsTextTheme(),
      appBarTheme: AppBarTheme(
        backgroundColor: backgroundSecondary.withValues(alpha: 0.95),
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: textPrimary,
        ),
        iconTheme: const IconThemeData(color: primaryBlue),
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        color: backgroundSecondary,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        margin: EdgeInsets.zero,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryBlue,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          textStyle: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: backgroundTertiary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        hintStyle: GoogleFonts.poppins(color: textTertiary, fontSize: 15),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryBlue,
        brightness: Brightness.dark,
        primary: primaryBlue,
        secondary: accentGreen,
        surface: darkBackgroundCard,
      ),
      scaffoldBackgroundColor: darkBackground,
      textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
      appBarTheme: AppBarTheme(
        backgroundColor: darkBackground.withValues(alpha: 0.95),
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 17, fontWeight: FontWeight.w600, color: darkTextPrimary,
        ),
        iconTheme: const IconThemeData(color: primaryBlue),
        surfaceTintColor: Colors.transparent,
      ),
    );
  }
}
