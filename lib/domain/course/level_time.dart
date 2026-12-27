import 'course_map.dart';

/// How long the level the learner is on still takes, guessed from the study
/// hours in the syllabus. Only ever this one level: a date for a far-off goal
/// is years away at most paces, and nobody can keep to it.
extension LevelTime on CourseMap {
  /// Null when nobody can say, as for C2.
  int? daysToFinishLevel({required int minutesPerDay}) {
    final until = _hours(currentIndex);
    final before = currentIndex == 0 ? 0.0 : _hours(currentIndex - 1);
    if (until == null || before == null) return null;

    final left = 1 - current.unitsDone / current.units.length;
    return ((until - before) * left * 60 / minutesPerDay).ceil();
  }

  /// From zero to the end of a level: the middle of a range like "60-100".
  double? _hours(int index) {
    final ends = [
      for (final end in levels[index].summary.estimatedHours.split('-'))
        ?double.tryParse(end),
    ];
    return ends.length == 2 ? (ends.first + ends.last) / 2 : null;
  }
}
