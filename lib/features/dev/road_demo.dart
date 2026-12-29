import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/squishy_button.dart';
import '../../data/models/models.dart';
import '../../domain/course/course_map.dart';
import '../road/here_card.dart';
import '../road/road_map.dart';

/// The road, and Pompon walking to a new level.
class RoadDemo extends HookWidget {
  const RoadDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final here = useState(1);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ColoredBox(
          color: AppColors.primarySoft,
          child: RoadMap(
            key: ValueKey(here.value),
            course: roadAt(here.value),
            from: here.value - 1,
            onLevel: (_) {},
          ),
        ),
        const SizedBox(height: AppSpace.md),
        SquishyButton(
          label: 'Next level',
          icon: AppIcons.next,
          onPressed: () => here.value = here.value % 5 + 1,
        ),
        const SizedBox(height: AppSpace.md),
        HereCard(
          level: roadAt(here.value).current,
          onLook: () {},
          onContinue: () {},
        ),
      ],
    );
  }
}

/// A made-up course of one lesson per level, finished up to [stop].
CourseMap roadAt(int stop) {
  final units = [
    for (final level in CefrLevel.values)
      Unit(
        id: level.name,
        level: level,
        number: 1,
        title: level.title,
        goals: const [],
        lessons: [
          Lesson(
            id: level.name,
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
              ),
            ],
          ),
      ],
    ),
    units,
    UserProgress(
      completedLessonIds: {
        for (final level in CefrLevel.values.take(stop)) level.name,
      },
    ),
  );
}
