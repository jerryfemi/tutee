import '../../domain/practice/practice_book.dart';
import '../../domain/practice/practice_theme.dart';
import 'practice_words.dart';

/// One day of Pompon's week, as the calendar shows it.
class PlannedDay {
  const PlannedDay(
    this.name,
    this.theme, {
    required this.note,
    this.isToday = false,
    this.isDone = false,
    this.canStart = true,
  });

  /// "Monday".
  final String name;
  final PracticeTheme theme;

  /// How long it takes, or what opens it.
  final String note;
  final bool isToday;

  /// Today's pick is finished. Practising it again is fine.
  final bool isDone;
  final bool canStart;
}

/// The week around today. Today has Pompon's pick, which can differ from his
/// plan; the other days have the plan.
List<PlannedDay> plannedWeek(PracticeBook book) {
  final now = book.now;
  return [
    for (var weekday = 1; weekday <= DateTime.daysPerWeek; weekday++)
      _day(
        book,
        DateTime(now.year, now.month, now.day + weekday - now.weekday),
        isToday: weekday == now.weekday,
      ),
  ];
}

PlannedDay _day(PracticeBook book, DateTime day, {required bool isToday}) {
  final planned = PracticeTheme.plannedFor(day);
  final theme = isToday ? book.pick ?? planned : planned;
  final isDone = isToday && book.pickIsDone;
  return PlannedDay(
    dayName(day),
    theme,
    note: isDone ? 'Done for today' : _note(book, theme),
    isToday: isToday,
    isDone: isDone,
    canStart: book.isOpen(theme),
  );
}

String _note(PracticeBook book, PracticeTheme theme) {
  if (book.isOpen(theme)) return '${book.minutesFor(theme)} min';
  if (theme == PracticeTheme.mistakes) return 'Nothing to fix';
  return switch (book.opensIn(theme)) {
    final lesson? => 'Opens in $lesson',
    null => 'Coming soon',
  };
}
