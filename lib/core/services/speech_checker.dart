import '../../data/models/speech_check.dart';

/// Listens to a recording and says how clear each word was.
///
/// The real one runs through our backend, which holds the key (step 5.4).
abstract interface class SpeechChecker {
  /// [recording] is what RecordingService.stop returned, and [french] what the
  /// learner was asked to say. Null when it couldn't be checked, such as
  /// offline: the learner then compares the two by ear.
  Future<SpeechCheck?> check({
    required String recording,
    required String french,
  });
}
