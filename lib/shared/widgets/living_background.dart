import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Subtle, theme-aware animated ambient background inspired by Material 3 Expressive.
/// Uses the active [ColorScheme] so it automatically adapts to Dark/Light mode,
/// Dynamic Color, and user-selected palette seeds.
class LivingBackground extends StatefulWidget {
  const LivingBackground({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  State<LivingBackground> createState() => _LivingBackgroundState();
}

class _LivingBackgroundState extends State<LivingBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 14),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final blobAlpha = isDark ? 0.24 : 0.20;

    return Stack(
      children: [
        Positioned.fill(
          child: ColoredBox(color: colorScheme.surface),
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: RepaintBoundary(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  final t = _controller.value;
                  final wave = math.sin(t * math.pi);
                  return CustomPaint(
                    painter: _AmbientBlobsPainter(
                      primary: colorScheme.primaryContainer.withValues(alpha: blobAlpha),
                      secondary: colorScheme.secondaryContainer.withValues(alpha: blobAlpha * 0.85),
                      tertiary: colorScheme.tertiaryContainer.withValues(alpha: blobAlpha * 0.9),
                      progress: t,
                      wave: wave,
                    ),
                  );
                },
              ),
            ),
          ),
        ),
        widget.child,
      ],
    );
  }
}

class _AmbientBlobsPainter extends CustomPainter {
  const _AmbientBlobsPainter({
    required this.primary,
    required this.secondary,
    required this.tertiary,
    required this.progress,
    required this.wave,
  });

  final Color primary;
  final Color secondary;
  final Color tertiary;
  final double progress;
  final double wave;

  @override
  void paint(Canvas canvas, Size size) {
    final maxDim = math.max(size.width, size.height);

    _drawGlow(
      canvas,
      center: Offset(
        size.width * (0.20 + 0.22 * progress),
        size.height * (0.14 + 0.08 * wave),
      ),
      radius: maxDim * 0.55,
      color: primary,
    );
    _drawGlow(
      canvas,
      center: Offset(
        size.width * (0.88 - 0.18 * progress),
        size.height * (0.45 + 0.12 * (1 - wave)),
      ),
      radius: maxDim * 0.50,
      color: tertiary,
    );
    _drawGlow(
      canvas,
      center: Offset(
        size.width * (0.30 + 0.30 * (1 - progress)),
        size.height * (0.88 - 0.10 * wave),
      ),
      radius: maxDim * 0.48,
      color: secondary,
    );
  }

  void _drawGlow(
    Canvas canvas, {
    required Offset center,
    required double radius,
    required Color color,
  }) {
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [color, color.withValues(alpha: 0)],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(covariant _AmbientBlobsPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.primary != primary ||
        oldDelegate.secondary != secondary ||
        oldDelegate.tertiary != tertiary;
  }
}
