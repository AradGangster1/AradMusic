import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/utils/duration_formatter.dart';
import '../../../shared/widgets/wavy_slider.dart';
import '../../library/models/track.dart';

/// Expandable Material 3 Expressive now-playing bottom sheet.
class NowPlayingSheet extends StatefulWidget {
  const NowPlayingSheet({
    super.key,
    required this.track,
    required this.isPlaying,
    required this.position,
    required this.duration,
    required this.onSeek,
    required this.onTogglePlay,
    required this.onToggleFavorite,
    required this.onNext,
    required this.onPrevious,
  });

  final Track track;
  final bool isPlaying;
  final Duration position;
  final Duration duration;
  final ValueChanged<Duration> onSeek;
  final VoidCallback onTogglePlay;
  final VoidCallback onToggleFavorite;
  final VoidCallback onNext;
  final VoidCallback onPrevious;

  @override
  State<NowPlayingSheet> createState() => _NowPlayingSheetState();
}

class _NowPlayingSheetState extends State<NowPlayingSheet> {
  bool _shuffleEnabled = false;
  bool _repeatEnabled = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final totalMs = widget.duration.inMilliseconds > 0
        ? widget.duration.inMilliseconds
        : widget.track.duration.inMilliseconds;
    final currentMs = widget.position.inMilliseconds.clamp(0, totalMs > 0 ? totalMs : 0);
    final progress = totalMs > 0 ? (currentMs / totalMs).clamp(0.0, 1.0) : 0.0;
    final totalDuration = Duration(milliseconds: totalMs);
    final elapsed = Duration(milliseconds: currentMs);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.md,
        AppSpacing.xl,
        AppSpacing.xxl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: AppSpacing.lg),
            decoration: BoxDecoration(
              color: colorScheme.outlineVariant,
              borderRadius: BorderRadius.circular(AppSpacing.pillRadius),
            ),
          ),
          AspectRatio(
            aspectRatio: 1,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSpacing.sheetRadius),
                gradient: LinearGradient(
                  colors: [colorScheme.primaryContainer, colorScheme.secondaryContainer],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Icon(
                Icons.album_rounded,
                size: 112,
                color: colorScheme.onPrimaryContainer,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.track.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      widget.track.artist,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodyLarge?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: widget.onToggleFavorite,
                icon: Icon(
                  widget.track.isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  color: widget.track.isFavorite ? colorScheme.primary : colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          WavySlider(
            value: progress,
            isPlaying: widget.isPlaying,
            onChanged: totalMs > 0
                ? (value) => widget.onSeek(Duration(milliseconds: (totalMs * value).round()))
                : null,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                formatDuration(elapsed),
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              Text(
                formatDuration(totalDuration),
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton.filledTonal(
                onPressed: () => setState(() => _shuffleEnabled = !_shuffleEnabled),
                isSelected: _shuffleEnabled,
                icon: const Icon(Icons.shuffle_rounded),
              ),
              IconButton.filledTonal(
                onPressed: widget.onPrevious,
                iconSize: 30,
                icon: const Icon(Icons.skip_previous_rounded),
              ),
              GestureDetector(
                onTap: widget.onTogglePlay,
                child: AnimatedContainer(
                  duration: AppSpacing.standardAnim,
                  curve: AppSpacing.expressiveCurve,
                  width: 76,
                  height: 76,
                  decoration: BoxDecoration(
                    color: colorScheme.primary,
                    borderRadius: BorderRadius.circular(widget.isPlaying ? 24 : 38),
                  ),
                  child: Icon(
                    widget.isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                    size: 38,
                    color: colorScheme.onPrimary,
                  ),
                ),
              ),
              IconButton.filledTonal(
                onPressed: widget.onNext,
                iconSize: 30,
                icon: const Icon(Icons.skip_next_rounded),
              ),
              IconButton.filledTonal(
                onPressed: () => setState(() => _repeatEnabled = !_repeatEnabled),
                isSelected: _repeatEnabled,
                icon: const Icon(Icons.repeat_rounded),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
