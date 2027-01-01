import 'package:on_audio_query/on_audio_query.dart';
import 'package:permission_handler/permission_handler.dart';

import '../models/track.dart';

/// Result returned by [LocalMusicScanner.scanDeviceTracks].
class MusicScanResult {
  const MusicScanResult({
    required this.tracks,
    required this.hasPermission,
  });

  final List<Track> tracks;
  final bool hasPermission;
}

/// Scans real audio files stored on the device using Android MediaStore.
class LocalMusicScanner {
  LocalMusicScanner({OnAudioQuery? audioQuery})
      : _audioQuery = audioQuery ?? OnAudioQuery();

  final OnAudioQuery _audioQuery;

  Future<bool> _ensurePermission() async {
    // Android 13+ uses READ_MEDIA_AUDIO; Android 12 and below use READ_EXTERNAL_STORAGE.
    final audioStatus = await Permission.audio.status;
    if (audioStatus.isGranted) return true;

    final audioResult = await Permission.audio.request();
    if (audioResult.isGranted) return true;

    final storageStatus = await Permission.storage.status;
    if (storageStatus.isGranted) return true;

    final storageResult = await Permission.storage.request();
    return storageResult.isGranted;
  }

  Future<MusicScanResult> scanDeviceTracks() async {
    final granted = await _ensurePermission();
    if (!granted) {
      return const MusicScanResult(tracks: [], hasPermission: false);
    }

    final songs = await _audioQuery.querySongs(
      sortType: SongSortType.TITLE,
      orderType: OrderType.ASC_OR_SMALLER,
      uriType: UriType.EXTERNAL,
      ignoreCase: true,
    );

    final tracks = songs
        .where((song) => (song.duration ?? 0) > 0)
        .map(
          (song) => Track(
            id: song.id.toString(),
            title: song.title.trim().isEmpty ? 'Unknown Title' : song.title.trim(),
            artist: (song.artist == null || song.artist == '<unknown>' || song.artist!.trim().isEmpty)
                ? 'Unknown Artist'
                : song.artist!.trim(),
            album: (song.album == null || song.album == '<unknown>' || song.album!.trim().isEmpty)
                ? 'Unknown Album'
                : song.album!.trim(),
            duration: Duration(milliseconds: song.duration ?? 0),
            uri: song.uri,
          ),
        )
        .toList(growable: false);

    return MusicScanResult(tracks: tracks, hasPermission: true);
  }
}
