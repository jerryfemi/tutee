import 'dart:io';
import 'dart:typed_data';

/// Cuts the silence at both ends but keeps a breath of it, so soft sounds
/// aren't clipped. Done twice, because ffmpeg only trims the start well.
const _trim =
    'silenceremove=start_periods=1:start_threshold=-50dB:start_silence=0.08';

/// Saves [wav] as an MP3 at [path]. Needs ffmpeg.
Future<void> saveMp3(Uint8List wav, String path) async {
  final file = File(path);
  await file.parent.create(recursive: true);
  final work = await Directory.systemTemp.createTemp('pompon-voice');
  try {
    final input = File('${work.path}/line.wav');
    final output = File('${work.path}/line.mp3');
    await input.writeAsBytes(wav);
    final result = await Process.run('ffmpeg', [
      '-loglevel', 'error', '-y',
      '-i', input.path,
      '-af', '$_trim,areverse,$_trim,areverse',
      '-codec:a', 'libmp3lame', '-b:a', '64k',
      output.path,
    ]);
    if (result.exitCode != 0) {
      throw ProcessException('ffmpeg', [path], '${result.stderr}');
    }
    // Only a finished file reaches the app's folder.
    await output.copy(path);
  } finally {
    await work.delete(recursive: true);
  }
}
