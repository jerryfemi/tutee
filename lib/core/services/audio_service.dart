import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';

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
        await _player.setAsset(assetPath);
        await _player.setSpeed((slow ? 0.7 : 1) * pace);
        await _player.play();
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
    await _tts.setSpeechRate((slow ? 0.25 : 0.45) * pace);
    await _tts.speak(text);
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
    await _tts.stop();
  }

  Future<void> dispose() async {
    await _player.dispose();
    await _tts.stop();
  }
}
