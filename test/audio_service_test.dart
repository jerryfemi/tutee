import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/lip_sync/mouth_sound.dart';
import 'package:tutee/core/lip_sync/mouth_timings.dart';
import 'package:tutee/core/services/audio_service.dart';
import 'package:tutee/core/services/sound.dart';

/// Plays until [end] or stop, like the real one.
class _Player extends Fake implements AudioPlayer {
  Completer<void>? _ending;
  bool isMissing = false;
  final loaded = <String>[];

  @override
  Duration position = Duration.zero;

  void end() => _ending?.complete();

  @override
  Future<Duration?> setAsset(
    String assetPath, {
    String? package,
    bool preload = true,
    Duration? initialPosition,
    dynamic tag,
  }) async {
    if (isMissing) throw PlatformException(code: 'missing');
    loaded.add(assetPath);
    return const Duration(seconds: 1);
  }

  @override
  Future<Duration?> setFilePath(
    String filePath, {
    Duration? initialPosition,
    bool preload = true,
    dynamic tag,
  }) async {
    if (isMissing) throw PlatformException(code: 'missing');
    loaded.add(filePath);
    return null;
  }

  @override
  Future<void> setSpeed(double speed) async {}

  @override
  Future<void> play() => (_ending = Completer<void>()).future;

  @override
  Future<void> stop() async {
    if (_ending?.isCompleted == false) _ending!.complete();
  }
}

const _mouth = [(sound: MouthSound.lips, at: Duration.zero)];

class _Mouths extends Fake implements MouthTimings {
  @override
  Future<List<MouthCue>?> of(String asset) async => _mouth;
}

/// A device voice whose events come when the test says so.
class _Voice extends Fake implements FlutterTts {
  final said = <String>[];
  late VoidCallback start, end, cancel;

  @override
  void setStartHandler(VoidCallback callback) => start = callback;
  @override
  void setCompletionHandler(VoidCallback callback) => end = callback;
  @override
  void setCancelHandler(VoidCallback callback) => cancel = callback;
  @override
  void setProgressHandler(ProgressHandler callback) {}
  @override
  void setErrorHandler(ErrorHandler handler) {}
  @override
  Future<dynamic> setLanguage(String language) async {}
  @override
  Future<dynamic> get getVoices async => [
    {'name': 'Amélie', 'locale': 'fr-FR'},
  ];
  @override
  Future<dynamic> setVoice(Map<String, String> voice) async {}
  @override
  Future<dynamic> setSpeechRate(double rate) async {}
  @override
  Future<dynamic> speak(String text, {bool focus = false}) async =>
      said.add(text);
  @override
  Future<dynamic> stop() async {}
}

void main() {
  const recorded = Sound.french('Bonjour', asset: 'bonjour.mp3');
  const spoken = Sound.french('Salut');
  const mine = Sound.recording('mine.wav');

  late _Player player;
  late _Voice voice;
  late AudioService audio;

  setUp(() {
    player = _Player();
    voice = _Voice();
    audio = AudioService(player, voice, _Mouths());
  });

  for (final sound in [recorded, mine]) {
    testWidgets('$sound is playing until it ends', (tester) async {
      unawaited(audio.play(sound));
      await tester.pump();
      expect(audio.playing.value, sound);
      expect(audio.speaking.value, sound == mine ? isNull : isNotNull);
      player.end();
      await tester.pump();
      expect(audio.playing.value, isNull);
      expect(audio.speaking.value, isNull);
    });
  }

  testWidgets('his mouth follows the recording', (tester) async {
    unawaited(audio.play(recorded));
    await tester.pump();
    final line = audio.speaking.value!;
    expect(line.mouth, _mouth);
    player.position = const Duration(milliseconds: 300);
    expect(line.position!(), player.position);
    player.end();
    await tester.pump();
  });

  testWidgets('a downloaded recording plays from the phone', (tester) async {
    final phone = Directory.systemTemp.createTempSync('tutee_phone');
    addTearDown(() => phone.deleteSync(recursive: true));
    Future<File?> find(String asset) async => asset.startsWith('a2/')
        ? File('${phone.path}/${asset.split('/').last}')
        : null;
    File('${phone.path}/mouths.json').writeAsStringSync(
      '{"cafe.mp3": {"bytes": 1, "sounds": [["lips", 80]]}}',
    );
    audio = AudioService(player, voice, _Mouths(), find);
    unawaited(audio.play(const Sound.french('Café', asset: 'a2/cafe.mp3')));
    await tester.pump();
    expect(player.loaded, ['${phone.path}/cafe.mp3']);
    unawaited(audio.play(recorded));
    await tester.pump();
    expect(player.loaded.last, 'bonjour.mp3');
    player.end();
    await tester.pump();

    // His mouth follows it too.
    final mouth = await tester.runAsync(
      () => MouthTimings(downloaded: find).of('a2/cafe.mp3'),
    );
    expect(mouth?.single.sound, MouthSound.lips);
  });

  testWidgets('stop is quiet at once', (tester) async {
    unawaited(audio.play(mine));
    await tester.pump();
    await audio.stop();
    expect(audio.playing.value, isNull);
  });

  testWidgets('the end of one sound does not hide the next', (tester) async {
    unawaited(audio.play(recorded));
    await tester.pump();
    unawaited(audio.play(mine));
    await tester.pump();
    expect(audio.playing.value, mine);
  });

  testWidgets('of two quick presses only the last one plays', (tester) async {
    unawaited(audio.play(recorded));
    unawaited(audio.play(mine));
    await tester.pump();
    expect(audio.playing.value, mine);
    expect(player.loaded, ['mine.wav']);
    expect(voice.said, isEmpty);
  });

  testWidgets('a recording that fails is not playing', (tester) async {
    player.isMissing = true;
    await audio.play(mine);
    expect(audio.playing.value, isNull);
  });

  group('the device voice', () {
    testWidgets('is playing until it ends', (tester) async {
      await audio.play(spoken);
      expect(audio.playing.value, spoken);
      expect(audio.speaking.value, isNull, reason: 'nothing is heard yet');
      voice.start();
      expect(audio.speaking.value, isNotNull);
      await tester.pump(AppMotion.voiceStart * 2);
      expect(audio.playing.value, spoken, reason: 'long lines are fine');
      voice.end();
      expect(audio.playing.value, isNull);
    });

    testWidgets('stands in for a missing recording', (tester) async {
      player.isMissing = true;
      await audio.play(recorded);
      expect(voice.said, ['Bonjour']);
      expect(audio.playing.value, recorded);
      voice.start();
      voice.end();
      expect(audio.playing.value, isNull);
    });

    testWidgets('may report the last line late', (tester) async {
      await audio.play(spoken);
      voice.start();
      const next = Sound.french('Merci');
      await audio.play(next);
      voice.cancel();
      expect(audio.playing.value, next);
      voice.start();
      voice.end();
      expect(audio.playing.value, isNull);
    });

    testWidgets('is given up on when nothing is heard', (tester) async {
      await audio.play(spoken);
      await tester.pump(AppMotion.voiceStart);
      expect(audio.playing.value, isNull);
    });
  });
}
