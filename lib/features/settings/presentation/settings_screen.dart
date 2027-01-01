import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';

/// Material 3 Expressive settings screen for theme and app info.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleDarkMode,
  });

  final bool isDarkMode;
  final ValueChanged<bool> onToggleDarkMode;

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
            borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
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
