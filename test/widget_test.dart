import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/core/icons/app_icons.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/srs/sm2.dart';

Json _readJson(String path) =>
    jsonDecode(File(path).readAsStringSync()) as Json;

void main() {
  group('Content files', () {
    test('syllabus.json parses and has all six levels', () {
      final syllabus =
          Syllabus.fromJson(_readJson('assets/content/syllabus.json'));
      expect(syllabus.levels.map((l) => l.level), CefrLevel.values);
      expect(syllabus.findUnit('a1-u01')?.isAvailable, isTrue);
    });

    test('every unit listed in the syllabus parses and its answers are valid',
        () {
      final syllabus =
          Syllabus.fromJson(_readJson('assets/content/syllabus.json'));
      final written = [
        for (final level in syllabus.levels)
          for (final unit in level.units) ?unit.contentPath,
      ];
      expect(written, isNotEmpty);

      for (final path in written) {
        final unit = Unit.fromJson(_readJson(path));
        final itemIds = unit.allItems.map((i) => i.id).toSet();
        for (final lesson in unit.lessons) {
          for (final e in lesson.exercises) {
            if (e.itemId != null) {
              expect(itemIds, contains(e.itemId), reason: e.id);
            }
            if (e
                case MultipleChoiceExercise(:final options, :final answer) ||
                    ListenAndChooseExercise(:final options, :final answer)) {
              expect(options, contains(answer), reason: e.id);
            }
          }
        }
      }
    });
  });

  test('every icon has a solid and a two-tone file', () {
    for (final icon in AppIcons.values) {
      expect(File(icon.solidAsset).existsSync(), isTrue, reason: icon.name);
      expect(File(icon.duotoneAsset).existsSync(), isTrue, reason: icon.name);
    }
  });

  group('Exercise', () {
    test('each drill type becomes its own class', () {
      final e = Exercise.fromJson({
        'id': 'x',
        'type': 'speedRound',
        'pairs': {'jamais': 'never'},
      });
      expect(e, isA<SpeedRoundExercise>());
      expect((e as SpeedRoundExercise).secondsPerWord, 3);
    });

    test('an unknown drill type is an error, not a silent multiple choice', () {
      expect(
        () => Exercise.fromJson({'id': 'x', 'type': 'notADrill'}),
        throwsA(anything),
      );
    });

    test('check ignores case, spaces and punctuation, but not accents', () {
      const e = Exercise.fillGap(
        id: 'x',
        prompt: '',
        answer: 'Ça va bien, merci.',
      );
      expect(e.check('  ça va bien merci '), isTrue);
      expect(e.check('ca va bien merci'), isFalse);
    });

    test('check accepts the other correct answers', () {
      const e = Exercise.sayIt(
        id: 'x',
        english: 'Where do you live?',
        answer: 'Où tu habites ?',
        alsoCorrect: ['Tu habites où ?'],
      );
      expect(e.check('tu habites où'), isTrue);
    });
  });

  test('progress survives being saved and loaded', () {
    final progress = const UserProgress().completeLesson('a1-u01-l1');
    final loaded =
        UserProgress.fromJson(jsonDecode(jsonEncode(progress.toJson())) as Json);
    expect(loaded, progress);
  });

  group('SM-2 scheduling', () {
    final now = DateTime(2026, 1, 1);

    test('a new card answered "good" comes back tomorrow, then in 3 days', () {
      final first =
          scheduleReview(const SrsState(), ReviewGrade.good, now: now);
      expect(first.intervalDays, 1);
      final second = scheduleReview(first, ReviewGrade.good, now: now);
      expect(second.intervalDays, 3);
    });

    test('forgetting resets the card', () {
      const learned = SrsState(repetitions: 4, intervalDays: 20, ease: 2.5);
      final next = scheduleReview(learned, ReviewGrade.again, now: now);
      expect(next.repetitions, 0);
      expect(next.intervalDays, 1);
      expect(next.ease, lessThan(2.5));
    });

    test('ease never drops below 1.3', () {
      var s = const SrsState();
      for (var i = 0; i < 20; i++) {
        s = scheduleReview(s, ReviewGrade.again, now: now);
      }
      expect(s.ease, greaterThanOrEqualTo(1.3));
    });
  });
}
