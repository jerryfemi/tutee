import 'dart:math';

import '../../data/models/models.dart';
import 'lesson_name.dart';

/// Where something on the road is for the learner.
enum CourseState { done, now, later }

/// The whole road, with the learner's place on it.
class CourseMap {
  const CourseMap._({
    required this.levels,
    required this.currentIndex,
    required this.progress,
  });

  factory CourseMap.of(
    Syllabus syllabus,
    List<Unit> open,
    UserProgress progress,
  ) {
    final byId = {for (final unit in open) unit.id: unit};
    bool isDone(UnitSummary unit) => byId[unit.id]?.isDoneIn(progress) ?? false;

    final units = [for (final level in syllabus.levels) ...level.units];
    bool isWritten(UnitSummary unit) =>
        unit.isWritten && (byId[unit.id]?.lessons.isNotEmpty ?? true);
    final lastWritten = units.lastIndexWhere(isWritten);
    final skipped = {
      for (final unit in units.take(lastWritten + 1))
        if (!isWritten(unit)) unit.id,
    };

    final current = units
        .where((unit) => !isDone(unit) && !skipped.contains(unit.id))
        .firstOrNull;
    final levels = [
      for (final level in syllabus.levels)
        LevelProgress(
          level,
          [
            for (final unit in level.units)
              UnitProgress(
                unit,
                switch (unit) {
                  _ when isDone(unit) => CourseState.done,
                  _ when unit == current => CourseState.now,
                  _ => CourseState.later,
                },
                words: byId[unit.id]?.allItems.length ?? 0,
                share: byId[unit.id]?.shareDoneIn(progress) ?? 0,
                isSkipped: skipped.contains(unit.id),
              ),
          ],
        ),
    ];
    final here = levels.indexWhere((l) => l.state != CourseState.done);
    return CourseMap._(
      levels: levels,
      currentIndex: here < 0 ? levels.length - 1 : here,
      progress: progress,
    );
  }

  /// In order, from A1.
  final List<LevelProgress> levels;

  /// The level the learner is on. The last one when the road is finished.
  final int currentIndex;
  final UserProgress progress;

  LevelProgress get current => levels[currentIndex];

  /// How far along the road the learner is, counted in levels: 1.5 is halfway
  /// from the second to the third.
  double get position =>
      min(currentIndex + current.share, levels.length - 1);

  LevelProgress level(CefrLevel level) =>
      levels.firstWhere((l) => l.code == level);

  /// Units still to do before [target] opens.
  int unitsBefore(LevelProgress target) => levels
      .take(max(0, levels.indexOf(target)))
      .fold(0, (sum, l) => sum + l.unitsLeft);
}

class LevelProgress {
  const LevelProgress(this.summary, this.units);

  final LevelSummary summary;
  final List<UnitProgress> units;

  CefrLevel get code => summary.level;

  /// Whether it has anything to play yet. Until then it says "Soon".
  bool get isAvailable => units.any((u) => u.summary.isAvailable);

  CourseState get state => switch (this) {
    _ when unitsLeft == 0 => CourseState.done,
    _ when now != null => CourseState.now,
    _ => CourseState.later,
  };

  /// The unit the learner is on, when it is in this level.
  UnitProgress? get now =>
      units.where((u) => u.state == CourseState.now).firstOrNull;

  int get unitsDone => units.where((u) => u.state == CourseState.done).length;

  int get unitsLeft => units
      .where((u) => u.state != CourseState.done && !u.isSkipped)
      .length;

  /// How much of it is done, from 0 to 1. Every unit counts the same.
  double get share {
    final open = units.where((u) => !u.isSkipped);
    if (open.isEmpty) return 0;
    return open.fold(0.0, (sum, u) => sum + u.share) / open.length;
  }

  int get wordsLearned => units
      .where((u) => u.state == CourseState.done)
      .fold(0, (sum, u) => sum + u.words);

  bool can(CanDo ability) => units.any(
    (u) => u.summary.id == ability.unitId && u.state == CourseState.done,
  );
}

class UnitProgress {
  const UnitProgress(
    this.summary,
    this.state, {
    required this.words,
    required this.share,
    this.isSkipped = false,
  });

  final UnitSummary summary;
  final CourseState state;

  /// How many words and phrases it teaches. 0 until it is written.
  final int words;

  /// How many of its lessons are done, from 0 to 1.
  final double share;

  /// Not written yet, while units after it are, such as a practice exam. The
  /// learner goes past it.
  final bool isSkipped;
}

/// Sound stops never hold a unit back: one can be added after a learner has
/// finished the unit.
extension UnitDone on Unit {
  bool isDoneIn(UserProgress progress) =>
      lessons.isNotEmpty && lessonsDoneIn(progress) == numberedLessons.length;

  double shareDoneIn(UserProgress progress) => numberedLessons.isEmpty
      ? 0
      : lessonsDoneIn(progress) / numberedLessons.length;

  int lessonsDoneIn(UserProgress progress) => numberedLessons
      .where((l) => progress.completedLessonIds.contains(l.id))
      .length;

  /// Whether [lesson] is a sound stop that wasn't done, with a later lesson
  /// finished already. It stays open, but isn't the next thing to do.
  bool isSkipped(Lesson lesson, UserProgress progress) =>
      lesson.isSoundStop &&
      !progress.completedLessonIds.contains(lesson.id) &&
      lessons
          .skip(lessons.indexOf(lesson) + 1)
          .any((l) => progress.completedLessonIds.contains(l.id));
}
