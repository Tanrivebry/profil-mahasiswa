import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

/// ThemeData global + palet warna konsisten (primary, secondary, background).
class AppTheme {
  AppTheme._();

  static const Color primary = Color(0xFF4F46E5); // indigo
  static const Color secondary = Color(0xFF06B6D4); // cyan
  static const Color backgroundLight = Color(0xFFF4F5FB);
  static const Color backgroundDark = Color(0xFF0E0F1F);
  static const Color surfaceLight = Colors.white;
  static const Color surfaceDark = Color(0xFF1A1B30);

  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    final scheme = ColorScheme.fromSeed(
      seedColor: primary,
      brightness: brightness,
    ).copyWith(
      primary: isDark ? const Color(0xFF818CF8) : primary,
      secondary: secondary,
      surface: isDark ? surfaceDark : surfaceLight,
    );

    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
    );

    return base.copyWith(
      scaffoldBackgroundColor: isDark ? backgroundDark : backgroundLight,
      textTheme: base.textTheme.apply(
        fontFamily: GoogleFonts.poppins().fontFamily,
      ),
      snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
    );
  }
}
