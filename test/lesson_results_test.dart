import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/srs/lesson_cards.dart';
import 'package:tutee/domain/streak.dart';

const _lesson = Lesson(
  id: 'l1',
  title: 'Test',
  items: [
    LessonItem(
        id: 'merci',
        type: LessonItemType.word,
        french: 'Merci',
        english: 'Thank you'),
    LessonItem(
        id: 'salut',
        type: LessonItemType.word,
        french: 'Salut',
        english: 'Hi'),
  ],
  exercises: [
    Exercise.wordCard(id: 'card', itemId: 'merci'),
    Exercise.dictation(id: 'a', answer: 'Merci', itemId: 'merci'),
    Exercise.dictation(id: 'b', answer: 'Salut', itemId: 'salut'),
    Exercise.translate(
        id: 'c', english: 'Hi', answer: 'Salut', itemId: 'salut'),
  ],
);

void main() {
  /// Everything right, except b, which took two tries.
  final run = const LessonRun()
      .answer('card', AnswerGrade.correct)
      .answer('a', AnswerGrade.correct)
      .answer('b', AnswerGrade.tryAgain)
      .answer('c', AnswerGrade.correct)
      .answer('b', AnswerGrade.correct);

  group('Score', () {
    test('counts what was right first time, without cards', () {
      expect(run.isFinished(_lesson), isTrue);
      expect(run.score(_lesson), 67); // a and c, out of a, b and c
    });

    test('speaking is not scored, because nothing checks it yet', () {
      const say = Exercise.sayIt(id: 's', english: 'Hi', answer: 'Salut');
      expect(say.isScored, isFalse);
    });

    test('a skipped drill is done but not scored', () {
      final skipped = const LessonRun()
          .answer('card', AnswerGrade.correct)
          .answer('a', AnswerGrade.correct)
          .answer('b', AnswerGrade.correct)
          .skip('c');
      expect(skipped.isFinished(_lesson), isTrue);
      expect(skipped.score(_lesson), 100);
    });

    test('skipping everything leaves no score', () {
      final skipped =
          const LessonRun().skip('a').skip('b').skip('c');
      expect(skipped.score(_lesson), isNull);
    });
  });

  test('minutes add up, but walking away counts for one at most', () {
    final timed = const LessonRun()
        .answer('a', AnswerGrade.correct, took: const Duration(seconds: 50))
        .answer('b', AnswerGrade.tryAgain, took: const Duration(hours: 3))
        .skip('c', took: const Duration(seconds: 40));
    expect(timed.time, const Duration(seconds: 150));
    expect(timed.minutes, 3);
    expect(const LessonRun().minutes, 1);
  });

  test('the day streak follows the calendar', () {
    UserProgress study(UserProgress p, DateTime now) =>
        p.finishLesson('l1', const LessonRun(), now: now);

    var p = study(const UserProgress(), DateTime(2026, 3, 28, 23));
    expect(p.streakDays, 1);
    p = study(p, DateTime(2026, 3, 28, 23, 30));
    expect(p.streakDays, 1, reason: 'same day');
    p = study(p, DateTime(2026, 3, 29, 1));
    expect(p.streakDays, 2, reason: 'past midnight');
    p = study(p, DateTime(2026, 3, 30, 22));
    expect(p.streakDays, 3);
    p = study(p, DateTime(2026, 4, 1));
    expect(p.streakDays, 1, reason: 'missed a day');
    expect(p.minutesStudied, 5);
  });

  group('Streak', () {
    UserProgress study(UserProgress p, DateTime now) =>
        p.finishLesson('l1', const LessonRun(), now: now);
    final monday = DateTime(2026, 3, 2, 18);
    DateTime day(int n) => DateTime(2026, 3, 2 + n, 18);

    /// Studies on each day in turn, and says what the last one shows.
    StreakDay? lastOf(List<DateTime> days, [UserProgress? start]) {
      var before = start ?? const UserProgress();
      for (final now in days.take(days.length - 1)) {
        before = study(before, now);
      }
      return StreakDay.after(before, study(before, days.last), now: days.last);
    }

    test('is celebrated once a day', () {
      expect(lastOf([monday])!.kind, StreakKind.first);
      expect(lastOf([monday, monday.add(const Duration(hours: 2))]), isNull);
      final next = lastOf([monday, day(1)])!;
      expect(next.kind, StreakKind.ordinary);
      expect(next.days, 2);
      expect(next.week, [true, true, false, false, false, false, false]);
      expect(next.today, 1);
    });

    test('every milestone is one', () {
      for (var n = 2; n <= 366; n++) {
        final shown = lastOf([for (var i = 0; i < n; i++) day(i)])!;
        expect(shown.days, n);
        expect(shown.kind == StreakKind.milestone,
            streakMilestones.contains(n), reason: '$n days');
      }
    });

    test('after a break it starts at 1 and remembers the best', () {
      final back = lastOf([for (var i = 0; i < 4; i++) day(i), day(6)])!;
      expect(back.kind, StreakKind.welcomeBack);
      expect(back.days, 1);
      expect(back.best, 4);
      expect(back.week, [true, true, true, true, false, false, true]);
    });

    test('older progress without a best or its days still counts', () {
      final old = UserProgress.fromJson({
        'streakDays': 5,
        'lastStudyDate': day(3).toIso8601String(),
      });
      expect(old.longestStreak, 5);
      final shown = lastOf([day(4)], old)!;
      expect(shown.days, 6);
      expect(shown.week, [true, true, true, true, true, false, false]);
      expect(lastOf([day(6)], old)!.best, 5);
    });

    test('a clock that goes back changes nothing', () {
      final p = study(study(const UserProgress(), day(0)), day(1));
      expect(study(p, day(0)).streakDays, 2);
      expect(StreakDay.after(p, study(p, day(0)), now: day(0)), isNull);
    });

    test('it lasts until a whole day is missed', () {
      final p = study(study(const UserProgress(), day(0)), day(1));
      expect(p.streakOn(day(1)), 2);
      expect(p.streakOn(day(2)), 2, reason: 'today can still be saved');
      expect(p.streakOn(day(3)), 0);
      expect(const UserProgress().streakOn(monday), 0);
    });

    test('only the latest two weeks of days are kept', () {
      var p = const UserProgress();
      for (var i = 0; i < 30; i++) {
        p = study(p, day(i));
      }
      expect(p.studyDays, hasLength(14));
      expect(p.studyDays.last, '2026-03-31');
      expect(UserProgress.fromJson(p.toJson()).studyDays, p.studyDays);
    });
  });

  group('Review cards', () {
    final now = DateTime(2026, 1, 1, 15);

    test('every item becomes a card due tomorrow, missed ones harder', () {
      final cards = withLessonCards(const [], _lesson, run, now: now);
      expect(cards.map((c) => c.id), ['merci', 'salut']);
      for (final card in cards) {
        expect(card.deck, Deck.lesson);
        expect(card.srs.due, DateTime(2026, 1, 2));
      }
      expect(cards.last.srs.ease, lessThan(cards.first.srs.ease));
    });

    test('playing again leaves existing cards alone', () {
      final learned = VocabCard(
        id: 'merci',
        deck: Deck.lesson,
        french: 'Merci',
        english: 'Thank you',
        srs: SrsState(intervalDays: 30, due: DateTime(2026, 2, 1)),
      );
      final cards = withLessonCards([learned], _lesson, run, now: now);
      expect(cards, hasLength(2));
      expect(cards.first, learned);
    });
  });
}
