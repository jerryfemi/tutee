import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/text/french_text.dart';
import '../../core/widgets/lesson_progress_bar.dart';
import '../../core/widgets/page_header.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import '../../core/widgets/tag.dart';
import '../../data/models/models.dart';

/// The soft blue top of a unit: what it is about and how much is done.
class UnitHeader extends StatelessWidget {
  const UnitHeader({super.key, required this.unit, required this.lessonsDone});

  final Unit unit;
  final int lessonsDone;

  @override
  Widget build(BuildContext context) {
    final lessons = unit.lessons.length;
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(AppRadius.xl),
        ),
      ),
      child: Column(
        children: [
          PageHeader('Unit ${unit.number}', trailing: Tag(unit.level.code)),
          Padding(
            padding: const EdgeInsets.only(
              left: AppSpace.phoneGutter,
              right: AppSpace.md,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: AppSpace.xl),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            unit.title.withFrenchSpacing,
                            style: AppText.heading1,
                          ),
                        ),
                        const SizedBox(height: AppSpace.sm),
                        Text(
                          unit.summary ?? unit.goals.firstOrNull ?? '',
                          style: AppText.note.copyWith(
                            color: AppColors.textMuted,
                          ),
                        ),
                        const SizedBox(height: AppSpace.md),
                        LessonProgressBar(
                          value: lessonsDone / lessons,
                          label: 'Unit progress',
                        ),
                        const SizedBox(height: AppSpace.sm),
                        Text(
                          '$lessonsDone of $lessons lessons',
                          style: AppText.label.copyWith(
                            color: AppColors.primaryText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: AppSpace.md),
                const ExcludeSemantics(child: StandingPompon(height: 150)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
