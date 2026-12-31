import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/squishy_button.dart';
import '../../data/models/models.dart';
import '../../domain/course/course_map.dart';
import '../road/here_card.dart';
import '../road/road_map.dart';

/// The road, and Pompon walking on after a lesson or to a new level.
class RoadDemo extends HookWidget {
  const RoadDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final lessons = useState(_perLevel);
    final before = useState(0.0);
    final course = roadAfter(lessons.value);
    void finish(int more) {
      before.value = course.position;
      lessons.value += more;
      if (lessons.value >= _perLevel * CefrLevel.values.length) {
        lessons.value = 0;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ColoredBox(
          color: AppColors.primarySoft,
          child: RoadMap(
            key: ValueKey(lessons.value),
            course: course,
            from: before.value,
            onLevel: (_) {},
          ),
        ),
        const SizedBox(height: AppSpace.md),
        SquishyButton(
          label: 'Next lesson',
          icon: AppIcons.next,
          onPressed: () => finish(1),
        ),
        const SizedBox(height: AppSpace.md),
        SquishyButton(
          label: 'Next level',
          icon: AppIcons.next,
          onPressed: () => finish(_perLevel - lessons.value % _perLevel),
        ),
        const SizedBox(height: AppSpace.md),
        HereCard(level: course.current, onLook: () {}, onContinue: () {}),
      ],
    );
  }
}

const _perLevel = 4;

/// A made-up course of four lessons per level, with the first [lessons] done.
CourseMap roadAfter(int lessons) {
  final units = [
    for (final level in CefrLevel.values)
      Unit(
        id: level.name,
        level: level,
        number: 1,
        title: level.title,
        goals: const [],
        lessons: [
          for (var i = 0; i < _perLevel; i++)
            Lesson(
              id: '${level.name}-$i',
              title: level.title,
              items: const [],
              exercises: const [],
            ),
        ],
      ),
  ];
  return CourseMap.of(
    Syllabus(
      levels: [
        for (final unit in units)
          LevelSummary(
            level: unit.level,
            name: unit.title,
            description: '',
            estimatedHours: '',
            units: [
              UnitSummary(
                id: unit.id,
                number: 1,
                title: unit.title,
                focus: '',
                contentPath: '',
                isRecorded: true,
              ),
            ],
          ),
      ],
    ),
    units,
    UserProgress(
      completedLessonIds: {
        for (final unit in units)
          for (final lesson in unit.lessons) lesson.id,
      }.take(lessons).toSet(),
    ),
  );
}
