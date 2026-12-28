/// Who Pompon sounds like, in one place.
///
/// After changing any of this, record everything again with `--again`, so that
/// he keeps one voice in the whole app.
abstract final class PomponVoice {
  /// "Concierge 2" in Google AI Studio: a young man from Paris.
  static const name = 'fr-fr-concierge-2';
  static const model = 'gemini-3.8-flash-tts';
  static const language = 'fr-FR';

  /// How he says a line. Never read aloud. Age, gender and accent belong to
  /// the voice, so Google advises leaving them out.
  static const style =
      'warm and playful, slow and very clear, for a beginner to repeat';
}
