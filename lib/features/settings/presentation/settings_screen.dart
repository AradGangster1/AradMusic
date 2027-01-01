import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/living_background.dart';

/// Material 3 Expressive settings screen for theme, dynamic color, palette, and app info.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleDarkMode,
    required this.useDynamicColor,
    required this.onToggleDynamicColor,
    required this.seedColor,
    required this.onSelectSeedColor,
  });

  final bool isDarkMode;
  final ValueChanged<bool> onToggleDarkMode;
  final bool useDynamicColor;
  final ValueChanged<bool> onToggleDynamicColor;
  final Color seedColor;
  final ValueChanged<Color> onSelectSeedColor;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.transparent,
      ),
      body: LivingBackground(
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.lg,
            MediaQuery.paddingOf(context).top + kToolbarHeight + AppSpacing.md,
            AppSpacing.lg,
            AppSpacing.lg,
          ),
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
            'Color Palette',
            style: textTheme.titleSmall?.copyWith(
              color: colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Material(
            color: colorScheme.surfaceContainer,
            borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Wrap(
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.md,
                children: [
                  for (final preset in AppTheme.palettes)
                    _PaletteSwatch(
                      preset: preset,
                      isSelected: !useDynamicColor && seedColor == preset.color,
                      onTap: () => onSelectSeedColor(preset.color),
                    ),
                ],
              ),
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
      ),
    );
  }
}

class _PaletteSwatch extends StatelessWidget {
  const _PaletteSwatch({
    required this.preset,
    required this.isSelected,
    required this.onTap,
  });

  final PalettePreset preset;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Semantics(
      label: preset.name,
      selected: isSelected,
      button: true,
      child: Tooltip(
        message: preset.name,
        child: InkResponse(
          onTap: onTap,
          radius: 28,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: preset.color,
              shape: BoxShape.circle,
              border: isSelected
                  ? Border.all(color: colorScheme.onSurface, width: 3)
                  : null,
            ),
            child: isSelected
                ? const Icon(Icons.check_rounded, color: Colors.white, size: 22)
                : null,
          ),
        ),
      ),
    );
  }
}
