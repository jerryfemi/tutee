// Records Pompon's lines for a lesson, with Gemini.
//
//   GEMINI_API_KEY=... dart run tool/voice/record_lines.dart a1-u01-l1
//
// Lines that already have a file are skipped, so it can be run again after
// adding lines, or when Google's daily limit stopped it. The free tier takes
// 3 lines a minute, so it waits in between.
//
//   --again         record every line again, after changing PomponVoice
//   --voice=<id>    try another voice, such as en-us-fola
//   --out=<folder>  save there instead of in the app, to compare voices
//
// Needs ffmpeg. Never write the key in a file in this repository.

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'gemini_voice.dart';
import 'pompon_voice.dart';
import 'save_mp3.dart';
import 'spoken_line.dart';

Future<void> main(List<String> args) async {
  final lessonId = args.where((a) => !a.startsWith('--')).firstOrNull;
  final apiKey = Platform.environment['GEMINI_API_KEY'] ?? '';
  final voice = _option(args, 'voice') ?? PomponVoice.name;
  final out = _option(args, 'out');
  if (lessonId == null) return _stop('Which lesson? For example a1-u01-l1');
  if (apiKey.isEmpty) return _stop('GEMINI_API_KEY is not set');
  if (voice != PomponVoice.name && out == null) {
    return _stop('Add --out=<folder>, so the app keeps one voice');
  }

  final lines = [
    for (final line in spokenLinesIn(_lesson(lessonId)))
      SpokenLine(french: line.french, path: _pathIn(out, line.path)),
  ];
  final waiting = args.contains('--again')
      ? lines
      : lines.where((line) => !File(line.path).existsSync()).toList();
  stdout.writeln('${waiting.length} of ${lines.length} lines to record');

  final gemini = GeminiVoice(
    apiKey: apiKey,
    model: PomponVoice.model,
    voice: voice,
    language: PomponVoice.language,
    style: PomponVoice.style,
  );
  try {
    for (final line in waiting) {
      await saveMp3(await _say(gemini, line.french), line.path);
      stdout.writeln('${line.french}  ->  ${line.path}');
    }
  } on GeminiException catch (e) {
    _stop(e.outOfRequests ? 'No requests left. Run it again later.\n$e' : '$e');
  } finally {
    gemini.close();
  }
}

/// Longer than this is the daily limit, not the one per minute.
const _longestWait = Duration(minutes: 2);

/// Waits and tries once more when Google asks for a short break.
Future<Uint8List> _say(GeminiVoice gemini, String french) async {
  try {
    return await gemini.say(french);
  } on GeminiException catch (e) {
    final wait = e.retryIn;
    if (!e.outOfRequests || wait == null || wait > _longestWait) rethrow;
    stdout.writeln('Waiting ${wait.inSeconds} s for Google');
    await Future<void>.delayed(wait);
    return gemini.say(french);
  }
}

String? _option(List<String> args, String name) => args
    .where((a) => a.startsWith('--$name='))
    .firstOrNull
    ?.substring(name.length + 3);

String _pathIn(String? folder, String path) =>
    folder == null ? path : '$folder/${path.split('/').last}';

/// The lesson `a1-u01-l1` is in assets/content/a1/unit_01.json.
Object? _lesson(String id) {
  final [level, unit, _] = id.split('-');
  final file = File('assets/content/$level/unit_${unit.substring(1)}.json');
  final json = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  return (json['lessons'] as List).firstWhere((lesson) => lesson['id'] == id);
}

void _stop(String message) {
  stderr.writeln(message);
  exitCode = 1;
}
