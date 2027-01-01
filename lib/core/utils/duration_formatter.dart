/// Formats a playback [Duration] into a compact `m:ss` string.
String formatDuration(Duration duration) {
  final totalSeconds = duration.inSeconds.clamp(0, 86400);
  final minutes = totalSeconds ~/ 60;
  final seconds = totalSeconds % 60;
  return '$minutes:${seconds.toString().padLeft(2, '0')}';
}
