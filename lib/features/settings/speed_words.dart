import '../../data/models/models.dart';

extension SpeedWords on SpeakingSpeed {
  String get title => switch (this) {
    SpeakingSpeed.slow => 'Slow',
    SpeakingSpeed.normal => 'Normal',
    SpeakingSpeed.fast => 'Fast',
  };

  String get note => switch (this) {
    SpeakingSpeed.slow => 'Every sound',
    SpeakingSpeed.normal => 'For learning',
    SpeakingSpeed.fast => 'Like a chat',
  };
}
