import '../../data/models/models.dart';

/// What lessons are called. A sound stop has no number, so the lessons around
/// it keep theirs.
extension LessonNames on Unit {
  List<Lesson> get numberedLessons => [
    for (final lesson in lessons)
      if (!lesson.isSoundStop) lesson,
  ];

  /// Its place among the numbered lessons, from 1.
  int numberOf(Lesson lesson) => numberedLessons.indexOf(lesson) + 1;

  /// "Lesson 2", for the start of a line.
  String titleOf(Lesson lesson) =>
      lesson.isSoundStop ? 'Sound stop' : 'Lesson ${numberOf(lesson)}';

  /// "lesson 2", for inside a sentence.
  String nameOf(Lesson lesson) =>
      lesson.isSoundStop ? 'the sound stop' : 'lesson ${numberOf(lesson)}';
}
