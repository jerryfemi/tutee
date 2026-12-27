import 'french_mouth.dart';
import 'mouth_track.dart';

/// Guesses how long the device's voice needs for a line. Voices differ, so it
/// learns from every line that was said to the end.
class VoicePace {
  /// One beat at the normal speed of most voices.
  static const _normalBeat = Duration(milliseconds: 60);

  final Map<double, Duration> _learned = {};

  /// [speed] is 1 for a voice's normal speed.
  Duration lengthOf(String french, {required double speed}) =>
      (_learned[speed] ?? _normalBeat * (1 / speed)) * _beats(french);

  void learn(String french, {required double speed, required Duration took}) {
    final beats = _beats(french);
    if (beats > 0) _learned[speed] = took * (1 / beats);
  }

  double _beats(String french) => MouthTrack.beatsIn(mouthShapesFor(french));
}
