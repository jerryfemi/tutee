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

  /// A French man who reads audiobooks, from the CML-TTS dataset. Chosen by ear
  /// on 2026-12-31 because he is livelier than "Fabieng", the voice before him.
  /// More voices, each with its licence: https://huggingface.co/kyutai/tts-voices
  static const name = 'cml-tts/fr/1770_1028_000036-0002_enhanced.wav';

  /// How freely he speaks. Kyutai uses 0.6; higher is livelier, but above 1
  /// words start to go wrong.
  static const expression = 0.9;

  /// How high he may speak, in Hz, lowest and highest. The model says a line
  /// differently each time, sometimes much lower. The higher takes sound
  /// happier, but Oyindamola compared them and preferred the first, deeper
  /// takes, so only a take that is far off is tried again.
  static const pitch = [120, 255];
}
