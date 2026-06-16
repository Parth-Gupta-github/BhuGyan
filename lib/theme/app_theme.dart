import 'package:flutter/material.dart';

/// Central palette + theme. Tweak [seed] to re-skin the whole app.
class AppTheme {
  static const Color seed = Color(0xFF1565C0); // study-blue
  static const Color landFill = Color(0xFFE8EDF2); // default state fill
  static const Color landStroke = Color(0xFF7E8AA0);
  static const Color selectedStroke = Color(0xFF0D1B2A);

  /// A readable categorical palette for choropleth legends.
  static const List<Color> categorical = [
    Color(0xFF4E79A7),
    Color(0xFFF28E2B),
    Color(0xFF59A14F),
    Color(0xFFE15759),
    Color(0xFFB07AA1),
    Color(0xFF76B7B2),
    Color(0xFFEDC948),
    Color(0xFF9C755F),
    Color(0xFFFF9DA7),
    Color(0xFFBAB0AC),
  ];

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(seedColor: seed);
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: const Color(0xFFF6F8FB),
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        elevation: 0,
        centerTitle: false,
      ),
    );
  }

  static ThemeData dark() {
    final scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.dark,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: const Color(0xFF0E1116),
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        centerTitle: false,
      ),
    );
  }
}
