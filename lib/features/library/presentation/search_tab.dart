import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_spacing.dart';
import '../models/track.dart';
import 'track_tile.dart';

/// Live search tab filtering real device tracks by title, artist, or album.
class SearchTab extends StatefulWidget {
  const SearchTab({
    super.key,
    required this.tracks,
    required this.currentIndex,
    required this.onSelectTrack,
  });

  final List<Track> tracks;
  final int currentIndex;
  final ValueChanged<int> onSelectTrack;

  @override
  State<SearchTab> createState() => _SearchTabState();
}

class _SearchTabState extends State<SearchTab> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  BorderRadius _segmentedRadius(int index, int count) {
    const outer = Radius.circular(AppSpacing.cardRadius);
    const inner = Radius.circular(6);
    if (count <= 1) return const BorderRadius.all(outer);
    if (index == 0) return const BorderRadius.vertical(top: outer, bottom: inner);
    if (index == count - 1) return const BorderRadius.vertical(top: inner, bottom: outer);
    return const BorderRadius.all(inner);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final normalized = _query.trim().toLowerCase();
    final filtered = normalized.isEmpty
        ? widget.tracks
        : widget.tracks.where((t) {
            return t.title.toLowerCase().contains(normalized) ||
                t.artist.toLowerCase().contains(normalized) ||
                t.album.toLowerCase().contains(normalized);
          }).toList(growable: false);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Search',
          style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: AppSpacing.md),
        SearchBar(
          controller: _controller,
          hintText: 'Search songs, artists, albums...',
          leading: const Icon(Icons.search_rounded),
          elevation: const WidgetStatePropertyAll(0),
          backgroundColor: WidgetStatePropertyAll(colorScheme.surfaceContainerHigh),
          trailing: _query.isEmpty
              ? null
              : [
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () {
                      _controller.clear();
                      setState(() => _query = '');
                    },
                  ),
                ],
          onChanged: (value) => setState(() => _query = value),
        ),
        const SizedBox(height: AppSpacing.lg),
        if (filtered.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
            child: Center(
              child: Text(
                'No matching tracks found',
                style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
              ),
            ),
          )
        else
          for (var i = 0; i < filtered.length; i++) ...[
            TrackTile(
              track: filtered[i],
              isActive: widget.tracks.indexOf(filtered[i]) == widget.currentIndex,
              borderRadius: _segmentedRadius(i, filtered.length),
              onTap: () {
                final originalIndex = widget.tracks.indexOf(filtered[i]);
                if (originalIndex != -1) widget.onSelectTrack(originalIndex);
              },
            ),
            if (i != filtered.length - 1) const SizedBox(height: 3),
          ],
      ],
    );
  }
}
