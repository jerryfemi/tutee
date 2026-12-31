import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';

import '../../app/theme.dart';
import '../lip_sync/mouth_timings.dart';
import '../lip_sync/spoken_line.dart';
import '../lip_sync/voice_pace.dart';
import 'sound.dart';

/// Plays French pronunciation, and the learner's own recordings.
///
/// 1. If the item has a pre-generated MP3, play that (best quality, same voice
///    as the AI tutor): from assets/audio/, or from where it was downloaded.
/// 2. Otherwise fall back to the browser's built-in French text-to-speech,
///    so every word has sound even before its MP3 exists.
class AudioService {
  AudioService([
    AudioPlayer? player,
    FlutterTts? tts,
    MouthTimings? mouths,
    this.downloaded,
  ]) : _player = player ?? AudioPlayer(),
       _tts = tts ?? FlutterTts(),
       _mouths = mouths ?? MouthTimings(downloaded: downloaded);

  final AudioPlayer _player;
  final FlutterTts _tts;
  final MouthTimings _mouths;

  /// Finds a recording that was downloaded. Null for one that came with the app.
  final Future<File?> Function(String asset)? downloaded;
  bool _ttsReady = false;

  /// What is playing at this moment, for the play buttons. Set as soon as one
  /// is pressed. Null when it is quiet.
  ValueListenable<Sound?> get playing => _playing;
  final _playing = ValueNotifier<Sound?>(null);

  /// What Pompon is saying at this moment, for his mouth. Null when he is
  /// quiet, and while the learner's own recording plays.
  ValueListenable<SpokenLine?> get speaking => _speaking;
  final _speaking = ValueNotifier<SpokenLine?>(null);
  final _voicePace = VoicePace();

  /// Counts every play and stop. One that is no longer the latest gives up.
  int _turn = 0;

  /// The learner's choice of speed: 1 is Pompon's usual one.
  double pace = 1;

  /// Plays [sound] instead of whatever was playing.
  Future<void> play(Sound sound) async {
    final turn = await _switchTo(sound);
    try {
      switch (sound) {
        case FrenchSound():
          await _playFrench(sound, turn);
        case RecordedSound(:final path):
          await _playRecording(path, turn);
      }
    } catch (e) {
      debugPrint('Could not play $sound: $e');
      _finish(turn);
    }
  }

  Future<void> stop() => _switchTo(null);

  /// Silences the last sound and makes [sound] the current one.
  Future<int> _switchTo(Sound? sound) async {
    final turn = ++_turn;
    // Screens call this while they build, when buttons can't change yet.
    await null;
    if (turn == _turn) {
      _speaking.value = null;
      _playing.value = sound;
    }
    await _player.stop();
    await _tts.stop();
    return turn;
  }

  /// Back to quiet, unless something else has started since.
  void _finish(int turn) {
    if (turn != _turn) return;
    _speaking.value = null;
    _playing.value = null;
  }

  Future<void> _playFrench(FrenchSound sound, int turn) async {
    if (sound.asset case final asset?) {
      try {
        final speed = (sound.slow ? 0.7 : 1) * pace; // at the same pitch
        if (turn != _turn) return;
        final file = await downloaded?.call(asset);
        if (turn != _turn) return;
        final length = file == null
            ? await _player.setAsset(asset)
            : await _player.setFilePath(file.path);
        await _player.setSpeed(speed);
        final mouth = await _mouths.of(asset);
        if (turn != _turn) return;
        // In the time of the recording, whatever the speed.
        _speaking.value = SpokenLine(
          french: sound.french,
          length: length ?? Duration.zero,
          mouth: mouth,
          position: () => _player.position,
        );
        await _player.play(); // until it ends or is stopped
        return _finish(turn);
      } catch (e) {
        debugPrint('Audio asset missing or failed ($asset): $e');
      }
    }
    await _speak(sound, turn);
  }

  Future<void> _playRecording(String path, int turn) async {
    if (turn != _turn) return;
    await _player.setSpeed(1);
    await (kIsWeb ? _player.setUrl(path) : _player.setFilePath(path));
    if (turn != _turn) return;
    await _player.play();
    _finish(turn);
  }

  Future<void> _speak(FrenchSound sound, int turn) async {
    if (!_ttsReady) {
      await _tts.setLanguage('fr-FR');
      await _pickFrenchVoice();
      _ttsReady = true;
    }
    // Already a little slow, for learners.
    final rate = (sound.slow ? 0.25 : 0.45) * pace;
    await _tts.setSpeechRate(rate);
    if (turn != _turn) return;
    _followVoice(sound, rate, turn);
    await _tts.speak(sound.french);
  }

  /// Keeps [speaking] and [playing] in step with the device's voice. His mouth
  /// starts when the sound does, so a device without a voice leaves it still.
  void _followVoice(FrenchSound sound, double rate, int turn) {
    final text = sound.french;
    // Normal speed is 1 in browsers, but 0.5 on phones.
    final speed = kIsWeb ? rate : rate * 2;
    final time = Stopwatch();
    // Some devices have no voice and never say so.
    final silence = Timer(AppMotion.voiceStart, () => _finish(turn));

    // The voice reports the end of the last line late, sometimes after this
    // one was asked for. Until this one is heard, an end isn't its own.
    void end() {
      if (time.isRunning) _finish(turn);
    }

    _tts
      ..setStartHandler(() {
        silence.cancel();
        if (turn != _turn) return;
        time.start();
        _playing.value = sound;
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
        if (time.isRunning && _speaking.value != null) {
          _voicePace.learn(text, speed: speed, took: time.elapsed);
        }
        end();
      })
      ..setCancelHandler(end)
      ..setErrorHandler((_) => end());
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

  Future<void> dispose() async {
    _finish(++_turn);
    await _player.dispose();
    await _tts.stop();
    _speaking.dispose();
    _playing.dispose();
  }
}
