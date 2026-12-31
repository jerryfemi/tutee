import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/course/recordings.dart';

import '../tool/voice/kyutai_voice.dart';
import '../tool/voice/lines_played.dart';
import '../tool/voice/spoken_line.dart';

void main() {
  group('lines to record', () {
    test('every audio file of Unit 1 has one French line', () {
      final unit = File('assets/content/a1/unit_01.json').readAsStringSync();
      final lines = spokenLinesIn(jsonDecode(unit));
      final paths = lines.map((line) => line.path);
      expect(paths.toSet(), hasLength(lines.length));
      expect(paths, everyElement(startsWith('assets/audio/a1/u01/')));
      final bonjour = lines.firstWhere((l) => l.path.endsWith('/bonjour.mp3'));
      expect(bonjour.french, 'Bonjour');
    });

    test('a drill that hides its French is recorded from the answer', () {
      final lines = spokenLinesIn([
        {'audio': 'a.mp3', 'answer': 'Salut'},
      ]);
      expect(lines.single.french, 'Salut');
    });

    test("a word's example is recorded beside the word", () {
      final lines = spokenLinesIn([
        {
          'french': 'Bonjour',
          'audio': 'a.mp3',
          'exampleFrench': 'Bonjour, madame.',
          'exampleAudio': 'b.mp3',
        },
      ]);
      expect(
        {for (final line in lines) line.path: line.french},
        {'a.mp3': 'Bonjour', 'b.mp3': 'Bonjour, madame.'},
      );
    });

    // Pompon has one voice: the phone's own must never be heard.
    test('everything Pompon says in A1 has a recording', () {
      final units = [
        for (final file in Directory('assets/content/a1').listSync())
          if (file is File && file.path.contains('unit_'))
            Unit.fromJson(
              jsonDecode(file.readAsStringSync()) as Map<String, dynamic>,
            ),
      ];
      expect(units, hasLength(10));
      final recordings = Recordings.inUnits(units);
      for (final unit in units) {
        for (final (french, audio) in linesPlayedIn(unit)) {
          final path = audio ?? recordings[french];
          expect(path, isNotNull, reason: '${unit.id}: $french');
          expect(File(path!).existsSync(), isTrue, reason: path);
        }
      }
    });

    // A learner in Unit 3 may not have Unit 4 on the phone yet.
    test('everything Pompon says in A2 is recorded in A1 or a unit so far', () {
      List<Unit> unitsOf(String level) => [
        for (var n = 1; n <= 10; n++)
          Unit.fromJson(
            jsonDecode(
              File('assets/content/$level/unit_${'$n'.padLeft(2, '0')}.json')
                  .readAsStringSync(),
            ) as Map<String, dynamic>,
          ),
      ];
      final soFar = unitsOf('a1');
      for (final unit in unitsOf('a2')) {
        soFar.add(unit);
        final recordings = Recordings.inUnits(soFar);
        final folders = {
          for (final known in soFar)
            'assets/audio/${known.id.replaceFirst('-', '/')}/',
        };
        for (final (french, audio) in linesPlayedIn(unit)) {
          final path = audio ?? recordings[french];
          expect(path, isNotNull, reason: '${unit.id}: $french');
          expect(
            folders.any(path!.startsWith),
            isTrue,
            reason: '${unit.id}: $path',
          );
          expect(File(path).existsSync(), isTrue, reason: path);
        }
      }
    });

    test('two different lines cannot share a file', () {
      expect(
        () => spokenLinesIn([
          {'audio': 'a.mp3', 'french': 'Salut'},
          {'audio': 'a.mp3', 'french': 'Bonsoir'},
        ]),
        throwsFormatException,
      );
    });
  });

  test('every line gets the energy its punctuation gives', () {
    expect(withEnergy('Bonjour'), 'Bonjour !');
    expect(withEnergy('Bonjour, madame.'), 'Bonjour, madame !');
    expect(withEnergy('Tu'), 'Tu.');
    expect(withEnergy('Et toi ?'), 'Et toi ?');
    expect(withEnergy('Au revoir, à bientôt !'), 'Au revoir, à bientôt !');
    expect(withEnergy("Je m'appelle…"), "Je m'appelle…");
  });
}
