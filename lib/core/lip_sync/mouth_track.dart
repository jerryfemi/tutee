import 'french_mouth.dart';
import 'mouth_sound.dart';
import 'mouth_timings.dart';
import 'visemes.dart';

/// Pompon's mouth during one line.
class MouthTrack {
  /// From the times the sounds were heard in his recording.
  MouthTrack.heard(List<MouthCue> cues)
    : _steps = [
        for (final cue in cues) (sound: cue.sound, at: cue.at),
      ];

  /// From the spelling, spread over the time it takes to say it.
  MouthTrack.guessed(String french, Duration length)
    : _steps = _spread(mouthShapesFor(french), length);

  /// In order. The last one stays.
  final List<({MouthSound sound, Duration at})> _steps;

  /// The shape of each step.
  late final List<String> _visemes = [
    for (var i = 0; i < _steps.length; i++)
      _steps[i].sound.viseme ?? _besideVowel(i),
  ];

  /// The shape at this moment. Closed before and after the line.
  String visemeAt(Duration time) {
    final step = _stepAt(time);
    return step < 0 ? Visemes.idle : _visemes[step];
  }

  /// A consonant made inside the mouth. The lips are already round for a round
  /// vowel after it (or before it, at the end of a word). Beside any other
  /// vowel they only narrow.
  String _besideVowel(int step) {
    final vowel = _vowelFrom(step, 1) ?? _vowelFrom(step, -1);
    return vowel == MouthSound.o || vowel == MouthSound.u
        ? vowel!.viseme!
        : Visemes.u;
  }

  /// The nearest vowel after [step] (or before it), without crossing a pause.
  MouthSound? _vowelFrom(int step, int direction) {
    for (var i = step; i >= 0 && i < _steps.length; i += direction) {
      final sound = _steps[i].sound;
      if (sound.kind == SoundKind.vowel) return sound;
      if (sound == MouthSound.pause) break;
    }
    return null;
  }

  /// The sound at this moment. A pause before and after the line.
  MouthSound soundAt(Duration time) {
    final step = _stepAt(time);
    return step < 0 ? MouthSound.pause : _steps[step].sound;
  }

  int _stepAt(Duration time) {
    var step = -1;
    while (step + 1 < _steps.length && _steps[step + 1].at <= time) {
      step++;
    }
    return step;
  }

  static double _beats(MouthSound sound) => switch (sound.kind) {
    SoundKind.vowel => 1.6,
    SoundKind.silence => 3,
    _ => 1,
  };

  static List<({MouthSound sound, Duration at})> _spread(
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
        ),
    ];
    return [
      ...steps,
      if (steps.isNotEmpty) (sound: MouthSound.pause, at: length),
    ];
  }
}
