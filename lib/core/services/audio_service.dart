import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';

import '../lip_sync/spoken_line.dart';
import '../lip_sync/voice_pace.dart';

/// Plays French pronunciation.
///
/// 1. If the item has a pre-generated MP3 in assets/audio/, play that
///    (best quality, same voice as the AI tutor).
/// 2. Otherwise fall back to the browser's built-in French text-to-speech,
///    so every word has sound even before its MP3 exists.
class AudioService {
  AudioService();

  final AudioPlayer _player = AudioPlayer();
  final FlutterTts _tts = FlutterTts();
  bool _ttsReady = false;

  /// What Pompon is saying at this moment, for his mouth. Null when he is
  /// quiet, and while the learner's own recording plays.
  ValueListenable<SpokenLine?> get speaking => _speaking;
  final _speaking = ValueNotifier<SpokenLine?>(null);
  final _voicePace = VoicePace();

  /// The learner's choice of speed: 1 is Pompon's usual one.
  double pace = 1;

  /// [slow] is for hearing each sound, at the same pitch.
  Future<void> play({
    required String french,
    String? assetPath,
    bool slow = false,
  }) async {
    await stop();
    if (assetPath != null) {
      try {
        final speed = (slow ? 0.7 : 1) * pace;
        final length = await _player.setAsset(assetPath);
        await _player.setSpeed(speed);
        final line = SpokenLine(
          french: french,
          length: (length ?? Duration.zero) * (1 / speed),
        );
        _speaking.value = line;
        await _player.play(); // until it ends or is stopped
        if (identical(_speaking.value, line)) _speaking.value = null;
        return;
      } catch (e) {
        debugPrint('Audio asset missing or failed ($assetPath): $e');
      }
    }
    await _speak(french, slow: slow);
  }

  /// Plays what RecordingService.stop returned: a file, or a blob URL in a
  /// browser.
  Future<void> playRecording(String path) async {
    await stop();
    try {
      await _player.setSpeed(1);
      await (kIsWeb ? _player.setUrl(path) : _player.setFilePath(path));
      await _player.play();
    } catch (e) {
      debugPrint('Could not play the recording: $e');
    }
  }

  Future<void> _speak(String text, {required bool slow}) async {
    if (!_ttsReady) {
      await _tts.setLanguage('fr-FR');
      await _pickFrenchVoice();
      _ttsReady = true;
    }
    // Already a little slow, for learners.
    final rate = (slow ? 0.25 : 0.45) * pace;
    await _tts.setSpeechRate(rate);
    _followVoice(text, rate);
    await _tts.speak(text);
  }

  /// Keeps [speaking] in step with the device's voice. It starts when the
  /// sound does, so a device without a voice leaves Pompon's mouth still.
  void _followVoice(String text, double rate) {
    // Normal speed is 1 in browsers, but 0.5 on phones.
    final speed = kIsWeb ? rate : rate * 2;
    final time = Stopwatch();
    _tts
      ..setStartHandler(() {
        time.start();
        _speaking.value = SpokenLine(
          french: text,
          length: _voicePace.lengthOf(text, speed: speed),
        );
      })
      ..setProgressHandler((_, start, _, _) {
        _speaking.value = _speaking.value?.copyWith(letter: start);
      })
      ..setCompletionHandler(() {
        // Null when it was stopped halfway, which says nothing about its pace.
        if (_speaking.value != null) {
          _voicePace.learn(text, speed: speed, took: time.elapsed);
        }
        _speaking.value = null;
      })
      ..setCancelHandler(() => _speaking.value = null)
      ..setErrorHandler((_) => _speaking.value = null);
  }

  /// Setting the language alone isn't enough on some browsers: they keep the
  /// default (English) voice. So we pick a French voice by name, preferring
  /// the natural-sounding Google/Microsoft online voices.
  Future<void> _pickFrenchVoice() async {
    List<Map<String, String>> french = [];
    // Browsers load their voice list in the background; try a few times.
    for (var attempt = 0; attempt < 5 && french.isEmpty; attempt++) {
      final raw = await _tts.getVoices;
      if (raw is List) {
        french = raw
            .whereType<Map>()
            .map((v) => {
                  'name': '${v['name'] ?? ''}',
                  'locale': '${v['locale'] ?? ''}',
                })
            .where((v) => v['locale']!.toLowerCase().startsWith('fr'))
            .toList();
      }
      if (french.isEmpty) {
        await Future<void>.delayed(const Duration(milliseconds: 300));
      }
    }
    if (french.isEmpty) {
      debugPrint('No French voice found in this browser; using default.');
      return;
    }

    int score(Map<String, String> v) {
      final name = v['name']!.toLowerCase();
      var s = 0;
      if (v['locale']!.toLowerCase() == 'fr-fr') s += 4; // France over Canada etc.
      if (name.contains('google')) s += 3;
      if (name.contains('natural') || name.contains('online')) s += 2;
      return s;
    }

    french.sort((a, b) => score(b).compareTo(score(a)));
    final best = french.first;
    debugPrint('Using French voice: ${best['name']} (${best['locale']})');
    await _tts.setVoice(best);
  }

  Future<void> stop() async {
    await _player.stop();
    _speaking.value = null;
    await _tts.stop();
  }

  Future<void> dispose() async {
    await _player.dispose();
    await _tts.stop();
    _speaking.dispose();
  }
}
