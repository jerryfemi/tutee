import '../data/models/user_progress.dart';

enum StreakKind {
  /// The first finished lesson ever.
  first,
  ordinary,

  /// One of [streakMilestones].
  milestone,

  /// Day 1 again, after a break.
  welcomeBack,
}

const streakMilestones = {3, 7, 14, 30, 50, 100, 365};

/// Whether the learner studied on each day of this week, from Monday.
List<bool> studyWeek(UserProgress progress, DateTime now) {
  final monday = now.day - (now.weekday - 1);
  return [
    for (var i = 0; i < 7; i++)
      progress.studiedOn(DateTime(now.year, now.month, monday + i)),
  ];
}

/// What the streak screen shows for a new day of study.
class StreakDay {
  const StreakDay({
    required this.kind,
    required this.days,
    required this.best,
    required this.week,
    required this.today,
  });

  /// Null when [before] already had a lesson that day: the streak is
  /// celebrated once a day.
  static StreakDay? after(
    UserProgress before,
    UserProgress after, {
    required DateTime now,
  }) {
    if (before.studiedOn(now)) return null;
    final days = after.streakDays;
    return StreakDay(
      kind: switch (days) {
        _ when before.lastStudyDate == null => StreakKind.first,
        1 => StreakKind.welcomeBack,
        _ when streakMilestones.contains(days) => StreakKind.milestone,
        _ => StreakKind.ordinary,
      },
      days: days,
      best: after.longestStreak,
      week: studyWeek(after, now),
      today: now.weekday - 1,
    );
  }

  final StreakKind kind;
  final int days;
  final int best;

  /// Whether the learner studied on each day of this week, from Monday.
  final List<bool> week;

  /// Today's place in [week].
  final int today;
}
