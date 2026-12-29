import 'dart:io';
import 'dart:typed_data';

/// Cuts the silence at both ends but keeps a breath of it, so soft sounds
/// aren't clipped. Done twice, because ffmpeg only trims the start well.
const _trim =
    'silenceremove=start_periods=1:start_threshold=-50dB:start_silence=0.08';

/// How loud the loudest moment of every line is, in dB below the most a file
/// can hold. Google's recordings differ, and a quiet "Tu" is easy to miss.
const _peak = -3.0;

/// Saves [wav] as an MP3 at [path]. Needs ffmpeg.
Future<void> saveMp3(Uint8List wav, String path) async {
  final file = File(path);
  await file.parent.create(recursive: true);
  final work = await Directory.systemTemp.createTemp('pompon-voice');
  try {
    final input = File('${work.path}/line.wav');
    final output = File('${work.path}/line.mp3');
    await input.writeAsBytes(wav);
    const trimmed = '$_trim,areverse,$_trim,areverse';
    final gain = _peak - await _loudest(input.path, trimmed);
    await _ffmpeg([
      '-i', input.path, //
      '-af', '$trimmed,volume=${gain}dB',
      '-codec:a', 'libmp3lame', '-b:a', '48k',
      output.path,
    ]);
    // Only a finished file reaches the app's folder.
    await output.copy(path);
  } finally {
    await work.delete(recursive: true);
  }
}

/// The loudest moment of [path] after [filter], in dB.
Future<double> _loudest(String path, String filter) async {
  final report = await _ffmpeg([
    '-i', path, //
    '-af', '$filter,volumedetect',
    '-f', 'null', '-',
  ]);
  final found = RegExp(r'max_volume: (-?[\d.]+) dB').firstMatch(report)?[1];
  if (found == null) throw const FormatException('A silent recording');
  return double.parse(found);
}

/// Runs ffmpeg and returns what it reports.
Future<String> _ffmpeg(List<String> args) async {
  final result = await Process.run('ffmpeg', ['-hide_banner', '-y', ...args]);
  final report = '${result.stderr}';
  if (result.exitCode != 0) throw ProcessException('ffmpeg', args, report);
  return report;
}
