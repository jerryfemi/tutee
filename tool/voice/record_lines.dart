// Records Pompon's lines for a lesson, with Gemini.
//
//   GEMINI_API_KEY=... dart run tool/voice/record_lines.dart a1-u01-l1
//
// Lines that already have a file are skipped, so it can be run again after
// adding lines, or when Google's daily limit stopped it.
//
//   --again         record every line again, after changing PomponVoice
//   --voice=Fola    try another voice
//   --out=<folder>  save there instead of in the app, to compare voices
//
// Needs ffmpeg. Never write the key in a file in this repository.

import 'dart:convert';
import 'dart:io';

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
      await saveMp3(await gemini.say(line.french), line.path);
      stdout.writeln('${line.french}  ->  ${line.path}');
    }
  } on GeminiException catch (e) {
    _stop(e.outOfRequests ? 'No requests left. Run it again later.\n$e' : '$e');
  } finally {
    gemini.close();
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
