import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/drills/mistake_spot.dart';
import 'package:tutee/features/lesson/drill_text.dart';

import 'support/written_units.dart';

/// The lesson rules from docs/CURRICULUM.md, section 2.
///
/// Every lesson of a written unit must follow them. A lesson without items of
/// its own is a review of the lessons before it.
void main() {
  final units = writtenUnits;

  // The words of every lesson so far, in course order.
  final taught = <String>{};
  for (final unit in units) {
    for (final lesson in unit.lessons) {
      taught.addAll(lesson.items.map((i) => i.id));
      final byNow = {...taught};
      group(lesson.id, () {
        _everyLesson(lesson, taught: byNow);
        switch (lesson) {
          case Lesson(isSoundStop: true):
            _soundStop(lesson);
          case Lesson(items: []):
            _review(unit, lesson);
          default:
            _newWords(lesson);
        }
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

/// A word can be heard part by part (see Syllable).
void _parts(LessonItem item) {
  final parts = item.syllables;
  if (parts.isEmpty) return;
  // More don't fit beside each other on a phone.
  expect(parts.length, inInclusiveRange(2, 5), reason: item.id);
  final letters = RegExp(r'[^\p{L}]', unicode: true);
  expect(
    parts.map((part) => part.text).join().replaceAll(letters, '').toLowerCase(),
    item.french.replaceAll(letters, '').toLowerCase(),
    reason: item.id,
  );
  expect(
    parts.map((part) => part.guide),
    item.pronunciation!.split(RegExp(r'[-\s,…]+')).where((g) => g.isNotEmpty),
    reason: item.id,
  );
}

/// What holds for a lesson with new words, a review and a sound stop.
void _everyLesson(Lesson lesson, {required Set<String> taught}) {
  final drills = lesson.exercises;

  final (fewest, most, phases) = lesson.isSoundStop ? (15, 20, 4) : (30, 60, 6);

  test('has $fewest-$most exercises', () {
    expect(drills.length, inInclusiveRange(fewest, most));
  });

  test('the parts of a word add up to the word', () {
    lesson.items.forEach(_parts);
  });

  test('its $phases phases cover every exercise', () {
    expect(lesson.phaseSizes, hasLength(phases));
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

  test('a rule card comes before the drills that show it again', () {
    for (final (i, e) in drills.indexed) {
      if (e is! RuleCardExercise) continue;
      final after = {for (final d in drills.skip(i + 1)) d.id};
      expect(after, containsAll(e.drills), reason: e.id);
      expect(e.drills, isNotEmpty, reason: e.id);
      expect(e.points, isNotEmpty, reason: e.id);
      for (final point in e.points) {
        expect(point.french, contains(point.highlight ?? ''), reason: e.id);
      }
    }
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
        case RuleCardExercise(:final options, :final answer):
          expect(options.toSet(), hasLength(options.length), reason: e.id);
          expect(options, contains(answer), reason: e.id);
        case SoundAlikeExercise(:final options, :final answer):
          final words = {for (final o in options) o.word};
          expect(words, hasLength(options.length), reason: e.id);
          expect(words, contains(answer), reason: e.id);
          expect(options.length, greaterThan(1), reason: e.id);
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

/// A short lesson on one sound (docs/CURRICULUM.md, section 5).
void _soundStop(Lesson lesson) {
  final drills = lesson.exercises;

  test('starts with how to make the sound, once', () {
    expect(drills.whereType<SoundCardExercise>(), [drills.first]);
  });

  test('its words stay out of review', () {
    expect(lesson.items, isEmpty);
  });

  test('listens, then speaks, 4 times or more each', () {
    final heard = [
      for (final (i, e) in drills.indexed)
        if (e is SoundAlikeExercise) i,
    ];
    final said = [
      for (final (i, e) in drills.indexed)
        if (e.isSpoken) i,
    ];
    expect(heard.length, greaterThanOrEqualTo(4));
    expect(said.length, greaterThanOrEqualTo(4));
    expect(heard.first, lessThan(said.first));
  });

  // Or tapping the word with the sound would always be right.
  test('the plain word is the right answer too', () {
    final pairs = <String, Set<String>>{};
    for (final e in drills.whereType<SoundAlikeExercise>()) {
      final words = [for (final o in e.options) o.word]..sort();
      pairs.putIfAbsent(words.join(' '), () => {}).add(e.answer);
    }
    expect(pairs.values.where((heard) => heard.length > 1), isNotEmpty);
  });

  test('every line to say has something to listen for', () {
    for (final e in drills.where((e) => e.isSpoken)) {
      expect(e.hint, isNotEmpty, reason: e.id);
    }
  });
}

/// Every recording the unit names, with the French it says.
Iterable<(String, String)> _recordings(Unit unit) sync* {
  for (final lesson in unit.lessons) {
    for (final item in lesson.items) {
      if (item.audio case final audio?) yield (audio, item.french);
      for (final part in item.syllables) {
        if (part.audio case final audio?) yield (audio, part.french);
      }
    }
    for (final e in lesson.exercises) {
      if (e is WordCardExercise) continue;
      if (e case SoundAlikeExercise(:final options)) {
        for (final SoundOption(:french, :audio) in options) {
          if (audio != null) yield (audio, french);
        }
        continue;
      }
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
