import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/drills/mistake_spot.dart';

/// The lesson rules from docs/CURRICULUM.md, section 2.
///
/// Add a lesson here once it is written to the full structure. The others are
/// thin samples that would fail.
const _finished = {'a1-u01-l1': 'assets/content/a1/unit_01.json'};

void main() {
  _finished.forEach((lessonId, path) {
    group(lessonId, () {
      final unit = Unit.fromJson(
        jsonDecode(File(path).readAsStringSync()) as Json,
      );
      final lesson = unit.lessons.firstWhere((l) => l.id == lessonId);
      final drills = lesson.exercises;

      test('has 6-10 new items and 30-60 exercises', () {
        expect(lesson.items.length, inInclusiveRange(6, 10));
        expect(drills.length, inInclusiveRange(30, 60));
      });

      test('its six phases cover every exercise', () {
        expect(lesson.phaseSizes, hasLength(6));
        expect(lesson.phaseSizes.reduce((a, b) => a + b), drills.length);
      });

      test('every item has what its word card shows', () {
        for (final item in lesson.items) {
          expect(item.pronunciation, isNotEmpty, reason: item.id);
          expect(item.note, isNotEmpty, reason: item.id);
          expect(item.exampleFrench, isNotEmpty, reason: item.id);
          expect(item.exampleEnglish, isNotEmpty, reason: item.id);
        }
      });

      test('every item comes up 5 times or more, in 3 drill types', () {
        for (final item in lesson.items) {
          final uses = drills.where((e) => _practises(e, item)).toList();
          expect(uses.length, greaterThanOrEqualTo(5), reason: item.id);
          expect(
            uses.map((e) => e.runtimeType).toSet().length,
            greaterThanOrEqualTo(3),
            reason: item.id,
          );
        }
      });

      test('matching drills have one partner for each side', () {
        for (final e in drills.whereType<MatchExercise>()) {
          expect(e.pairs.values.toSet().length, e.pairs.length, reason: e.id);
        }
      });

      test('every item is met, then recognised, then produced', () {
        for (final item in lesson.items) {
          int first(bool Function(Exercise) kind) =>
              drills.indexWhere((e) => kind(e) && _practises(e, item));
          final met = first((e) => e is WordCardExercise);
          final produced = first(_isProduced);
          expect(met, isNonNegative, reason: item.id);
          expect(produced, isNonNegative, reason: item.id);
          expect(
            drills.sublist(met, produced).any(
              (e) => _isRecognised(e) && _practises(e, item),
            ),
            isTrue,
            reason: item.id,
          );
        }
      });

      test('never more than 3 of the same drill in a row', () {
        for (var i = 3; i < drills.length; i++) {
          final run = drills.sublist(i - 3, i + 1);
          expect(
            run.map((e) => e.runtimeType).toSet().length,
            greaterThan(1),
            reason: '${run.first.id} to ${run.last.id}',
          );
        }
      });

      test('ids are unique', () {
        expect(drills.map((e) => e.id).toSet(), hasLength(drills.length));
        expect(
          lesson.items.map((i) => i.id).toSet(),
          hasLength(lesson.items.length),
        );
      });

      test('every drill can be answered', () {
        for (final e in drills) {
          switch (e) {
            case MultipleChoiceExercise(:final options) ||
                ListenAndChooseExercise(:final options) ||
                OddOneOutExercise(:final options) ||
                FillGapExercise(:final options) when options.isNotEmpty:
              expect(options.toSet(), hasLength(options.length), reason: e.id);
              expect(
                options.where((o) => e.grade(o).passes),
                hasLength(1),
                reason: e.id,
              );
            case BuildSentenceExercise(:final tiles):
              // The tiles make the answer, with none missing or left over.
              for (final answer in e.correctAnswers) {
                expect(
                  tiles.map(normaliseAnswer),
                  unorderedEquals(normaliseAnswer(answer).split(' ')),
                  reason: e.id,
                );
              }
            case FixTheMistakeExercise(:final wrong, :final options):
              expect(e.grade(wrong), AnswerGrade.tryAgain, reason: e.id);
              final spot = MistakeSpot.of(e);
              expect(
                options.where(
                  (o) => e.grade(spot.replacedBy(o).join(' ')).passes,
                ),
                hasLength(1),
                reason: e.id,
              );
            case MatchExercise(:final pairs) ||
                SpeedRoundExercise(:final pairs):
              expect(
                pairs.values.toSet(),
                hasLength(pairs.length),
                reason: e.id,
              );
            default:
          }
        }
      });
    });
  });
}

/// Whether [e] practises [item]: it is about it, or the learner hears, reads or
/// gives it as the right answer. Wrong options don't count.
bool _practises(Exercise e, LessonItem item) {
  if (e.itemId == item.id) return true;
  final texts = [
    ...e.correctAnswers,
    ...switch (e) {
      ShadowingExercise(:final french) => [french],
      ListenAndChooseExercise(:final french?) => [french],
      MatchExercise(:final pairs) ||
      SpeedRoundExercise(:final pairs) => [...pairs.keys, ...pairs.values],
      _ => const <String>[],
    },
  ];
  final target = ' ${normaliseAnswer(item.french)} ';
  return texts.any((t) => ' ${normaliseAnswer(t)} '.contains(target));
}

bool _isRecognised(Exercise e) =>
    e is MatchExercise || (e.isTapped && !_isProduced(e));

bool _isProduced(Exercise e) =>
    e is FillGapExercise ||
    e is BuildSentenceExercise ||
    e is FixTheMistakeExercise ||
    e is TranslateExercise ||
    e is DictationExercise ||
    e is RepeatAfterMeExercise ||
    e is SayItExercise;
