import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/library/presentation/home_screen.dart';

void main() => runApp(const AradMusicApp());

class AradMusicApp extends StatelessWidget {
  const AradMusicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AradMusic',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      home: const HomeScreen(),
    );
  }
}
