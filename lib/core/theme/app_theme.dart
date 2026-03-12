import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // ── Ivory palette ─────────────────────────────────────────
  static const ivory  = Color(0xFFFAF7F2);
  static const ivoryM = Color(0xFFF0E8DC);
  static const ivoryD = Color(0xFFE4D8C4);
  // ── Brand red ─────────────────────────────────────────────
  static const red    = Color(0xFF8C1A38);
  static const primary = red;
  static const redD   = Color(0xFF6E1228);
  static const redL   = Color(0xFFB02048);
  // ── Accent palette ────────────────────────────────────────
  static const saffron  = Color(0xFFC96A00);
  static const saffronP = Color(0xFFFEF0DC);
  static const teal     = Color(0xFF006858);
  static const tealP    = Color(0xFFDCF0EC);
  static const magenta  = Color(0xFFA01448);
  static const magentaP = Color(0xFFFCEAEF);
  static const gold     = Color(0xFFA07000);
  static const goldP    = Color(0xFFFBF3DC);
  // ── Text hierarchy ────────────────────────────────────────
  static const textDark  = Color(0xFF1C0800);
  static const textMid   = Color(0xFF5A2C10);
  static const textLight = Color(0xFF9A7055);
  static const textFaint = Color(0xFFC8AE98);
  static const border    = Color(0xFFE4D8C4);
  static const borderL   = Color(0xFFEDE5D8);
  // ── White ─────────────────────────────────────────────────
  static const white = Color(0xFFFFFFFF);

  // ── Language colours ──────────────────────────────────────
  static const Map<String, Color> langColors = {
    'hi': Color(0xFF8C1A38),
    'mr': Color(0xFF5B3FA0),
    'gu': Color(0xFF006858),
    'pa': Color(0xFF1B4080),
    'ur': Color(0xFF7C2D12),
  };
  static Color forCode(String code) => langColors[code] ?? red;

  // ── Text styles ───────────────────────────────────────────
  static TextStyle display(double size, {Color color = const Color(0xFF1C0800), FontWeight fw = FontWeight.w400}) =>
    GoogleFonts.shrikhand(fontSize: size, color: color, fontWeight: fw);

  static TextStyle body(double size, {Color color = const Color(0xFF1C0800), FontWeight fw = FontWeight.w400, double? height, double? letterSpacing}) =>
    GoogleFonts.hindMadurai(fontSize: size, color: color, fontWeight: fw, height: height, letterSpacing: letterSpacing);

  static ThemeData get theme => ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme.light(primary: red, secondary: saffron, surface: ivory, onPrimary: white),
    scaffoldBackgroundColor: ivory,
    appBarTheme: const AppBarTheme(
      backgroundColor: ivory,
      elevation: 0,
      scrolledUnderElevation: 0,
      iconTheme: IconThemeData(color: textDark),
    ),
  );
}
