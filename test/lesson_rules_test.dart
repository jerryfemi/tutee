import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/drills/mistake_spot.dart';
import 'package:tutee/features/lesson/drill_text.dart';

/// The lesson rules from docs/CURRICULUM.md, section 2.
///
/// Every lesson of a unit listed here must follow them. A lesson without items
/// of its own is a review of the lessons before it.
const _paths = [
  'assets/content/a1/unit_01.json',
  'assets/content/a1/unit_02.json',
];

void main() {
  final units = [
    for (final path in _paths)
      Unit.fromJson(jsonDecode(File(path).readAsStringSync()) as Json),
  ];

  // The words of every lesson so far, in course order.
  final taught = <String>{};
  for (final unit in units) {
    for (final lesson in unit.lessons) {
      taught.addAll(lesson.items.map((i) => i.id));
      final byNow = {...taught};
      group(lesson.id, () {
        _everyLesson(lesson, taught: byNow);
        lesson.items.isEmpty ? _review(unit, lesson) : _newWords(lesson);
      });
    }
  }

  // Review cards go by item id, so one can't be used in two units.
  test('item ids are unique in the whole course', () {
    final ids = [for (final unit in units) ...unit.allItems.map((i) => i.id)];
    expect(ids.toSet(), hasLength(ids.length));
  });

  test('each recording says one thing', () {
    final lines = <String, String>{};
    for (final (audio, french) in units.expand(_recordings)) {
      expect(lines.putIfAbsent(audio, () => french), french, reason: audio);
    }
  });
}

/// What holds for a lesson with new words and for a review.
void _everyLesson(Lesson lesson, {required Set<String> taught}) {
  final drills = lesson.exercises;

  test('has 30-60 exercises', () {
    expect(drills.length, inInclusiveRange(30, 60));
  });

  test('its six phases cover every exercise', () {
    expect(lesson.phaseSizes, hasLength(6));
    // An empty part would never fill up on the progress bar.
    expect(lesson.phaseSizes, everyElement(isPositive));
    expect(lesson.phaseSizes.reduce((a, b) => a + b), drills.length);
  });

  test('matching drills have one partner for each side', () {
    for (final e in drills.whereType<MatchExercise>()) {
      expect(e.pairs.values.toSet().length, e.pairs.length, reason: e.id);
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

  test('every drill has its screen', () {
    for (final e in drills) {
      if (e is SpeedRoundExercise) continue; // names itself
      expect(drillLabel(e), isNot('Coming soon'), reason: e.id);
    }
  });

  test('it only practises words that were taught by then', () {
    expect(taught, containsAll({for (final e in drills) ?e.itemId}));
  });
}

/// A lesson that teaches something.
void _newWords(Lesson lesson) {
  final drills = lesson.exercises;

  test('has 6-10 new items', () {
    expect(lesson.items.length, inInclusiveRange(6, 10));
  });

  // Without one, it can't be chosen in Practice.
  test('says what its words are about', () {
    expect(lesson.topic, isNotEmpty);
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
}

/// A lesson that only brings back the ones before it.
void _review(Unit unit, Lesson lesson) {
  test('brings back every item of the unit', () {
    for (final item in unit.allItems) {
      expect(
        lesson.exercises.any((e) => _practises(e, item)),
        isTrue,
        reason: item.id,
      );
    }
  });
}

/// Every recording the unit names, with the French it says.
Iterable<(String, String)> _recordings(Unit unit) sync* {
  for (final lesson in unit.lessons) {
    for (final item in lesson.items) {
      if (item.audio case final audio?) yield (audio, item.french);
    }
    for (final e in lesson.exercises) {
      if (e is WordCardExercise) continue;
      if (drillSound(e, null) case (final french, final audio?)) {
        yield (audio, french);
      }
    }
  }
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
