import 'dart:async';

import 'package:just_audio/just_audio.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../shared/widgets/living_background.dart';
import '../../player/presentation/mini_player.dart';
import '../../player/presentation/now_playing_sheet.dart';
import '../../player/services/audio_player_service.dart';
import '../../settings/presentation/settings_screen.dart';
import '../data/local_music_scanner.dart';
import '../models/track.dart';
import 'library_tab.dart';
import 'search_tab.dart';
import 'track_tile.dart';
import 'your_mix_hero.dart';

/// Home screen showcasing Material 3 Expressive surfaces and device music scanning.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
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
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final LocalMusicScanner _scanner = LocalMusicScanner();
  final AudioPlayerService _audioService = AudioPlayerService();
  final List<StreamSubscription<Object?>> _subscriptions = [];

  List<Track> _tracks = const [];
  int _currentIndex = 0;
  int _selectedTab = 0;
  bool _isPlaying = false;
  bool _isScanning = true;
  bool _hasPermission = true;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;

  Track get _currentTrack => _tracks[_currentIndex];

  @override
  void initState() {
    super.initState();
    _subscriptions.addAll([
      _audioService.playingStream.listen((playing) {
        if (!mounted) return;
        setState(() => _isPlaying = playing);
      }),
      _audioService.positionStream.listen((pos) {
        if (!mounted) return;
        setState(() => _position = pos);
      }),
      _audioService.durationStream.listen((dur) {
        if (!mounted || dur == null) return;
        setState(() => _duration = dur);
      }),
      _audioService.playerStateStream.listen((state) {
        if (state.processingState == ProcessingState.completed && _tracks.isNotEmpty) {
          _nextTrack();
        }
      }),
    ]);
    _scanLibrary();
  }

  @override
  void dispose() {
    for (final sub in _subscriptions) {
      sub.cancel();
    }
    _audioService.dispose();
    super.dispose();
  }

  Future<void> _scanLibrary() async {
    setState(() => _isScanning = true);
    final result = await _scanner.scanDeviceTracks();
    if (!mounted) return;
    setState(() {
      _hasPermission = result.hasPermission;
      _tracks = result.tracks;
      _isScanning = false;
      if (_currentIndex >= _tracks.length) {
        _currentIndex = 0;
        _isPlaying = false;
      }
    });
  }

  BorderRadius _segmentedRadius(int index, int count) {
    const outer = Radius.circular(AppSpacing.cardRadius);
    const inner = Radius.circular(6);
    if (count <= 1) return const BorderRadius.all(outer);
    if (index == 0) return const BorderRadius.vertical(top: outer, bottom: inner);
    if (index == count - 1) return const BorderRadius.vertical(top: inner, bottom: outer);
    return const BorderRadius.all(inner);
  }

  Future<void> _selectTrack(int index) async {
    setState(() {
      _currentIndex = index;
      _position = Duration.zero;
      _duration = _tracks[index].duration;
    });
    await _audioService.playTrack(_tracks[index]);
  }

  Future<void> _togglePlay() async {
    if (_tracks.isEmpty) return;
    if (_audioService.duration == null) {
      await _audioService.playTrack(_tracks[_currentIndex]);
    } else {
      await _audioService.togglePlay();
    }
  }

  Future<void> _nextTrack() async {
    if (_tracks.isEmpty) return;
    await _selectTrack((_currentIndex + 1) % _tracks.length);
  }

  Future<void> _previousTrack() async {
    if (_tracks.isEmpty) return;
    await _selectTrack((_currentIndex - 1 + _tracks.length) % _tracks.length);
  }

  void _toggleFavorite(int index) {
    setState(() {
      final updated = _tracks[index].copyWith(isFavorite: !_tracks[index].isFavorite);
      _tracks = List<Track>.of(_tracks)..[index] = updated;
    });
  }

  void _openNowPlaying() {
    if (_tracks.isEmpty) return;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppSpacing.sheetRadius)),
      ),
      builder: (_) => StreamBuilder<Duration>(
        stream: _audioService.positionStream,
        initialData: _position,
        builder: (context, snapshot) => NowPlayingSheet(
          track: _currentTrack,
          isPlaying: _isPlaying,
          position: snapshot.data ?? _position,
          duration: _duration,
          onSeek: _audioService.seek,
          onTogglePlay: _togglePlay,
          onToggleFavorite: () => _toggleFavorite(_currentIndex),
          onNext: _nextTrack,
          onPrevious: _previousTrack,
        ),
      ),
    );
  }

  Future<void> _shuffleAndPlay() async {
    if (_tracks.isEmpty) return;
    final nextIndex = (_currentIndex + 1) % _tracks.length;
    await _selectTrack(nextIndex);
  }

  void _openSettings() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SettingsScreen(
          isDarkMode: widget.isDarkMode,
          onToggleDarkMode: widget.onToggleDarkMode,
          useDynamicColor: widget.useDynamicColor,
          onToggleDynamicColor: widget.onToggleDynamicColor,
          seedColor: widget.seedColor,
          onSelectSeedColor: widget.onSelectSeedColor,
        ),
      ),
    );
  }

  Widget _buildTopBar(ColorScheme colorScheme, TextTheme textTheme) {
    return Row(
      children: [
        IconButton.filledTonal(
          tooltip: 'Menu',
          onPressed: _openSettings,
          style: IconButton.styleFrom(
            backgroundColor: colorScheme.surfaceContainerHigh,
            foregroundColor: colorScheme.onSurface,
          ),
          icon: const Icon(Icons.menu_rounded, size: 20),
        ),
        const SizedBox(width: AppSpacing.xs),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(AppSpacing.pillRadius),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.play_arrow_rounded, size: 18, color: colorScheme.onSurface),
              const SizedBox(width: 6),
              Text(
                'AradMusic',
                style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
        const Spacer(),
        IconButton.filledTonal(
          tooltip: 'Refresh Library',
          onPressed: _isScanning ? null : _scanLibrary,
          style: IconButton.styleFrom(
            backgroundColor: colorScheme.surfaceContainerHigh,
            foregroundColor: colorScheme.onSurface,
          ),
          icon: const Icon(Icons.refresh_rounded, size: 20),
        ),
        const SizedBox(width: AppSpacing.xs),
        IconButton.filledTonal(
          tooltip: 'Settings',
          onPressed: _openSettings,
          style: IconButton.styleFrom(
            backgroundColor: colorScheme.surfaceContainerHigh,
            foregroundColor: colorScheme.onSurface,
          ),
          icon: const Icon(Icons.settings_rounded, size: 20),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      extendBody: true,
      body: LivingBackground(
        child: SafeArea(
          bottom: false,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.sm,
              AppSpacing.lg,
              140,
            ),
            children: [
              _buildTopBar(colorScheme, textTheme),
              const SizedBox(height: AppSpacing.xl),
              AnimatedSwitcher(
                duration: AppSpacing.standardAnim,
                switchInCurve: AppSpacing.expressiveCurve,
                switchOutCurve: Curves.easeIn,
                transitionBuilder: (child, animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.03),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  );
                },
                child: KeyedSubtree(
                  key: ValueKey<int>(_selectedTab),
                  child: _selectedTab == 1
                      ? SearchTab(
                          tracks: _tracks,
                          currentIndex: _currentIndex,
                          onSelectTrack: _selectTrack,
                        )
                      : _selectedTab == 2
                          ? LibraryTab(
                              tracks: _tracks,
                              currentIndex: _currentIndex,
                              onSelectTrack: _selectTrack,
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                YourMixHero(
                                  onShuffle: _shuffleAndPlay,
                                  onOpenDailyMix:
                                      _tracks.isEmpty ? _scanLibrary : () => _selectTrack(0),
                                ),
                                const SizedBox(height: AppSpacing.lg),
            if (_isScanning)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.xl * 2),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (_tracks.isEmpty)
              Container(
                padding: const EdgeInsets.all(AppSpacing.xl),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
                ),
                child: Column(
                  children: [
                    Icon(
                      _hasPermission ? Icons.library_music_rounded : Icons.lock_rounded,
                      size: 48,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      _hasPermission ? 'Nothing to display' : 'Permission required',
                      style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      _hasPermission
                          ? 'No audio files were found on this device.'
                          : 'Allow audio access to scan music on your device.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    FilledButton.tonalIcon(
                      onPressed: _scanLibrary,
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Refresh'),
                    ),
                  ],
                ),
              )
            else ...[
              Text(
                'Quick Picks',
                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: AppSpacing.sm),
              SizedBox(
                height: 172,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _tracks.length,
                  separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
                  itemBuilder: (context, index) {
                    final track = _tracks[index];
                    return InkWell(
                      borderRadius: BorderRadius.circular(AppSpacing.artworkRadius),
                      onTap: () => _selectTrack(index),
                      child: Container(
                        width: 146,
                        padding: const EdgeInsets.all(AppSpacing.xs + 2),
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainer,
                          borderRadius: BorderRadius.circular(AppSpacing.artworkRadius),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
                                  gradient: LinearGradient(
                                    colors: [
                                      colorScheme.primaryContainer,
                                      colorScheme.secondaryContainer,
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                child: Icon(
                                  Icons.album_rounded,
                                  size: 44,
                                  color: colorScheme.onPrimaryContainer,
                                ),
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              track.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            Text(
                              track.artist,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Text(
                'Library',
                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: AppSpacing.sm),
              for (var i = 0; i < _tracks.length; i++) ...[
                TrackTile(
                  track: _tracks[i],
                  isActive: i == _currentIndex,
                  borderRadius: _segmentedRadius(i, _tracks.length),
                  onTap: () => _selectTrack(i),
                ),
                if (i != _tracks.length - 1) const SizedBox(height: 3),
              ],
            ],
                              ],
                            ),
                ),
              ),
          ],
        ),
      ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_tracks.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                0,
                AppSpacing.md,
                AppSpacing.xs,
              ),
              child: MiniPlayer(
                track: _currentTrack,
                isPlaying: _isPlaying,
                onTap: _openNowPlaying,
                onTogglePlay: _togglePlay,
                onNext: _nextTrack,
              ),
            ),
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
            child: NavigationBar(
              selectedIndex: _selectedTab,
              onDestinationSelected: (index) => setState(() => _selectedTab = index),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home_rounded),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.search_rounded),
                  label: 'Search',
                ),
                NavigationDestination(
                  icon: Icon(Icons.library_music_outlined),
                  selectedIcon: Icon(Icons.library_music_rounded),
                  label: 'Library',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
