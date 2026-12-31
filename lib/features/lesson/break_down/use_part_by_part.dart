import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../app/theme.dart';
import '../../../core/services/audio_service.dart';
import '../../../core/services/sound.dart';

/// Plays sounds one after the other, with a short pause between them. Playing
/// or stopping anything else ends the row.
class PartByPart {
  PartByPart(this._audio, this.sounds) {
    _audio.playing.addListener(_onChange);
  }

  final AudioService _audio;
  final List<Sound> sounds;

  /// Which of [sounds] is on or comes next. Null when no row is going.
  ValueListenable<int?> get at => _at;
  final _at = ValueNotifier<int?>(null);

  /// Whether the sound at [at] has started. Until then, quiet isn't its end.
  bool _heard = false;
  Timer? _pause;

  void start() => _play(0);

  void stop() {
    _end();
    _audio.stop();
  }

  /// Plays only [sound], and ends the row.
  void playOnly(Sound sound) {
    _end();
    _audio.play(sound);
  }

  void _play(int i) {
    _pause?.cancel();
    _heard = _audio.playing.value == sounds[i];
    _at.value = i;
    _audio.play(sounds[i]);
  }

  void _end() {
    _pause?.cancel();
    _at.value = null;
  }

  void _onChange() {
    final i = _at.value;
    if (i == null) return;
    final now = _audio.playing.value;
    if (now == sounds[i]) {
      _heard = true;
    } else if (now != null) {
      // What was on before, or a button the learner pressed.
      if (_heard) _end();
    } else if (_heard) {
      if (i + 1 == sounds.length) return _end();
      _pause = Timer(AppMotion.betweenParts, () => _play(i + 1));
    }
  }

  void dispose() {
    _pause?.cancel();
    _audio.playing.removeListener(_onChange);
    _at.dispose();
  }
}

/// A [PartByPart] that starts by itself and ends with the screen.
PartByPart usePartByPart(AudioService audio, List<Sound> sounds) {
  final row = useMemoized(() => PartByPart(audio, sounds), [audio]);
  useEffect(() {
    row.start();
    return () {
      row.dispose();
      audio.stop();
    };
  }, [row]);
  useListenable(row.at);
  return row;
}
