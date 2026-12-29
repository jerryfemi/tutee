// Finds when each sound is heard in Pompon's recordings, for his lip-sync.
//
//   dart run tool/voice/time_mouths.dart
//
// Run it after replacing recordings by hand, or after changing how a spelling
// is said in lib/core/lip_sync/french_mouth.dart. record_lines.dart does it
// for the lines it records. It works for any voice, offline, in a few seconds.
//
// Needs ffmpeg.

import 'dart:convert';
import 'dart:io';

import 'package:tutee/core/services/app_lines.dart';

import 'mouth_file.dart';
import 'spoken_line.dart';

Future<void> main() async {
  final lines = everyLine();
  await saveMouths(lines);
  final timed = lines.where((line) => File(line.path).existsSync()).length;
  stdout.writeln('Timed $timed recordings');
}

/// All lines of the written units, and those outside the lessons.
List<SpokenLine> everyLine() => [
  for (final line in AppLines.all)
    SpokenLine(french: line.french, path: line.audio),
  for (final file in Directory('assets/content').listSync(recursive: true))
    if (file is File && file.path.contains('unit_'))
      ...spokenLinesIn(jsonDecode(file.readAsStringSync())),
];
