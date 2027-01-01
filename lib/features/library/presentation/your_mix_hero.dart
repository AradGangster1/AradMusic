import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_spacing.dart';

/// Material 3 Expressive "Your Mix" hero section with animated floating centerpiece,
/// accent orbs, shuffle action, and Daily Mix gradient card.
class YourMixHero extends StatefulWidget {
  const YourMixHero({
    super.key,
    required this.onShuffle,
    required this.onOpenDailyMix,
  });

  final VoidCallback onShuffle;
  final VoidCallback onOpenDailyMix;

  @override
  State<YourMixHero> createState() => _YourMixHeroState();
}

class _YourMixHeroState extends State<YourMixHero> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Your\nMix',
                    style: textTheme.displayLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      height: 0.92,
                      letterSpacing: -1.5,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    "Today's Mix for you",
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 58,
              height: 58,
              child: IconButton.filledTonal(
                tooltip: 'Shuffle Mix',
                onPressed: widget.onShuffle,
                style: IconButton.styleFrom(
                  backgroundColor: colorScheme.secondaryContainer,
                  foregroundColor: colorScheme.onSecondaryContainer,
                ),
                icon: const Icon(Icons.shuffle_rounded, size: 28),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        SizedBox(
          height: 220,
          child: RepaintBoundary(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                final t = Curves.easeInOutSine.transform(_controller.value);
                final floatY = (t - 0.5) * 14;
                final angle = (26 + (t - 0.5) * 6) * math.pi / 180;

                return Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned(
                      left: 16,
                      top: 28 - floatY * 0.7,
                      child: _AccentOrb(
                        size: 46,
                        color: colorScheme.surfaceContainerHigh,
                      ),
                    ),
                    Positioned(
                      right: 18,
                      bottom: 24 + floatY * 0.8,
                      child: _AccentOrb(
                        size: 44,
                        color: colorScheme.surfaceContainerHigh,
                      ),
                    ),
                    Transform.translate(
                      offset: Offset(0, floatY * 0.45),
                      child: Transform.rotate(
                        angle: angle,
                        child: Container(
                          width: 112,
                          height: 168,
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(56),
                          ),
                          child: Transform.rotate(
                            angle: -angle,
                            child: Icon(
                              Icons.music_note_rounded,
                              size: 32,
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        InkWell(
          borderRadius: BorderRadius.circular(AppSpacing.artworkRadius),
          onTap: widget.onOpenDailyMix,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSpacing.artworkRadius),
              gradient: LinearGradient(
                colors: [
                  colorScheme.primaryContainer,
                  colorScheme.tertiaryContainer,
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Daily Mix',
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: colorScheme.onPrimaryContainer,
                        ),
                      ),
                      Text(
                        'Based on History',
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onPrimaryContainer.withValues(alpha: 0.8),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: colorScheme.onPrimaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.music_note_rounded,
                    size: 20,
                    color: colorScheme.primaryContainer,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _AccentOrb extends StatelessWidget {
  const _AccentOrb({
    required this.size,
    required this.color,
  });

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}
