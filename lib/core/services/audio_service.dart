import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';

import '../lip_sync/mouth_timings.dart';
import '../lip_sync/spoken_line.dart';
import 'sound.dart';

/// Plays Pompon's recordings, and the learner's own.
///
/// A French line is a pre-generated MP3, from assets/audio/ or from where it was
/// downloaded. Without one there is silence: the app never uses the device's
/// own voice.
class AudioService {
  AudioService([AudioPlayer? player, MouthTimings? mouths, this.downloaded])
    : _player = player ?? AudioPlayer(),
      _mouths = mouths ?? MouthTimings(downloaded: downloaded);

  final AudioPlayer _player;
  final MouthTimings _mouths;

  /// Finds a recording that was downloaded. Null for one that came with the app.
  final Future<File?> Function(String asset)? downloaded;

  /// What is playing at this moment, for the play buttons. Set as soon as one
  /// is pressed. Null when it is quiet.
  ValueListenable<Sound?> get playing => _playing;
  final _playing = ValueNotifier<Sound?>(null);

  /// What Pompon is saying at this moment, for his mouth. Null when he is
  /// quiet, and while the learner's own recording plays.
  ValueListenable<SpokenLine?> get speaking => _speaking;
  final _speaking = ValueNotifier<SpokenLine?>(null);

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
    return turn;
  }

  /// Back to quiet, unless something else has started since.
  void _finish(int turn) {
    if (turn != _turn) return;
    _speaking.value = null;
    _playing.value = null;
  }

  Future<void> _playFrench(FrenchSound sound, int turn) async {
    final asset = sound.asset;
    if (asset == null) {
      debugPrint('No recording for "${sound.french}"');
      return _finish(turn);
    }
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
    _finish(turn);
  }

  Future<void> _playRecording(String path, int turn) async {
    if (turn != _turn) return;
    await _player.setSpeed(1);
    await (kIsWeb ? _player.setUrl(path) : _player.setFilePath(path));
    if (turn != _turn) return;
    await _player.play();
    _finish(turn);
  }

  Future<void> dispose() async {
    _finish(++_turn);
    await _player.dispose();
    _speaking.dispose();
    _playing.dispose();
  }
}
