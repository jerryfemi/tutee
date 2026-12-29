/// Who Pompon sounds like in the lessons, in one place.
///
/// After changing any of this, record everything again with `--again`, so that
/// he keeps one voice in the whole app.
///
/// Kyutai TTS is free to use in an app when Kyutai is credited, which
/// lib/features/settings/credits_sheet.dart does.
/// https://huggingface.co/kyutai/tts-1.6b-en_fr
abstract final class PomponVoice {
  static const model = 'kyutai/tts-1.6b-en_fr';

  /// "Fabieng", a man recorded by Kyutai, a French lab, and free for any use.
  /// More voices, each with its licence: https://huggingface.co/kyutai/tts-voices
  static const name = 'unmute-prod-website/fabieng-enhanced-v2.wav';

  /// How freely he speaks. Kyutai uses 0.6; higher is livelier, but above 1
  /// words start to go wrong.
  static const expression = 0.8;
}
