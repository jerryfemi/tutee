import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/course/course_map.dart';
import 'package:tutee/domain/course/lesson_name.dart';
import 'package:tutee/domain/course/next_lesson.dart';

import 'support/app_helpers.dart';

void main() {
  late Syllabus syllabus;
  late Unit unit1;
  setUpAll(() async {
    final content = fileContent();
    syllabus = await content.loadSyllabus();
    unit1 = await content.loadUnit('a1-u01');
  });

  CourseMap course(Set<String> done) => CourseMap.of(syllabus, [
    unit1,
  ], UserProgress(completedLessonIds: done));

  final everyLesson = {for (var i = 1; i <= 5; i++) 'a1-u01-l$i'};

  test('a new learner is on the first unit, and the rest is ahead', () {
    final map = course({});
    expect(map.current.code, CefrLevel.a1);
    expect(map.current.now!.summary.id, 'a1-u01');
    expect(map.levels.map((l) => l.state), [
      CourseState.now,
      for (var i = 0; i < 5; i++) CourseState.later,
    ]);
    expect(map.unitsBefore(map.level(CefrLevel.b1)), 20);
  });

  test('a unit is done when all its lessons are', () {
    expect(course({'a1-u01-l1'}).current.unitsDone, 0);
    final map = course(everyLesson);
    expect(map.current.unitsDone, 1);
    expect(map.current.wordsLearned, unit1.allItems.length);
    expect(map.current.now!.summary.id, 'a1-u02');
    expect(map.unitsBefore(map.level(CefrLevel.a2)), 9);
  });

  test('the place on the road moves with every lesson', () {
    // The exam isn't written, so it doesn't count.
    final units = syllabus.levels.first.units.where((u) => u.isWritten).length;
    expect(course({}).position, 0);
    expect(
      course({'a1-u01-l1'}).position,
      closeTo(1 / unit1.numberedLessons.length / units, 0.001),
    );
    expect(course(everyLesson).position, closeTo(1 / units, 0.001));
  });

  group('with everything that is written', () {
    late List<Unit> written;
    setUpAll(() async {
      final content = fileContent();
      written = [
        for (final level in syllabus.levels)
          for (final unit in level.units)
            if (unit.isWritten) await content.loadUnit(unit.id),
      ];
    });

    /// Every lesson of [levels], done.
    UserProgress after(Iterable<LevelSummary> levels) {
      final ids = {
        for (final level in levels)
          for (final unit in level.units) unit.id,
      };
      return UserProgress(
        completedLessonIds: {
          for (final unit in written)
            if (ids.contains(unit.id))
              for (final lesson in unit.lessons) lesson.id,
        },
      );
    }

    test('finishing a level opens the next, where Home continues too', () {
      for (var i = 0; i < syllabus.levels.length - 1; i++) {
        final progress = after(syllabus.levels.take(i + 1));
        final map = CourseMap.of(syllabus, written, progress);
        final reason = 'after ${syllabus.levels[i].level.code}';
        expect(map.levels[i].state, CourseState.done, reason: reason);
        expect(map.currentIndex, i + 1, reason: reason);
        expect(map.unitsBefore(map.current), 0, reason: reason);
        expect(
          map.current.now!.summary.id,
          NextLesson.find(written, progress)!.unit.id,
          reason: reason,
        );
      }
    });

    test('after the last recorded level, the next one is there but not open', () {
      final a1 = syllabus.levels.first;
      final open = written.where((u) => u.level == a1.level);
      final progress = after([a1]);
      final map = CourseMap.of(syllabus, open.toList(), progress);
      expect(NextLesson.find(open, progress), isNull);
      expect(map.levels.first.state, CourseState.done);
      expect(map.current.code, CefrLevel.a2);
      expect(map.current.now!.summary.id, 'a2-u01');
    });

    test('the last written lesson leads to what is still being written', () {
      final progress = after(syllabus.levels);
      final map = CourseMap.of(syllabus, written, progress);
      expect(NextLesson.find(written, progress), isNull);
      expect(map.current.code, CefrLevel.c2);
      expect(map.current.now!.summary.id, 'c2-u07');
    });

    test('an exam that is not written is not in the way', () {
      final map = CourseMap.of(syllabus, written, const UserProgress());
      expect(map.unitsBefore(map.level(CefrLevel.a2)), 10);
      expect(map.levels.first.units.last.isSkipped, isTrue);
    });
  });

  test('every ability belongs to a unit of its own level', () {
    for (final level in syllabus.levels) {
      expect(level.canDo, isNotEmpty, reason: level.name);
      final units = {for (final unit in level.units) unit.id};
      for (final ability in level.canDo) {
        expect(units, contains(ability.unitId), reason: ability.text);
      }
    }
  });
}
