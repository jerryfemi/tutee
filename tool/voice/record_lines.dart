// Records Pompon's lines for a lesson, with Gemini.
//
//   GEMINI_API_KEY=... dart run tool/voice/record_lines.dart a1-u01-l1
//
// Lines that already have a file are skipped, so it can be run again after
// adding lines, or when Google's daily limit stopped it. The free tier takes
// 3 recordings a minute and 10 a day, so short lines share one recording,
// which is cut at the pauses.
//
//   app             instead of a lesson: the lines in AppLines
//   --again         record every line again, after changing PomponVoice
//   --voice=<id>    try another voice, such as puck
//   --one-by-one    a recording for each line, if the cut ones sound wrong
//   --out=<folder>  save there instead of in the app, to compare voices
//
// It also times Pompon's mouth for the new recordings (see time_mouths.dart).
//
// Needs ffmpeg. Never write the key in a file in this repository.

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:tutee/core/services/app_lines.dart';

import 'gemini_voice.dart';
import 'line_groups.dart';
import 'mouth_file.dart';
import 'pompon_voice.dart';
import 'save_mp3.dart';
import 'split_lines.dart';
import 'spoken_line.dart';

Future<void> main(List<String> args) async {
  final lessonId = args.where((a) => !a.startsWith('--')).firstOrNull;
  final apiKey = Platform.environment['GEMINI_API_KEY'] ?? '';
  final voice = _option(args, 'voice') ?? PomponVoice.name;
  final out = _option(args, 'out');
  if (lessonId == null) return _stop('Which lesson? For example a1-u01-l1, or app');
  if (apiKey.isEmpty) return _stop('GEMINI_API_KEY is not set');
  if (voice != PomponVoice.name && out == null) {
    return _stop('Add --out=<folder>, so the app keeps one voice');
  }

  final lines = [
    for (final line in _linesOf(lessonId))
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
    final groups = args.contains('--one-by-one')
        ? [
            for (final line in waiting) [line],
          ]
        : groupLines(waiting);
    for (final group in groups) {
      await _record(gemini, group);
    }
  } on GeminiException catch (e) {
    _stop(e.outOfRequests ? 'No requests left. Run it again later.\n$e' : '$e');
  } finally {
    gemini.close();
    if (out == null) await saveMouths(waiting);
  }
}

/// Records [lines] together, then cuts them apart.
Future<void> _record(GeminiVoice gemini, List<SpokenLine> lines) async {
  final wav = await _say(
    gemini,
    lines.map((line) => line.french).join('\n$longPause\n'),
  );
  final parts = lines.length == 1 ? [wav] : splitAtPauses(wav, lines.length);
  if (parts == null) {
    return _stop(
      'No clear pauses in "${lines.first.french}" and the lines after it. '
      'Run it again with --one-by-one.',
    );
  }
  for (final (i, line) in lines.indexed) {
    await saveMp3(parts[i], line.path);
    stdout.writeln('${line.french}  ->  ${line.path}');
  }
}

/// Longer than this is the daily limit, not the one per minute.
const _longestWait = Duration(minutes: 2);

/// Waits and tries once more when Google asks for a short break.
Future<Uint8List> _say(GeminiVoice gemini, String text) async {
  try {
    return await gemini.say(text);
  } on GeminiException catch (e) {
    final wait = e.retryIn;
    if (!e.outOfRequests || wait == null || wait > _longestWait) rethrow;
    stdout.writeln('Waiting ${wait.inSeconds} s for Google');
    await Future<void>.delayed(wait);
    return gemini.say(text);
  }
}

String? _option(List<String> args, String name) => args
    .where((a) => a.startsWith('--$name='))
    .firstOrNull
    ?.substring(name.length + 3);

String _pathIn(String? folder, String path) =>
    folder == null ? path : '$folder/${path.split('/').last}';

/// The lines of a lesson, or with `app` the ones outside the lessons.
List<SpokenLine> _linesOf(String id) => id == 'app'
    ? [
        for (final line in AppLines.all)
          SpokenLine(french: line.french, path: line.audio),
      ]
    : spokenLinesIn(_lesson(id));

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
