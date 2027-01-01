// Gives a recording to every line of a level that Pompon says without one,
// so the app never uses the device's own voice.
//
//   dart run tool/voice/name_answers.dart a2
//
// Examples get theirs beside the word, as "exampleAudio". The rest are mostly
// right answers, listed at the end of each unit file under "answers". A line
// that an earlier unit already says isn't recorded twice. Run it after changing
// a unit, then record what is new:
//
//   dart run tool/voice/record_best.dart a2-u01 --missing

import 'dart:convert';
import 'dart:io';

import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/audio/audio_place.dart';
import 'package:tutee/domain/course/recordings.dart';

import 'lines_played.dart';
import 'spoken_line.dart';

void main(List<String> args) {
  final level = CefrLevel.values.byName(args.firstOrNull ?? 'a1');
  final files = _filesOf(level);
  // Without the answers of last time, so that old ones go.
  final units = [
    for (final file in files) _read(file).copyWith(answers: const []),
  ];
  final earlier = [
    for (final before in CefrLevel.values.take(level.index))
      for (final file in _filesOf(before)) _read(file),
  ];

  // Drills name their recording too, and the app can't look those up.
  final inDrills = [
    for (final file in files)
      spokenLinesIn(
        (jsonDecode(file.readAsStringSync()) as Map<String, dynamic>)
          ..remove('answers'),
      ),
  ];
  final taken = {
    for (final lines in inDrills)
      for (final line in lines) line.path,
  };
  final said = <String, String>{};
  for (final (i, file) in files.indexed) {
    // What is on the phone when the learner is here: the units up to this one,
    // or a whole level that comes with the app.
    final isInApp = AudioPlace.isInApp(AudioPlace.folderOf(units[i].id));
    Recordings known() => Recordings.inUnits([
      ...earlier,
      ...units.take(isInApp ? units.length : i + 1),
    ]);

    for (final line in inDrills[i]) {
      said[line.french] ??= line.path;
    }

    String pathFor(String french) {
      if (said[french] case final path?) return path;
      final folder = 'assets/audio/${units[i].id.replaceFirst('-', '/')}';
      var path = '$folder/${_fileName(french)}.mp3';
      for (var n = 2; !taken.add(path); n++) {
        path = '$folder/${_fileName(french)}_$n.mp3';
      }
      return said[french] = path;
    }

    final text = _nameExamples(
      file.readAsStringSync(),
      (french) => known()[french] ?? pathFor(french),
    );
    units[i] = _parse(text).copyWith(answers: const []);

    final answers = <RecordedLine>[];
    for (final (french, audio) in linesPlayedIn(units[i])) {
      if (audio != null || known()[french] != null) continue;
      answers.add(RecordedLine(french: french, audio: pathFor(french)));
      units[i] = units[i].copyWith(answers: answers);
    }
    file.writeAsStringSync(_withAnswers(text, answers));
    stdout.writeln('${units[i].id}: ${answers.length} answers');
  }
}

List<File> _filesOf(CefrLevel level) => [
  for (final file in Directory('assets/content/${level.name}').listSync())
    if (file is File && file.path.contains('unit_')) file,
]..sort((a, b) => a.path.compareTo(b.path));

Unit _read(File file) => _parse(file.readAsStringSync());

Unit _parse(String text) =>
    Unit.fromJson(jsonDecode(text) as Map<String, dynamic>);

/// Changes only the text around it, so the rest keeps its layout.
String _nameExamples(String text, String Function(String french) pathOf) {
  final named = <String, String>{};
  return text.replaceAllMapped(
    RegExp(
      r'("exampleFrench": ("(?:[^"\\]|\\.)*"),)(\s+)(?!\s|"exampleAudio")',
    ),
    (m) {
      final french = jsonDecode(m[2]!) as String;
      final path = named[french] ??= pathOf(french);
      return '${m[1]}${m[3]}"exampleAudio": "$path",${m[3]}';
    },
  );
}

/// Changes only the list of answers, so the rest keeps its layout.
String _withAnswers(String text, List<RecordedLine> answers) {
  final rest = text
      .replaceFirst(RegExp(r',\n  "answers": \[.*?\n  \]', dotAll: true), '')
      .trimRight();
  final rows = [for (final line in answers) '    ${jsonEncode(line)}'];
  final list = rows.isEmpty
      ? ''
      : ',\n  "answers": [\n${rows.join(',\n')}\n  ]';
  return '${rest.substring(0, rest.length - 1).trimRight()}$list\n}\n';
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
