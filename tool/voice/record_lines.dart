// Records Pompon's lines for a lesson, on this computer and for free.
//
//   dart run tool/voice/record_lines.dart a1-u01-l1
//
// Lines that already have a file are skipped, so it can be run again after
// adding lines.
//
//   app             instead of a lesson: the lines in AppLines
//   --again         record every line again, after changing PomponVoice
//   --take=<n>      say it another way, 2 or more. To replace one bad clip,
//                   delete its file and use this
//   --voice=<name>  try another voice from huggingface.co/kyutai/tts-voices
//   --out=<folder>  save there instead of in the app, to compare voices
//
// It also times Pompon's mouth for the new recordings (see time_mouths.dart).
//
// Needs ffmpeg, uv and about 10 GB of memory. The first run downloads the
// voice. A lesson takes about a minute without a graphics card.

import 'dart:convert';
import 'dart:io';

import 'package:tutee/core/services/app_lines.dart';

import 'kyutai_voice.dart';
import 'mouth_file.dart';
import 'pompon_voice.dart';
import 'save_mp3.dart';
import 'spoken_line.dart';

Future<void> main(List<String> args) async {
  final lessonId = args.where((a) => !a.startsWith('--')).firstOrNull;
  final voice = _option(args, 'voice') ?? PomponVoice.name;
  final take = int.tryParse(_option(args, 'take') ?? '1');
  final out = _option(args, 'out');
  if (lessonId == null) {
    return _stop('Which lesson? For example a1-u01-l1, or app');
  }
  if (take == null) return _stop('--take is a number, such as 2');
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
  if (waiting.isEmpty) return;

  final spoken = await sayLines(
    [for (final line in waiting) line.french],
    voice: voice,
    take: take,
  );
  for (final (i, line) in waiting.indexed) {
    await saveMp3(spoken[i], line.path);
    stdout.writeln('${line.french}  ->  ${line.path}');
  }
  if (out == null) await saveMouths(waiting);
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
