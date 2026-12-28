import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/course/course_map.dart';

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
    expect(map.unitsBefore(map.level(CefrLevel.b1)), 22);
  });

  test('a unit is done when all its lessons are', () {
    expect(course({'a1-u01-l1'}).current.unitsDone, 0);
    final map = course(everyLesson);
    expect(map.current.unitsDone, 1);
    expect(map.current.wordsLearned, unit1.allItems.length);
    expect(map.current.now!.summary.id, 'a1-u02');
    expect(map.unitsBefore(map.level(CefrLevel.a2)), 10);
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
