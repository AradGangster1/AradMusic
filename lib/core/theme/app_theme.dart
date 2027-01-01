import 'package:material_ui/material_ui.dart';

/// Named Material 3 Expressive seed color preset.
class PalettePreset {
  const PalettePreset({required this.name, required this.color});

  final String name;
  final Color color;
}

/// Material 3 Expressive theme configuration for AradMusic.
/// Accepts an optional wallpaper-derived [ColorScheme] from `dynamic_color`.
abstract final class AppTheme {
  static const Color defaultSeed = Color(0xFF4C6FFF);

  static const List<PalettePreset> palettes = [
    PalettePreset(name: 'Indigo', color: Color(0xFF4C6FFF)),
    PalettePreset(name: 'Violet', color: Color(0xFF7C4DFF)),
    PalettePreset(name: 'Ocean', color: Color(0xFF00838F)),
    PalettePreset(name: 'Emerald', color: Color(0xFF2E7D32)),
    PalettePreset(name: 'Amber', color: Color(0xFFD97706)),
    PalettePreset(name: 'Coral', color: Color(0xFFE64A19)),
    PalettePreset(name: 'Crimson', color: Color(0xFFC2185B)),
    PalettePreset(name: 'Slate', color: Color(0xFF455A64)),
  ];

  static ThemeData dark({ColorScheme? dynamicScheme, Color seedColor = defaultSeed}) {
    final colorScheme = dynamicScheme ??
        ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.dark,
        );
    return _buildTheme(colorScheme);
  }

  static ThemeData light({ColorScheme? dynamicScheme, Color seedColor = defaultSeed}) {
    final colorScheme = dynamicScheme ??
        ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.light,
        );
    return _buildTheme(colorScheme);
  }

  static ThemeData _buildTheme(ColorScheme colorScheme) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainer,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
    );
  }
}
