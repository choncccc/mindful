import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

import '../data/content.dart';
import '../theme.dart';

/// Plays the songs of one activity, moving on to the next when one ends.
class MusicController extends ChangeNotifier {
  MusicController(this.songs);

  final List<Song> songs;

  Song? current;
  bool playing = false;
  bool loading = false;
  bool failed = false;
  Duration position = Duration.zero;
  Duration duration = Duration.zero;

  AudioPlayer? _player;
  final _subscriptions = <StreamSubscription<void>>[];
  bool _disposed = false;

  AudioPlayer _create() {
    final player = AudioPlayer()
      // By default every launch copies the songs to a new folder and leaves
      // the old copies behind.
      ..audioCache = AudioCache(prefix: 'assets/music/', cacheId: 'music');
    _subscriptions.addAll([
      player.onPlayerStateChanged.listen((state) {
        playing = state == PlayerState.playing;
        _changed();
      }),
      player.onDurationChanged.listen((value) {
        duration = value;
        _changed();
      }),
      player.onPositionChanged.listen((value) {
        position = value;
        _changed();
      }),
      player.onPlayerComplete.listen((_) => _next()),
    ]);
    return player;
  }

  Future<void> toggle(Song song) async {
    if (loading) return;
    if (song != current || failed) return _start(song);
    await (playing ? _player!.pause() : _player!.resume());
  }

  Future<void> seek(Duration value) async {
    position = value;
    _changed();
    await _player?.seek(value);
  }

  Future<void> _start(Song song) async {
    current = song;
    loading = true;
    failed = false;
    position = duration = Duration.zero;
    _changed();
    try {
      final player = _player ??= _create();
      await player.play(
        AssetSource(song.file),
        // Keep playing when the screen turns off.
        ctx: AudioContext(android: const AudioContextAndroid(stayAwake: true)),
      );
    } on Exception catch (error) {
      debugPrint('Could not play ${song.file}: $error');
      failed = true;
    }
    loading = false;
    _changed();
  }

  void _next() {
    final next = songs.indexOf(current!) + 1;
    if (next < songs.length) {
      _start(songs[next]);
    } else {
      current = null;
      _changed();
    }
  }

  void _changed() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    _player?.dispose();
    super.dispose();
  }
}

class SongList extends StatelessWidget {
  const SongList(this.music, {super.key, required this.color});

  final MusicController music;
  final Color color;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: music,
    builder: (context, _) => Column(
      children: [for (final song in music.songs) _song(context, song)],
    ),
  );

  Widget _song(BuildContext context, Song song) {
    final text = Theme.of(context).textTheme;
    final current = song == music.current;
    final playing = current && music.playing;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Column(
        children: [
          Row(
            children: [
              IconButton.filled(
                onPressed: () => music.toggle(song),
                tooltip: '${playing ? 'Pause' : 'Play'} ${song.title}',
                style: IconButton.styleFrom(
                  backgroundColor: color,
                  foregroundColor: Colors.white,
                ),
                icon: current && music.loading
                    ? const SizedBox.square(
                        dimension: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 3,
                          color: Colors.white,
                        ),
                      )
                    : Icon(
                        playing
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                      ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      song.title,
                      style: text.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppColors.navy,
                      ),
                    ),
                    Text(
                      current && music.failed
                          ? 'This song could not be played.'
                          : song.artist,
                      style: text.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (current && music.duration > Duration.zero)
            Row(
              children: [
                Text(_clock(music.position), style: text.bodySmall),
                Expanded(
                  child: Slider(
                    value: music.position.inMilliseconds
                        .clamp(0, music.duration.inMilliseconds)
                        .toDouble(),
                    max: music.duration.inMilliseconds.toDouble(),
                    activeColor: color,
                    semanticFormatterCallback: (value) =>
                        _clock(Duration(milliseconds: value.round())),
                    onChanged: (value) =>
                        music.seek(Duration(milliseconds: value.round())),
                  ),
                ),
                Text(_clock(music.duration), style: text.bodySmall),
              ],
            ),
        ],
      ),
    );
  }

  static String _clock(Duration d) =>
      '${d.inMinutes}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';
}
