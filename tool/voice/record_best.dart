// Records lines several times over and keeps the best take of each.
//
//   dart run tool/voice/record_best.dart a1-u01
//
// Takes a unit, a lesson (a1-u01-l1) or `app`. Every line is recorded again,
// also those that have a file, unless one of these is given:
//
//   --missing       only the lines without a file
//   --no-mouths     leaves Pompon's mouth times for time_mouths.dart
//   --only=<names>  only these files, such as --only=tu.mp3,merci.mp3
//   --rounds=<n>    how often a line may be tried, 4 when left out
//   --seed=<n>      other takes than last time, for lines that went wrong
//   --part=<n>/<m>  only one part of the lines, to share them over computers
//
// At the end it lists the lines that still have something wrong, for a person
// or Claude to look at. GitHub runs this for a whole level, see
// .github/workflows/record_voice.yml. It needs ffmpeg, uv and 12 GB of memory,
// and takes an hour or more for each unit.

import 'dart:convert';
import 'dart:io';

import 'lines_of.dart';
import 'mouth_file.dart';
import 'pompon_voice.dart';
import 'save_mp3.dart';

Future<void> main(List<String> args) async {
  final id = args.where((a) => !a.startsWith('--')).firstOrNull;
  if (id == null) {
    stderr.writeln('Which unit? For example a1-u01');
    exitCode = 1;
    return;
  }
  String? option(String name) => args
      .where((a) => a.startsWith('--$name='))
      .firstOrNull
      ?.substring(name.length + 3);
  final only = option('only')?.split(',');
  final [part, parts] = [
    for (final n in (option('part') ?? '1/1').split('/')) int.parse(n),
  ];

  // A line shared with an earlier unit is recorded there.
  final own = id == 'app' ? '' : id.split('-').take(2).join('/');
  final asked = [
    for (final line in linesOf(id))
      if (line.path.contains(own) &&
          (only?.contains(line.path.split('/').last) ?? true) &&
          !(args.contains('--missing') && File(line.path).existsSync()))
        line,
  ];
  final lines = [
    for (final (i, line) in asked.indexed)
      if (i % parts == part - 1) line,
  ];
  stdout.writeln('${lines.length} lines to record');
  if (lines.isEmpty) return;

  final work = await Directory.systemTemp.createTemp('pompon-voice');
  try {
    final python = await Process.start('uv', [
      'run', '--script', //
      File.fromUri(Platform.script.resolve('best_takes.py')).path,
    ]);
    python.stdin.write(
      jsonEncode({
        'model': PomponVoice.model,
        'voice': PomponVoice.name,
        'expression': PomponVoice.expression,
        'pitch': PomponVoice.pitch,
        'rounds': int.parse(option('rounds') ?? '4'),
        'seed': int.parse(option('seed') ?? '0'),
        'lines': [for (final line in lines) line.french],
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
      throw ProcessException('uv', ['best_takes.py'], 'No recordings', code);
    }

    final report =
        jsonDecode(File('${work.path}/report.json').readAsStringSync()) as List;
    for (final (i, line) in lines.indexed) {
      final take = File('${work.path}/$i.wav');
      if (take.existsSync()) await saveMp3(await take.readAsBytes(), line.path);
    }
    if (!args.contains('--no-mouths')) await saveMouths(lines);
    final doubtful = report.where((take) => (take['wrong'] as List).isNotEmpty);
    stdout.writeln('${doubtful.length} of ${lines.length} to look at:');
    for (final take in doubtful) {
      stdout.writeln(
        '- ${take['french']}: ${(take['wrong'] as List).join(', ')} '
        '(heard "${take['heard']}", ${take['pitch']} Hz, '
        '${take['seconds']} s)',
      );
    }
  } finally {
    await work.delete(recursive: true);
  }
}
