import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/srs/lesson_cards.dart';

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
