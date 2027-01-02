// Finds when each sound is heard in Pompon's recordings, for his lip-sync.
//
//   dart run tool/voice/time_mouths.dart          new and replaced recordings
//   dart run tool/voice/time_mouths.dart --all    every recording again
//
// Run it after replacing recordings by hand. record_lines.dart does it for the
// lines it records. A French speech model finds each sound (see
// hear_phones.py), so it works for any voice. It costs nothing.
//
// Needs ffmpeg and uv.

import 'dart:convert';
import 'dart:io';

import 'package:tutee/core/services/app_lines.dart';

import 'mouth_file.dart';
import 'spoken_line.dart';

Future<void> main(List<String> args) async {
  final lines = everyLine();
  await saveMouths(lines, again: args.contains('--all'));
  final timed = lines.where((line) => File(line.path).existsSync()).length;
  stdout.writeln('$timed recordings have mouth times');
}

/// All lines of the written units, and those outside the lessons.
List<SpokenLine> everyLine() => [
  for (final line in AppLines.all)
    SpokenLine(french: line.french, path: line.audio),
  for (final file in Directory('assets/content').listSync(recursive: true))
    if (file is File && file.path.contains('unit_'))
      ...spokenLinesIn(jsonDecode(file.readAsStringSync())),
];
