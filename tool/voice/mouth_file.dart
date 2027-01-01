import 'dart:convert';
import 'dart:io';

import 'package:tutee/core/lip_sync/mouth_sound.dart';
import 'package:tutee/core/services/clip_version.dart';

import 'hear_line.dart';
import 'match_sounds.dart';
import 'spoken_line.dart';

/// The same name as MouthTimings.fileName, which needs Flutter.
const mouthFileName = 'mouths.json';

/// Listens to the recordings of [lines] and saves when each sound is heard, in
/// a file beside them. Lines without a recording are left out.
Future<void> saveMouths(Iterable<SpokenLine> lines) async {
  final folders = <String, Map<String, Object?>>{};
  for (final line in lines) {
    final recording = File(line.path);
    if (!recording.existsSync()) continue;
    final folder = recording.parent.path;
    final timed = folders[folder] ??= _read(folder);
    final moments = await hearLine(line.path);
    final sounds = matchSounds(line.french, moments);
    timed[recording.uri.pathSegments.last] = {
      // Shows when a recording was replaced but not timed again.
      'bytes': recording.lengthSync(),
      'sounds': [
        for (final heard in sounds)
          [heard.sound.name, heard.start * momentMs],
        if (sounds.last.sound != MouthSound.pause)
          [MouthSound.pause.name, moments.length * momentMs],
      ],
    };
  }
  folders.forEach(_write);
}

Map<String, Object?> _read(String folder) {
  final file = File('$folder/$mouthFileName');
  if (!file.existsSync()) return {};
  return jsonDecode(file.readAsStringSync()) as Map<String, Object?>;
}

/// One line for each recording, in alphabetical order, to keep changes small.
void _write(String folder, Map<String, Object?> timed) {
  final names = timed.keys.where((n) => File('$folder/$n').existsSync()).toList()
    ..sort();
  final rows = [
    for (final name in names)
      '  ${jsonEncode(name)}: '
          '${jsonEncode(_versioned('$folder/$name', timed[name]! as Map))}',
  ];
  File('$folder/$mouthFileName').writeAsStringSync('{\n${rows.join(',\n')}\n}\n');
}

/// The line of a recording, with the version of the file as it is now.
Map<String, Object?> _versioned(String recording, Map timed) {
  final bytes = File(recording).readAsBytesSync();
  return {
    'bytes': bytes.length,
    'version': clipVersion(bytes),
    'sounds': timed['sounds'],
  };
}
