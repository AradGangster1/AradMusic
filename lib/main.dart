import 'package:dynamic_color/dynamic_color.dart';
import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'features/library/presentation/home_screen.dart';

void main() => runApp(const AradMusicApp());

class AradMusicApp extends StatefulWidget {
  const AradMusicApp({super.key});

  @override
  State<AradMusicApp> createState() => _AradMusicAppState();
}

class _AradMusicAppState extends State<AradMusicApp> {
  bool _isDarkMode = true;
  bool _useDynamicColor = true;
  Color _seedColor = AppTheme.defaultSeed;

  void _selectSeedColor(Color color) {
    setState(() {
      _seedColor = color;
      _useDynamicColor = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DynamicColorBuilder(
      builder: (lightDynamic, darkDynamic) {
        return MaterialApp(
          title: 'AradMusic',
          debugShowCheckedModeBanner: false,
          themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
          theme: AppTheme.light(
            dynamicScheme: _useDynamicColor ? lightDynamic : null,
            seedColor: _seedColor,
          ),
          darkTheme: AppTheme.dark(
            dynamicScheme: _useDynamicColor ? darkDynamic : null,
            seedColor: _seedColor,
          ),
          home: HomeScreen(
            isDarkMode: _isDarkMode,
            onToggleDarkMode: (value) => setState(() => _isDarkMode = value),
            useDynamicColor: _useDynamicColor,
            onToggleDynamicColor: (value) => setState(() => _useDynamicColor = value),
            seedColor: _seedColor,
            onSelectSeedColor: _selectSeedColor,
          ),
        );
      },
    );
  }
}
