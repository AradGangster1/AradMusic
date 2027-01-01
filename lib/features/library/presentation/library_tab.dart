import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_spacing.dart';
import '../models/track.dart';
import 'track_tile.dart';

enum _LibraryFilter { songs, favorites, artists, albums }

/// Material 3 Expressive Library tab with Songs, Favorites, Artists, and Albums filters.
class LibraryTab extends StatefulWidget {
  const LibraryTab({
    super.key,
    required this.tracks,
    required this.currentIndex,
    required this.onSelectTrack,
  });

  final List<Track> tracks;
  final int currentIndex;
  final ValueChanged<int> onSelectTrack;

  @override
  State<LibraryTab> createState() => _LibraryTabState();
}

class _LibraryTabState extends State<LibraryTab> {
  _LibraryFilter _filter = _LibraryFilter.songs;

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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Library',
          style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: AppSpacing.md),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final filter in _LibraryFilter.values) ...[
                ChoiceChip(
                  label: Text(_labelFor(filter)),
                  selected: _filter == filter,
                  onSelected: (_) => setState(() => _filter = filter),
                ),
                const SizedBox(width: AppSpacing.xs),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        if (_filter == _LibraryFilter.songs)
          _buildTrackList(widget.tracks)
        else if (_filter == _LibraryFilter.favorites)
          _buildTrackList(
            widget.tracks.where((t) => t.isFavorite).toList(growable: false),
            emptyLabel: 'No favorites yet',
          )
        else if (_filter == _LibraryFilter.artists)
          _buildGroupList(
            colorScheme,
            textTheme,
            _groupBy(widget.tracks, (t) => t.artist),
            Icons.person_rounded,
          )
        else
          _buildGroupList(
            colorScheme,
            textTheme,
            _groupBy(widget.tracks, (t) => t.album),
            Icons.album_rounded,
          ),
      ],
    );
  }

  String _labelFor(_LibraryFilter filter) {
    return switch (filter) {
      _LibraryFilter.songs => 'Songs',
      _LibraryFilter.favorites => 'Favorites',
      _LibraryFilter.artists => 'Artists',
      _LibraryFilter.albums => 'Albums',
    };
  }

  Map<String, List<Track>> _groupBy(List<Track> tracks, String Function(Track) keyOf) {
    final map = <String, List<Track>>{};
    for (final track in tracks) {
      final key = keyOf(track);
      (map[key] ??= []).add(track);
    }
    return map;
  }

  Widget _buildTrackList(List<Track> items, {String emptyLabel = 'Nothing to display'}) {
    if (items.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
        child: Center(child: Text(emptyLabel)),
      );
    }
    return Column(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          TrackTile(
            track: items[i],
            isActive: widget.tracks.indexOf(items[i]) == widget.currentIndex,
            borderRadius: _segmentedRadius(i, items.length),
            onTap: () {
              final originalIndex = widget.tracks.indexOf(items[i]);
              if (originalIndex != -1) widget.onSelectTrack(originalIndex);
            },
          ),
          if (i != items.length - 1) const SizedBox(height: 3),
        ],
      ],
    );
  }

  Widget _buildGroupList(
    ColorScheme colorScheme,
    TextTheme textTheme,
    Map<String, List<Track>> groups,
    IconData icon,
  ) {
    final entries = groups.entries.toList(growable: false);
    if (entries.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
        child: Center(child: Text('Nothing to display')),
      );
    }
    return Column(
      children: [
        for (var i = 0; i < entries.length; i++) ...[
          Material(
            color: colorScheme.surfaceContainer,
            borderRadius: _segmentedRadius(i, entries.length),
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: colorScheme.primaryContainer,
                child: Icon(icon, color: colorScheme.onPrimaryContainer),
              ),
              title: Text(
                entries[i].key,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
              subtitle: Text('${entries[i].value.length} track(s)'),
              onTap: () {
                final firstIndex = widget.tracks.indexOf(entries[i].value.first);
                if (firstIndex != -1) widget.onSelectTrack(firstIndex);
              },
            ),
          ),
          if (i != entries.length - 1) const SizedBox(height: 3),
        ],
      ],
    );
  }
}
