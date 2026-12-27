import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/reminder_plan.dart';
import 'package:tutee/features/reminders/reminder_words.dart';

void main() {
  // A Wednesday morning.
  final now = DateTime(2026, 3, 11, 9);
  const daily = Reminders(daily: true);

  VocabCard card(DateTime due) => VocabCard(
    id: '$due',
    deck: Deck.lesson,
    french: 'mot',
    english: 'word',
    srs: SrsState(due: due, intervalDays: 1, repetitions: 1),
  );

  List<PlannedReminder> plan(
    Reminders reminders, {
    List<VocabCard> cards = const [],
    DateTime? lastStudied,
    int streak = 0,
    DateTime? at,
  }) => planReminders(
    reminders: reminders,
    cards: cards,
    lastStudied: lastStudied,
    streak: streak,
    now: at ?? now,
  );

  test('nothing is planned until the learner asks', () {
    expect(
      plan(
        const Reminders(),
        cards: [card(now)],
        lastStudied: DateTime(2026, 3, 10),
        streak: 4,
      ),
      isEmpty,
    );
  });

  test('a daily reminder comes at the same time for two weeks', () {
    final planned = plan(daily);
    expect(planned, hasLength(reminderDays));
    expect(planned.first.at, DateTime(2026, 3, 11, 19, 30));
    // Across the days when clocks change in America and Europe.
    for (final reminder in planned) {
      expect((reminder.at.hour, reminder.at.minute), (19, 30));
    }
  });

  test('it skips today when the time passed or the learner studied', () {
    final tomorrow = DateTime(2026, 3, 12, 19, 30);
    expect(plan(daily, at: DateTime(2026, 3, 11, 20)).first.at, tomorrow);
    expect(plan(daily, lastStudied: now).first.at, tomorrow);
  });

  test('it comes only on the chosen days', () {
    final planned = plan(daily.copyWith(days: {1, 5}));
    expect(planned.map((r) => r.at.weekday), [5, 1, 5, 1]);
  });

  test('the streak reminder comes once, on the last day to keep it', () {
    const streakOnly = Reminders(streak: true);
    final yesterday = DateTime(2026, 3, 10, 21);
    final today = plan(streakOnly, lastStudied: yesterday, streak: 4).single;
    expect(today.at.day, 11);
    expect(today.notice.body, contains('4-day streak'));

    expect(plan(streakOnly, lastStudied: now, streak: 5).single.at.day, 12);
    expect(
      plan(streakOnly, lastStudied: DateTime(2026, 3, 8), streak: 5),
      isEmpty,
    );
  });

  test('words are counted as they will be that day', () {
    final planned = plan(
      const Reminders(words: true),
      cards: [card(DateTime(2026, 3, 13)), card(DateTime(2026, 3, 14))],
    );
    expect(planned.first.at.day, 13);
    expect(planned.first.notice.body, '1 word is ready to review.');
    expect(planned[1].notice.body, '2 words are ready to review.');
  });

  test('there is at most one a day', () {
    final planned = plan(
      const Reminders(daily: true, words: true, streak: true),
      cards: [card(DateTime(2026, 3, 13))],
      lastStudied: DateTime(2026, 3, 10),
      streak: 4,
    );
    expect(planned, hasLength(reminderDays));
    expect(planned.take(3).map((r) => r.kind), [
      ReminderKind.streak,
      ReminderKind.daily,
      ReminderKind.words,
    ]);
  });
}
