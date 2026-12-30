import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/hero_card.dart';
import '../../core/widgets/lesson_progress_bar.dart';
import '../../core/widgets/row_badge.dart';
import '../../core/widgets/row_tile.dart';
import '../../core/widgets/squishy_button.dart';
import '../../data/models/models.dart';
import '../../domain/course/lesson_time.dart';

String _size(Lesson lesson) {
  if (lesson.exercises.isEmpty) return 'Still being written';
  final words = lesson.items.length;
  return [
    if (words > 0) '$words ${words == 1 ? 'word' : 'words'}',
    '${lesson.minutes} min',
  ].join(' · ');
}

/// The lesson to do now, in blue.
class CurrentLessonCard extends StatelessWidget {
  const CurrentLessonCard({
    super.key,
    required this.lesson,
    required this.name,
    required this.run,
    required this.onPressed,
  });

  final Lesson lesson;

  /// "Lesson 2" or "Sound stop".
  final String name;
  final LessonRun run;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final progress = run.progress(lesson);
    TextStyle onBlue(TextStyle style) =>
        style.copyWith(color: AppColors.onPrimary);

    return HeroCard(
      children: [
        Text('$name · Now', style: onBlue(AppText.label)),
        const SizedBox(height: AppSpace.md),
        Text(lesson.title, style: onBlue(AppText.heading2)),
        Text(_size(lesson), style: onBlue(AppText.caption)),
        const SizedBox(height: AppSpace.md),
        if (progress > 0) ...[
          LessonProgressBar(value: progress, onBlue: true),
          const SizedBox(height: AppSpace.md),
        ],
        SquishyButton(
          label: progress > 0 ? 'Continue' : 'Start',
          icon: AppIcons.play,
          variant: SquishyVariant.onBlue,
          onPressed: onPressed,
        ),
      ],
    );
  }
}

/// A finished lesson, to play again.
class DoneLessonRow extends StatelessWidget {
  const DoneLessonRow({super.key, required this.lesson, required this.onTap});

  final Lesson lesson;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return RowTile(
      leading: const RowBadge.done(),
      title: lesson.title,
      note: _size(lesson),
      trailing: const AppIcon(
        AppIcons.replay,
        size: 22,
        color: AppColors.primaryText,
        semanticLabel: 'Play again',
      ),
      onTap: onTap,
    );
  }
}

/// A sound stop the learner went past, to do whenever they like.
class OpenLessonRow extends StatelessWidget {
  const OpenLessonRow({super.key, required this.lesson, required this.onTap});

  final Lesson lesson;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return RowTile(
      leading: const RowBadge(AppIcons.headphones),
      title: lesson.title,
      note: _size(lesson),
      onTap: onTap,
    );
  }
}

/// A lesson that opens after the one before it. Tapping it says so.
class LockedLessonRow extends StatelessWidget {
  const LockedLessonRow({super.key, required this.lesson, required this.onTap});

  final Lesson lesson;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return RowTile(
      leading: const RowBadge.locked(),
      title: lesson.title,
      note: _size(lesson),
      muted: true,
      trailing: const SizedBox.shrink(),
      onTap: onTap,
    );
  }
}

/// The live conversation at the end of a unit. Closed until live calls exist
/// (Phase 7 in docs/PLAN.md).
class RoleplayRow extends StatelessWidget {
  const RoleplayRow({super.key, required this.scenario});

  final RoleplayScenario scenario;

  @override
  Widget build(BuildContext context) {
    return RowTile(
      leading: const RowBadge(AppIcons.mic, tone: BadgeTone.coral),
      title: 'Role-play: ${scenario.title}',
      note: 'Live, with Pompon. Coming later.',
      tone: RowTone.coral,
      trailing: const AppIcon(
        AppIcons.lock,
        size: 22,
        color: AppColors.accentText,
        semanticLabel: 'Locked',
      ),
    );
  }
}
