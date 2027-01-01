import 'package:material_ui/material_ui.dart';

/// Material 3 Expressive theme configuration for AradMusic.
/// Accepts an optional wallpaper-derived [ColorScheme] from `dynamic_color`.
abstract final class AppTheme {
  static const Color defaultSeed = Color(0xFF4C6FFF);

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
