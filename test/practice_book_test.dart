import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/course/lesson_name.dart';
import 'package:tutee/domain/practice/practice_book.dart';
import 'package:tutee/domain/practice/practice_drill.dart';
import 'package:tutee/domain/practice/practice_session.dart';
import 'package:tutee/domain/practice/practice_theme.dart';
import 'package:tutee/domain/srs/lesson_cards.dart';

import 'support/app_helpers.dart';

void main() {
  final units = [writtenUnit(1), writtenUnit(2)];
  final lessons = [for (final unit in units) ...unit.numberedLessons];
  final labels = DrillLabels(units);
  final monday = DateTime(2026, 3, 9, 9);

  /// After the first [finished] lessons of the course.
  PracticeBook after(int finished, {UserProgress? progress, DateTime? now}) {
    var cards = <VocabCard>[];
    for (final lesson in lessons.take(finished)) {
      cards = withLessonCards(cards, lesson, const LessonRun(), now: monday);
    }
    return PracticeBook(
      units: units,
      progress: (progress ?? const UserProgress()).copyWith(
        completedLessonIds: {for (final l in lessons.take(finished)) l.id},
      ),
      cards: cards,
      now: now ?? monday,
    );
  }

  group('what is open', () {
    test('nothing before the first lesson', () {
      final book = after(0);
      expect(book.isEmpty, isTrue);
      expect(book.pick, isNull);
      expect(PracticeTheme.values.where(book.isOpen), isEmpty);
    });

    test('verbs wait for lesson 2, the rest opens with lesson 1', () {
      final book = after(1);
      expect(PracticeTheme.values.where(book.isOpen), [
        PracticeTheme.speaking,
        PracticeTheme.listening,
        PracticeTheme.topic,
        PracticeTheme.mix,
      ]);
      expect(book.opensWith(PracticeTheme.verbs)!.number, 2);
      expect(book.opensWith(PracticeTheme.speaking), isNull);
      expect(after(2).isOpen(PracticeTheme.verbs), isTrue);
    });

    test('verbs and topics grow with the lessons', () {
      expect(after(5).verbs, {"s'appeler", 'être'});
      final topics = after(8).topics;
      expect(topics.map((t) => t.name), [
        'Greetings',
        'Names',
        'How you feel',
        'Who you are',
        'Spelling',
        'Numbers',
      ]);
      // Two lessons about numbers are one topic.
      expect(topics.last.words, 20);
    });

    test('topics say how many words are due', () {
      expect(after(1).topics.single.toRefresh, 0);
      final later = after(1, now: monday.add(const Duration(days: 2)));
      expect(later.topics.single.toRefresh, 9);
    });

    test('one mistake is enough to fix', () {
      final missed = lessons.first.exercises.first.id;
      final book = after(1, progress: UserProgress(mistakeIds: {missed}));
      expect(book.isOpen(PracticeTheme.mistakes), isTrue);
      expect(book.mistakes, 1);
      // A drill that was taken out of the course is forgotten.
      expect(
        after(1, progress: const UserProgress(mistakeIds: {'gone'})).mistakes,
        0,
      );
    });
  });

  group("Pompon's pick", () {
    test('follows his week', () {
      final missed = lessons.first.exercises.first.id;
      final book = after(5, progress: UserProgress(mistakeIds: {missed}));
      expect(
        [
          for (var i = 0; i < 7; i++) book.pickFor(DateTime(2026, 3, 9 + i)),
        ],
        [
          PracticeTheme.verbs,
          PracticeTheme.listening,
          PracticeTheme.topic,
          PracticeTheme.speaking,
          PracticeTheme.mistakes,
          PracticeTheme.verbs,
          PracticeTheme.mix,
        ],
      );
    });

    test("is the next day's when it isn't open yet", () {
      expect(after(1).pick, PracticeTheme.listening);
      // No mistakes on Friday: Saturday's.
      expect(after(5).pickFor(DateTime(2026, 3, 13)), PracticeTheme.verbs);
    });
  });

  group('labels', () {
    PracticeDrill label(String id) => labels.label(
      lessons.expand((l) => l.exercises).firstWhere((e) => e.id == id),
    );

    test('matching goes by its pairs', () {
      const mixed = Exercise.match(
        id: 'x',
        prompt: '',
        pairs: {'Je suis': 'I am', 'Bonjour': 'Hello'},
      );
      const verbs = Exercise.match(
        id: 'y',
        prompt: '',
        pairs: {'Je': 'suis', "J'ai": 'I have'},
      );
      expect(labels.label(mixed).verbs, isEmpty);
      expect(labels.label(mixed).topic, isNull);
      expect(labels.label(verbs).verbs, {'être', 'avoir'});
    });

    test('a review lesson keeps the topic of the word', () {
      final topics = {
        for (final e in lessons[4].exercises) labels.label(e).topic,
      };
      expect(topics, containsAll(['Greetings', 'Names', 'Who you are']));
    });

    test('a drill about a verb form has its verb', () {
      final e = lessons[3].exercises.firstWhere((e) => e.itemId == 'je-suis');
      expect(label(e.id).verbs, {'être'});
    });
  });

  group('a practice', () {
    // Every theme and topic, after every lesson, in a few shuffles.
    void forEvery(
      void Function(List<PracticeDrill> drills, List<PracticeDrill> all) check,
    ) {
      for (var n = 1; n <= lessons.length; n++) {
        final book = after(n);
        final choices = [
          for (final theme in PracticeTheme.values)
            if (theme != PracticeTheme.topic && book.isOpen(theme))
              (theme, null),
          for (final topic in book.topics) (PracticeTheme.topic, topic.name),
        ];
        for (final (theme, topic) in choices) {
          for (var seed = 0; seed < 5; seed++) {
            final session = book.session(
              theme,
              topic: topic,
              random: Random(seed),
            );
            check(
              session.map(labels.label).toList(),
              book.drillsFor(theme, topic: topic),
            );
          }
        }
      }
    }

    test('has 15 different drills, or all there are', () {
      forEvery((drills, all) {
        expect(drills, hasLength(min(practiceSize, all.length)));
        expect(
          drills.map((d) => d.exercise.id).toSet(),
          hasLength(drills.length),
        );
        expect(drills.any((d) => d.exercise is WordCardExercise), isFalse);
      });
    });

    test('never has one word twice in a row, or one kind four times', () {
      forEvery((drills, _) {
        final reason = drills.map((d) => d.exercise.id).join(' ');
        for (var i = 1; i < drills.length; i++) {
          final word = drills[i].item?.id;
          if (word == null) continue;
          expect(word, isNot(drills[i - 1].item?.id), reason: reason);
        }
        for (var i = 3; i < drills.length; i++) {
          final kinds = {
            for (final d in drills.sublist(i - 3, i + 1))
              d.exercise.runtimeType,
          };
          expect(kinds.length, greaterThan(1), reason: reason);
        }
      });
    });

    test('starts with what was missed, and recognises before speaking', () {
      final speaking = lessons.first.exercises.lastWhere((e) => e.isScored).id;
      final book = after(5, progress: UserProgress(mistakeIds: {speaking}));
      final session = book.session(PracticeTheme.mix, random: Random(1));
      expect(session.map((e) => e.id), contains(speaking));
      final stages = session.map((e) => labels.label(e).stage).toList();
      expect(stages.first, lessThanOrEqualTo(stages.last));
    });

    test('brings other drills the next time', () {
      final book = after(5);
      final first = book.session(PracticeTheme.verbs, random: Random(1));
      final done = LessonRun(doneIds: {for (final e in first) e.id});
      final again = after(
        5,
        progress: const UserProgress().withPractice(done),
      ).session(PracticeTheme.verbs, random: Random(1));
      expect(
        again.toSet().intersection(first.toSet()),
        isEmpty,
      );
    });
  });

  group('mistakes', () {
    test('a miss is kept, and right first time clears it', () {
      final missed = const LessonRun()
          .answer('a', AnswerGrade.tryAgain)
          .answer('a', AnswerGrade.correct)
          .answer('b', AnswerGrade.correct);
      final after = const UserProgress().finishLesson(
        'l1',
        missed,
        now: monday,
      );
      expect(after.mistakeIds, {'a'});

      final skipped = after.withPractice(const LessonRun().skip('a'));
      expect(skipped.mistakeIds, {'a'});
      final fixed = after.withPractice(
        const LessonRun().answer('a', AnswerGrade.correct),
      );
      expect(fixed.mistakeIds, isEmpty);
    });

    test('a finished pick counts for the day', () {
      final run = const LessonRun().answer('a', AnswerGrade.correct);
      final other = UserProgress(
        lastLessonDate: DateTime(2026, 3, 8),
      ).finishPractice(run, isPick: false, now: monday);
      expect(other.streakDays, 1);
      expect(other.finishedLessonOn(monday), isFalse);
      expect(other.finishedPickOn(monday), isFalse);
      final pick = other.finishPractice(run, isPick: true, now: monday);
      expect(pick.finishedPickOn(monday), isTrue);
      expect(
        pick.finishedPickOn(monday.add(const Duration(days: 1))),
        isFalse,
      );
      // Practising something else after it changes nothing.
      expect(
        pick
            .finishPractice(run, isPick: false, now: monday)
            .finishedPickOn(monday),
        isTrue,
      );
    });

    test('progress saved before practice existed still loads', () {
      final old = UserProgress.fromJson({'completedLessonIds': ['x']});
      expect(old.mistakeIds, isEmpty);
      expect(old.lastPickDate, isNull);
    });
  });
}
