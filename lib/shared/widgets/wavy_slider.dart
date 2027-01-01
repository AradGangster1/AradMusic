import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Material 3 Expressive wavy progress slider inspired by PixelPlayer.
/// Animates a smooth sine wave along the active track while [isPlaying] is true,
/// and flattens cleanly when paused.
class WavySlider extends StatefulWidget {
  const WavySlider({
    super.key,
    required this.value,
    required this.isPlaying,
    required this.onChanged,
  });

  final double value;
  final bool isPlaying;
  final ValueChanged<double>? onChanged;

  @override
  State<WavySlider> createState() => _WavySliderState();
}

class _WavySliderState extends State<WavySlider> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );
    if (widget.isPlaying) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant WavySlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.isPlaying && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTouch(Offset localPosition, double width) {
    final onChanged = widget.onChanged;
    if (onChanged == null || width <= 0) return;
    final clamped = (localPosition.dx / width).clamp(0.0, 1.0);
    onChanged(clamped);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (details) => _handleTouch(details.localPosition, width),
          onHorizontalDragUpdate: (details) => _handleTouch(details.localPosition, width),
          child: SizedBox(
            height: 36,
            width: double.infinity,
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                return CustomPaint(
                  painter: _WavyTrackPainter(
                    value: widget.value.clamp(0.0, 1.0),
                    phase: _controller.value * 2 * math.pi,
                    amplitude: widget.isPlaying ? 3.5 : 0.0,
                    activeColor: colorScheme.primary,
                    inactiveColor: colorScheme.surfaceContainerHighest,
                    thumbColor: colorScheme.primary,
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}

class _WavyTrackPainter extends CustomPainter {
  const _WavyTrackPainter({
    required this.value,
    required this.phase,
    required this.amplitude,
    required this.activeColor,
    required this.inactiveColor,
    required this.thumbColor,
  });

  final double value;
  final double phase;
  final double amplitude;
  final Color activeColor;
  final Color inactiveColor;
  final Color thumbColor;

  @override
  void paint(Canvas canvas, Size size) {
    final centerY = size.height / 2;
    final thumbX = size.width * value;

    final inactivePaint = Paint()
      ..color = inactiveColor
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(thumbX, centerY),
      Offset(size.width, centerY),
      inactivePaint,
    );

    final activePath = Path();
    const wavelength = 28.0;
    for (double x = 0; x <= thumbX; x += 2) {
      final y = centerY + math.sin((x / wavelength) * 2 * math.pi - phase) * amplitude;
      if (x == 0) {
        activePath.moveTo(x, y);
      } else {
        activePath.lineTo(x, y);
      }
    }

    final activePaint = Paint()
      ..color = activeColor
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    canvas.drawPath(activePath, activePaint);

    final thumbPaint = Paint()..color = thumbColor;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(thumbX, centerY), width: 6, height: 22),
        const Radius.circular(3),
      ),
      thumbPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _WavyTrackPainter oldDelegate) {
    return oldDelegate.value != value ||
        oldDelegate.phase != phase ||
        oldDelegate.amplitude != amplitude ||
        oldDelegate.activeColor != activeColor ||
        oldDelegate.inactiveColor != inactiveColor;
  }
}
