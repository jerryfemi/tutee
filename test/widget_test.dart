import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/srs/sm2.dart';

void main() {
  group('Content files', () {
    test('syllabus.json parses and has all six levels', () {
      final raw = File('assets/content/syllabus.json').readAsStringSync();
      final syllabus = Syllabus.fromJson(jsonDecode(raw) as Json);
      expect(syllabus.levels.map((l) => l.level), CefrLevel.values);
      expect(syllabus.findUnit('a1-u01')?.isAvailable, isTrue);
    });

    test('A1 unit 1 parses with lessons, exercises and a role-play', () {
      final raw = File('assets/content/a1/unit_01.json').readAsStringSync();
      final unit = Unit.fromJson(jsonDecode(raw) as Json);
      expect(unit.lessons, isNotEmpty);
      expect(unit.lessons.every((l) => l.exercises.isNotEmpty), isTrue);
      expect(unit.roleplay, isNotNull);
    });
  });

  group('Exercise.check', () {
    test('ignores case, spaces and punctuation', () {
      const e = Exercise(
        id: 'x',
        type: ExerciseType.fillGap,
        prompt: '',
        answer: 'Ça va bien, merci.',
      );
      expect(e.check('  ça va bien merci '), isTrue);
      expect(e.check('ça va mal'), isFalse);
    });
  });

  group('SM-2 scheduling', () {
    final now = DateTime(2026, 1, 1);

    test('a new card answered "good" comes back tomorrow, then in 3 days', () {
      final first = scheduleReview(const SrsState(), ReviewGrade.good, now: now);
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
