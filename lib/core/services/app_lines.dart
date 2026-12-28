/// Lines Pompon says outside the lessons.
///
/// `tool/voice/record_lines.dart app` records them, so this file can't use
/// anything from Flutter.
abstract final class AppLines {
  /// Heard when choosing how fast he speaks.
  static const speedSample = (
    french: 'Bonjour ! Comment ça va ?',
    audio: 'assets/audio/app/speed_sample.mp3',
  );

  static const all = [speedSample];
}
