import 'package:material_ui/material_ui.dart';

/// Design tokens from CLAUDE.md (section 4).
class AppTheme {
  AppTheme._();

  // Brand: Emerald -> Teal
  static const Color emerald50 = Color(0xFFECFDF5);
  static const Color emerald100 = Color(0xFFD1FAE5);
  static const Color emerald200 = Color(0xFFA7F3D0);
  static const Color emerald500 = Color(0xFF10B981);
  static const Color emerald600 = Color(0xFF059669);
  static const Color emerald700 = Color(0xFF047857);
  static const Color teal600 = Color(0xFF0D9488);
  static const Color teal800 = Color(0xFF115E59);

  // Accents
  static const Color amber500 = Color(0xFFF59E0B); // reminders / voice
  static const Color sky600 = Color(0xFF0284C7); // manual cash / no receipt

  // Price movement: rose = price up, emerald = price drop
  static const Color rose50 = Color(0xFFFFF1F2);
  static const Color rose600 = Color(0xFFE11D48);

  // Surfaces & text
  static const Color background = Color(0xFFF7F9F8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: emerald600,
        primary: emerald600,
        surface: surface,
      ),
      scaffoldBackgroundColor: background,
      cardTheme: CardThemeData(
        color: surface,
        elevation: 2,
        margin: EdgeInsets.zero,
        shadowColor: Colors.black.withValues(alpha: 0.06),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
    );
  }
}
