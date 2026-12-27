import '../../data/models/models.dart';

extension SpeedWords on SpeakingSpeed {
  String get title => switch (this) {
    SpeakingSpeed.slow => 'Slow',
    SpeakingSpeed.normal => 'Normal',
    SpeakingSpeed.natural => 'Natural',
  };

  String get note => switch (this) {
    SpeakingSpeed.slow => 'Every sound',
    SpeakingSpeed.normal => 'For learning',
    SpeakingSpeed.natural => 'Like a chat',
  };
}
