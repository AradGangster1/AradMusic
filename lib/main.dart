import 'package:flutter/material.dart';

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

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AradMusic',
      debugShowCheckedModeBanner: false,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      home: HomeScreen(
        isDarkMode: _isDarkMode,
        onToggleDarkMode: (value) => setState(() => _isDarkMode = value),
      ),
    );
  }
}
