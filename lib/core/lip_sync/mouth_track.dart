import 'french_mouth.dart';
import 'mouth_sound.dart';
import 'mouth_timings.dart';

/// Pompon's mouth during one line.
class MouthTrack {
  /// From the times the sounds were heard in his recording.
  MouthTrack.heard(List<MouthCue> cues)
    : _steps = [
        for (final cue in cues) (sound: cue.sound, at: cue.at, wordStart: 0),
      ];

  /// From the spelling, spread over the time it takes to say it.
  MouthTrack.guessed(String french, Duration length)
    : _steps = _spread(mouthShapesFor(french), length);

  /// In order. The last one stays.
  final List<({MouthSound sound, Duration at, int wordStart})> _steps;

  /// The mouth at this moment. Closed before and after the line.
  MouthSound soundAt(Duration time) {
    var sound = MouthSound.pause;
    for (final step in _steps) {
      if (step.at > time) break;
      sound = step.sound;
    }
    return sound;
  }

  /// When the word that begins at this letter is said.
  Duration startOf(int letter) {
    for (final step in _steps) {
      if (step.wordStart >= letter) return step.at;
    }
    return _steps.lastOrNull?.at ?? Duration.zero;
  }

  /// How long a line is, in beats. A consonant is one beat.
  static double beatsIn(String french) =>
      mouthShapesFor(french).fold(0, (sum, shape) => sum + _beats(shape.sound));

  static double _beats(MouthSound sound) => switch (sound.kind) {
    SoundKind.vowel => 1.6,
    SoundKind.silence => 3,
    _ => 1,
  };

  static List<({MouthSound sound, Duration at, int wordStart})> _spread(
    List<MouthShape> shapes,
    Duration length,
  ) {
    final all = shapes.fold(0.0, (sum, shape) => sum + _beats(shape.sound));
    var before = 0.0;
    final steps = [
      for (final shape in shapes)
        (
          sound: shape.sound,
          at: length * ((before += _beats(shape.sound)) / all) -
              length * (_beats(shape.sound) / all),
          wordStart: shape.wordStart,
        ),
    ];
    return [
      ...steps,
      if (steps.isNotEmpty)
        (sound: MouthSound.pause, at: length, wordStart: 1 << 30),
    ];
  }
}
