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
          ),
          darkTheme: AppTheme.dark(
            dynamicScheme: _useDynamicColor ? darkDynamic : null,
          ),
          home: HomeScreen(
            isDarkMode: _isDarkMode,
            onToggleDarkMode: (value) => setState(() => _isDarkMode = value),
            useDynamicColor: _useDynamicColor,
            onToggleDynamicColor: (value) => setState(() => _useDynamicColor = value),
          ),
        );
      },
    );
  }
}
