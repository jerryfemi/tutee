// Gives a recording to every line of a level that Pompon says without one,
// so the app never uses the device's own voice.
//
//   dart run tool/voice/name_answers.dart a1
//
// These are mostly right answers. They are listed at the end of each unit file,
// under "answers". Run it after changing a unit, then record what is new:
//
//   dart run tool/voice/record_best.dart a1-u01 --missing

import 'dart:convert';
import 'dart:io';

import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/course/recordings.dart';

import 'lines_played.dart';
import 'spoken_line.dart';

void main(List<String> args) {
  final level = args.firstOrNull ?? 'a1';
  final files = [
    for (final file in Directory('assets/content/$level').listSync())
      if (file is File && file.path.contains('unit_')) file,
  ]..sort((a, b) => a.path.compareTo(b.path));
  final units = [for (final file in files) _read(file)];

  // Without the answers of last time, so that old ones go.
  final known = Recordings.inUnits([
    for (final unit in units) unit.copyWith(answers: const []),
  ]);
  final named = <String, String>{};
  for (final (i, file) in files.indexed) {
    final folder = 'assets/audio/${units[i].id.replaceFirst('-', '/')}';
    final taken = {
      for (final other in files)
        for (final line in spokenLinesIn(
          (jsonDecode(other.readAsStringSync()) as Map)..remove('answers'),
        ))
          line.path,
      ...named.values,
    };
    final answers = <RecordedLine>[];
    for (final (french, audio) in linesPlayedIn(units[i])) {
      if (audio != null ||
          known[french] != null ||
          Recordings(named)[french] != null) {
        continue;
      }
      var path = '$folder/${_fileName(french)}.mp3';
      for (var n = 2; taken.contains(path); n++) {
        path = '$folder/${_fileName(french)}_$n.mp3';
      }
      taken.add(path);
      named[french] = path;
      answers.add(RecordedLine(french: french, audio: path));
    }
    _write(file, answers);
    stdout.writeln('${units[i].id}: ${answers.length} answers');
  }
}

Unit _read(File file) =>
    Unit.fromJson(jsonDecode(file.readAsStringSync()) as Map<String, dynamic>);

/// Changes only the list of answers, so the rest keeps its layout.
void _write(File file, List<RecordedLine> answers) {
  final rest = file
      .readAsStringSync()
      .replaceFirst(RegExp(r',\n  "answers": \[.*?\n  \]', dotAll: true), '')
      .trimRight();
  final rows = [for (final line in answers) '    ${jsonEncode(line)}'];
  final list = rows.isEmpty
      ? ''
      : ',\n  "answers": [\n${rows.join(',\n')}\n  ]';
  file.writeAsStringSync(
    '${rest.substring(0, rest.length - 1).trimRight()}$list\n}\n',
  );
}

const _accents = {
  'à': 'a', 'â': 'a', 'ç': 'c', 'é': 'e', 'è': 'e', 'ê': 'e', 'ë': 'e', //
  'î': 'i', 'ï': 'i', 'ô': 'o', 'ù': 'u', 'û': 'u', 'ü': 'u', 'œ': 'oe',
};

/// "Ma sœur a trente ans." is ma_soeur_a_trente_ans.
String _fileName(String french) {
  var name = french
      .toLowerCase()
      .replaceAll(RegExp("['’]"), '')
      .replaceAllMapped(RegExp('[à-œ]'), (m) => _accents[m[0]] ?? m[0]!)
      .replaceAll(RegExp('[^a-z0-9]+'), '_')
      .replaceAll(RegExp(r'^_|_$'), '');
  if (name.length > 70) {
    name = name.substring(0, 70);
    name = name.substring(0, name.lastIndexOf('_'));
  }
  // Windows refuses these names.
  final reserved = RegExp(r'^(con|prn|aux|nul|com\d|lpt\d)$');
  return reserved.hasMatch(name) ? '${name}_' : name;
}
