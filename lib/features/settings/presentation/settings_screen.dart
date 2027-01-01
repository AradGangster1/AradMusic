import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_spacing.dart';

/// Material 3 Expressive settings screen for theme, dynamic color, and app info.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleDarkMode,
    required this.useDynamicColor,
    required this.onToggleDynamicColor,
  });

  final bool isDarkMode;
  final ValueChanged<bool> onToggleDarkMode;
  final bool useDynamicColor;
  final ValueChanged<bool> onToggleDynamicColor;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          Text(
            'Appearance',
            style: textTheme.titleSmall?.copyWith(
              color: colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Material(
            color: colorScheme.surfaceContainer,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppSpacing.cardRadius),
              bottom: Radius.circular(6),
            ),
            clipBehavior: Clip.antiAlias,
            child: SwitchListTile(
              secondary: Icon(
                isDarkMode ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                color: colorScheme.primary,
              ),
              title: const Text(
                'Dark Theme',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: const Text('Switch between dark and light tonal surfaces'),
              value: isDarkMode,
              onChanged: onToggleDarkMode,
            ),
          ),
          const SizedBox(height: 3),
          Material(
            color: colorScheme.surfaceContainer,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(6),
              bottom: Radius.circular(AppSpacing.cardRadius),
            ),
            clipBehavior: Clip.antiAlias,
            child: SwitchListTile(
              secondary: Icon(
                Icons.palette_rounded,
                color: colorScheme.primary,
              ),
              title: const Text(
                'Dynamic Color',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: const Text('Match Material You wallpaper palette (Android 12+)'),
              value: useDynamicColor,
              onChanged: onToggleDynamicColor,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            'About',
            style: textTheme.titleSmall?.copyWith(
              color: colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Material(
            color: colorScheme.surfaceContainer,
            borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
            child: ListTile(
              leading: Icon(Icons.music_note_rounded, color: colorScheme.primary),
              title: const Text(
                'AradMusic',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: const Text('Phase 1 · Material 3 Expressive'),
            ),
          ),
        ],
      ),
    );
  }
}
