import '../data/models/models.dart';
import 'srs/due_cards.dart';

enum ReminderKind { streak, words, daily }

/// One nudge to send later.
class PlannedReminder {
  const PlannedReminder(this.kind, this.at, {this.count = 0});

  final ReminderKind kind;
  final DateTime at;

  /// Words to review, or the days of the streak.
  final int count;
}

/// Plans this many days. Opening the app plans again, so someone who stopped
/// coming back is left alone after this.
const reminderDays = 14;

/// The nudges to send if the learner doesn't open the app again. At most one a
/// day, and none on a day they studied.
List<PlannedReminder> planReminders({
  required Reminders reminders,
  required List<VocabCard> cards,
  required DateTime? lastStudied,
  required int streak,
  required DateTime now,
}) {
  PlannedReminder? on(int daysAhead) {
    // The calendar's days, so it stays the same time when the clocks change.
    DateTime at(int days, int minute) =>
        DateTime(now.year, now.month, now.day + days, 0, minute);
    final time = at(daysAhead, reminders.minuteOfDay);
    if (!time.isAfter(now)) return null;

    final studied = lastStudied;
    if (studied != null && _isSameDay(studied, time)) return null;

    final isLastChance =
        studied != null &&
        _isSameDay(
          DateTime(studied.year, studied.month, studied.day + 1),
          time,
        );
    if (reminders.streak && streak > 0 && isLastChance) {
      return PlannedReminder(ReminderKind.streak, time, count: streak);
    }
    final due = dueCards(cards, time).length;
    if (reminders.words && due > 0) {
      return PlannedReminder(ReminderKind.words, time, count: due);
    }
    if (reminders.daily && reminders.days.contains(time.weekday)) {
      return PlannedReminder(ReminderKind.daily, time);
    }
    return null;
  }

  return [for (var i = 0; i < reminderDays; i++) ?on(i)];
}

bool _isSameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;
