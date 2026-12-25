import 'dart:async';
import 'dart:io';

import 'package:audioplayers_platform_interface/audioplayers_platform_interface.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindful/data/content.dart';
import 'package:mindful/widgets/music_player.dart';

/// Stands in for the phone's audio player.
class FakeAudio extends AudioplayersPlatformInterface {
  final events = StreamController<AudioEvent>.broadcast();
  final opened = <String>[];
  final calls = <String>[];

  @override
  Stream<AudioEvent> getEventStream(String playerId) => events.stream;

  @override
  Future<void> setSourceUrl(
    String playerId,
    String url, {
    bool? isLocal,
    String? mimeType,
  }) async {
    opened.add(url.split('/').last);
    events
      ..add(
        const AudioEvent(
          eventType: AudioEventType.duration,
          duration: Duration(minutes: 3),
        ),
      )
      ..add(
        const AudioEvent(eventType: AudioEventType.prepared, isPrepared: true),
      );
  }

  @override
  Future<int?> getCurrentPosition(String playerId) async => 0;

  @override
  Future<void> resume(String playerId) async => calls.add('resume');

  @override
  Future<void> pause(String playerId) async => calls.add('pause');

  @override
  Future<void> dispose(String playerId) async => calls.add('dispose');

  // The remaining calls all return Future<void>.
  @override
  dynamic noSuchMethod(Invocation invocation) => Future<void>.value();
}

class FakeGlobalAudio extends GlobalAudioplayersPlatformInterface {
  @override
  Stream<GlobalAudioEvent> getGlobalEventStream() => const Stream.empty();

  @override
  dynamic noSuchMethod(Invocation invocation) => Future<void>.value();
}

void main() {
  test('songs play, pause and follow one another', () async {
    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    final temp = await Directory.systemTemp.createTemp('mindful_music');
    addTearDown(() => temp.delete(recursive: true));
    binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (_) async => temp.path,
    );
    final audio = FakeAudio();
    AudioplayersPlatformInterface.instance = audio;
    GlobalAudioplayersPlatformInterface.instance = FakeGlobalAudio();

    final songs = weeklyActivities
        .firstWhere((a) => a.id == 'music_therapy')
        .sections
        .expand((s) => s.songs)
        .toList();
    expect(songs, hasLength(8));

    final music = MusicController(songs);
    await music.toggle(songs.first);
    await pumpEventQueue();
    expect(music.failed, isFalse);
    expect(music.playing, isTrue);
    expect(music.duration, const Duration(minutes: 3));

    await music.toggle(songs.first);
    await pumpEventQueue();
    expect(music.playing, isFalse);
    await music.toggle(songs.first);
    await pumpEventQueue();
    expect(music.playing, isTrue);
    expect(audio.opened, hasLength(1));

    // Also proves that every file is bundled under the name in the list.
    for (var i = 1; i <= songs.length; i++) {
      audio.events.add(const AudioEvent(eventType: AudioEventType.complete));
      await pumpEventQueue();
      while (music.loading) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      expect(music.failed, isFalse);
      expect(music.current, i < songs.length ? songs[i] : null);
    }
    expect(audio.opened, [for (final song in songs) song.file]);

    music.dispose();
    await pumpEventQueue();
    expect(audio.calls.last, 'dispose');
  });
}
