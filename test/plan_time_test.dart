import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/core/text/time_text.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/course/course_map.dart';
import 'package:tutee/features/plan/plan_words.dart';

LevelSummary _level(CefrLevel level, String hours, {int units = 2}) =>
    LevelSummary(
      level: level,
      name: level.code,
      description: '',
      estimatedHours: hours,
      units: [
        for (var i = 1; i <= units; i++)
          UnitSummary(
            id: '${level.code}-$i',
            number: i,
            title: '',
            focus: '',
          ),
      ],
    );

final _syllabus = Syllabus(
  levels: [
    _level(CefrLevel.a1, '60-100'),
    _level(CefrLevel.a2, '160-200'),
    _level(CefrLevel.c2, 'varies'),
  ],
);

/// The road after finishing the units in [done].
CourseMap _after(List<String> done) => CourseMap.of(
  _syllabus,
  [
    for (final id in done)
      Unit(
        id: id,
        level: CefrLevel.a1,
        number: 1,
        title: '',
        goals: const [],
        lessons: [Lesson(id: id, title: '', items: const [], exercises: const [])],
      ),
  ],
  UserProgress(completedLessonIds: done.toSet()),
);

String? _next(List<String> done, int minutes) =>
    _after(done).nextLevelWith(LearnerPlan(minutesPerDay: minutes));

void main() {
  test('minutes in words', () {
    expect(minutesInWords(0), '0 minutes');
    expect(minutesInWords(1), '1 minute');
    expect(minutesInWords(20), '20 minutes');
    expect(minutesInWords(60), '1 hour');
    expect(minutesInWords(85), '1 hour 25 minutes');
    expect(minutesInWords(120), '2 hours');
  });

  test('a guess uses the unit people would use', () {
    expect(aboutDays(1), 'about 1 week');
    expect(aboutDays(69), 'about 10 weeks');
    expect(aboutDays(70), 'about 2 months');
    expect(aboutDays(729), 'about 24 months');
    expect(aboutDays(730), 'about 2 years');
  });

  test('a new learner sees the time to A1 at each pace', () {
    expect(
      [for (final minutes in [10, 20, 30, 60, 120]) _next([], minutes)],
      [
        'A1 in about 16 months',
        'A1 in about 8 months',
        'A1 in about 5 months',
        'A1 in about 3 months',
        'A1 in about 6 weeks',
      ],
    );
  });

  test('finished units make it shorter, and then comes the next level', () {
    expect(_next(['A1-1'], 60), 'A1 in about 6 weeks');
    // Only the hours after A1, not all of them from zero.
    expect(_next(['A1-1', 'A1-2'], 60), 'A2 in about 3 months');
  });

  test('no guess when the syllabus has none', () {
    expect(_next(['A1-1', 'A1-2', 'A2-1', 'A2-2'], 60), isNull);
  });
}
