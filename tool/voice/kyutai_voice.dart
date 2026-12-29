import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'pompon_voice.dart';

/// [french] as Pompon should say it. The voice model takes its energy from
/// the punctuation: without an exclamation mark he sounds bored. A very short
/// word is the exception, because shouting it breaks it: "Tu !" became "tchut".
String withEnergy(String french) {
  final line = french.trim();
  if (RegExp(r'[?!…]$').hasMatch(line)) return line;
  final words = line.replaceFirst(RegExp(r'\.$'), '');
  return words.length < 5 ? '$words.' : '$words !';
}

/// Says [lines] with Kyutai TTS on this computer, each as a WAV file.
///
/// Needs uv, which installs what kyutai_voice.py uses: https://docs.astral.sh/uv
///
/// The same [take] of the same lines always sounds the same.
Future<List<Uint8List>> sayLines(
  List<String> lines, {
  required String voice,
  required int take,
}) async {
  final work = await Directory.systemTemp.createTemp('pompon-voice');
  try {
    final python = await Process.start('uv', [
      'run', '--script', //
      File.fromUri(Platform.script.resolve('kyutai_voice.py')).path,
    ]);
    python.stdin.write(
      jsonEncode({
        'model': PomponVoice.model,
        'voice': voice,
        'take': take,
        'expression': PomponVoice.expression,
        'lines': lines.map(withEnergy).toList(),
        'out': work.path,
      }),
    );
    await python.stdin.close();
    await Future.wait([
      stdout.addStream(python.stdout),
      stderr.addStream(python.stderr),
    ]);
    final code = await python.exitCode;
    if (code != 0) {
      throw ProcessException('uv', ['kyutai_voice.py'], 'No recordings', code);
    }
    return [
      for (final i in Iterable<int>.generate(lines.length))
        await File('${work.path}/$i.wav').readAsBytes(),
    ];
  } finally {
    await work.delete(recursive: true);
  }
}
