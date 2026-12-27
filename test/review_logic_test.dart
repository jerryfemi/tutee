import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/srs/due_cards.dart';
import 'package:tutee/domain/srs/review_session.dart';
import 'package:tutee/domain/srs/sm2.dart';
import 'package:tutee/domain/today_plan.dart';

VocabCard _card(String id, {DateTime? due}) => VocabCard(
  id: id,
  deck: Deck.lesson,
  french: id,
  english: id,
  srs: SrsState(due: due, intervalDays: 1, repetitions: 1),
);

void main() {
  final now = DateTime(2026, 3, 11, 9);
  DateTime day(int offset) => DateTime(2026, 3, 11 + offset);

  test('due words come longest waiting first', () {
    final cards = [
      _card('today', due: day(0)),
      _card('later', due: day(1)),
      _card('old', due: day(-5)),
    ];
    expect(dueCards(cards, now).map((c) => c.id), ['old', 'today']);
  });

  test('the next review is the earliest day after today', () {
    final next = NextReview.of([
      _card('a', due: day(0)),
      _card('b', due: day(3)),
      _card('c', due: day(3)),
      _card('d', due: day(9)),
    ], now)!;
    expect((next.inDays, next.count), (3, 2));
    expect(NextReview.of([_card('a', due: day(0))], now), isNull);
  });

  test('each grade waits longer than the one before', () {
    for (var state in [
      const SrsState(repetitions: 1, intervalDays: 1),
      const SrsState(repetitions: 2, intervalDays: 3),
      const SrsState(repetitions: 5, intervalDays: 40, ease: 1.3),
    ]) {
      final days = [
        for (final grade in ReviewGrade.values)
          scheduleReview(state, grade, now: now).intervalDays,
      ];
      expect(days, [...days]..sort(), reason: '$state');
      expect(days.last, greaterThan(days[2]), reason: '$state');
    }
  });

  group('a session', () {
    test('brings a forgotten word back until it is remembered', () {
      var session = ReviewSession([_card('a'), _card('b')]);
      session = session.answer(ReviewGrade.again, now: now);
      expect(session.current!.id, 'b');
      expect(session.progress, 0);
      session = session.answer(ReviewGrade.good, now: now);
      expect(session.current!.id, 'a');
      session = session.answer(ReviewGrade.good, now: now);
      expect(session.current, isNull);
      expect(session.progress, 1);
      expect((session.total, session.remembered), (2, 1));
    });

    test('stays short after a long break', () {
      final session = ReviewSession([
        for (var i = 0; i < 60; i++) _card('$i'),
      ]);
      expect(session.total, 20);
    });
  });

  test('a review counts for the streak, but not as the lesson of the day', () {
    final before = UserProgress(
      completedLessonIds: const {'l'},
      streakDays: 2,
      lastStudyDate: day(-1),
    );
    final after = before.finishReview(minutes: 4, now: now);
    expect(after.streakOn(now), 3);
    expect(after.studiedOn(now), isTrue);
    expect(after.minutesStudied, 4);
    final plan = todayPlan(progress: after, cards: const [], now: now);
    expect(plan.single.done, isFalse);
    // Older progress never kept when the last lesson was.
    expect(before.finishedLessonOn(day(-1)), isTrue);
  });
}
