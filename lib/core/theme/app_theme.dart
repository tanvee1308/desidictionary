import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Brand colours — warm, South Asian, joyful
  static const Color primary = Color(0xFFE8665A);       // terracotta red
  static const Color secondary = Color(0xFFF4A261);     // warm saffron
  static const Color accent = Color(0xFF2D6A4F);        // deep green (mehndi)
  static const Color accentGold = Color(0xFFE9C46A);    // turmeric gold
  static const Color accentPink = Color(0xFFD4A5C9);    // dupatta rose
  static const Color background = Color(0xFFFFF8F2);    // warm cream
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF1A1A2E);
  static const Color textMid = Color(0xFF4A4A6A);
  static const Color textLight = Color(0xFF9B9BB5);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        primary: primary,
        secondary: secondary,
        surface: surface,
        background: background,
      ),
      scaffoldBackgroundColor: background,
      textTheme: GoogleFonts.plusJakartaSansTextTheme().copyWith(
        displayLarge: GoogleFonts.plusJakartaSans(
          fontSize: 32, fontWeight: FontWeight.w800, color: textDark,
        ),
        displayMedium: GoogleFonts.plusJakartaSans(
          fontSize: 26, fontWeight: FontWeight.w700, color: textDark,
        ),
        headlineMedium: GoogleFonts.plusJakartaSans(
          fontSize: 20, fontWeight: FontWeight.w700, color: textDark,
        ),
        bodyLarge: GoogleFonts.plusJakartaSans(
          fontSize: 16, fontWeight: FontWeight.w400, color: textMid,
        ),
        bodyMedium: GoogleFonts.plusJakartaSans(
          fontSize: 14, fontWeight: FontWeight.w400, color: textMid,
        ),
        labelLarge: GoogleFonts.plusJakartaSans(
          fontSize: 14, fontWeight: FontWeight.w600, color: textDark,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 20, fontWeight: FontWeight.w700, color: textDark,
        ),
        iconTheme: const IconThemeData(color: textDark),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 16, fontWeight: FontWeight.w600,
          ),
          elevation: 0,
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: Colors.grey.shade100),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.grey.shade50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),
    );
  }
}

// Language colour palette
class LanguageColors {
  static const Map<String, Color> primary = {
    'Hindi': Color(0xFFE8665A),
    'Gujarati': Color(0xFFF4A261),
    'Marathi': Color(0xFF2D6A4F),
    'Punjabi': Color(0xFF4361EE),
    'Urdu': Color(0xFF9B2226),
  };

  static const Map<String, Color> light = {
    'Hindi': Color(0xFFFBE9E7),
    'Gujarati': Color(0xFFFFF3E0),
    'Marathi': Color(0xFFE8F5E9),
    'Punjabi': Color(0xFFE8EEFF),
    'Urdu': Color(0xFFF9E4E5),
  };

  static const Map<String, String> emoji = {
    'Hindi': '🇮🇳',
    'Gujarati': '🧡',
    'Marathi': '🌿',
    'Punjabi': '💙',
    'Urdu': '🌙',
  };
}
