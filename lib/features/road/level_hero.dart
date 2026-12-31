import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/hero_card.dart';
import '../../core/widgets/lesson_progress_bar.dart';
import '../../core/widgets/pompon/pompon.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import '../../core/widgets/squishy_button.dart';
import '../../domain/course/course_map.dart';

/// The top of a level: finished in mint, current in blue, later in white.
class LevelHero extends StatelessWidget {
  const LevelHero({
    super.key,
    required this.level,
    required this.opensAfter,
    required this.onContinue,
  });

  final LevelProgress level;

  /// The level before this one. Null for A1.
  final LevelProgress? opensAfter;

  /// Null when there is no lesson to play in it yet.
  final VoidCallback? onContinue;

  @override
  Widget build(BuildContext context) {
    return switch (level.state) {
      CourseState.done => HeroCard(
        color: AppColors.successSoft,
        children: [
          _LevelName(
            level: level,
            label: 'Finished',
            labelColor: AppColors.successText,
            side: const Padding(
              padding: EdgeInsets.only(top: AppSpace.lg),
              child: StandingPompon(
                height: 104,
                reaction: PomponReaction.happy,
              ),
            ),
          ),
          const SizedBox(height: AppSpace.lg),
          Row(
            children: [
              Expanded(child: _Stat('${level.unitsDone}', 'units done')),
              const SizedBox(width: AppSpace.sm),
              Expanded(child: _Stat('${level.wordsLearned}', 'words learned')),
            ],
          ),
        ],
      ),
      CourseState.now => HeroCard(
        children: [
          _LevelName(
            level: level,
            label: "You're here",
            color: AppColors.onPrimary,
            labelColor: AppColors.onPrimary,
            side: const Padding(
              padding: EdgeInsets.only(top: AppSpace.lg),
              child: StandingPompon(height: 104),
            ),
          ),
          const SizedBox(height: AppSpace.lg),
          LessonProgressBar(
            value: level.unitsDone / level.units.length,
            label: 'Level progress',
            onBlue: true,
          ),
          const SizedBox(height: AppSpace.sm),
          Text(
            'Unit ${level.now!.summary.number} of ${level.units.length} · '
            '${level.now!.summary.title}',
            style: AppText.label.copyWith(color: AppColors.onPrimary),
          ),
          if (!level.isAvailable) ...[
            const SizedBox(height: AppSpace.sm),
            Text(
              _stillRecording,
              style: AppText.note.copyWith(color: AppColors.onPrimary),
            ),
          ],
          if (onContinue != null) ...[
            const SizedBox(height: AppSpace.lg),
            SquishyButton(
              label: 'Continue',
              icon: AppIcons.play,
              variant: SquishyVariant.onBlue,
              onPressed: onContinue,
            ),
          ],
        ],
      ),
      CourseState.later => HeroCard(
        color: AppColors.surface,
        children: [
          _LevelName(
            level: level,
            label: level.isAvailable ? 'Coming up' : 'Coming soon',
            labelColor: AppColors.textMuted,
            side: const _Lock(),
          ),
          const SizedBox(height: AppSpace.lg),
          Text(
            level.isAvailable
                ? 'Opens after ${opensAfter?.code.code ?? 'the start'}. '
                      'You can look around now.'
                : '$_stillRecording You can look around now.',
            style: AppText.note.copyWith(color: AppColors.textMuted),
          ),
        ],
      ),
    };
  }
}

const _stillRecording = 'Pompon is still recording this level.';

class _LevelName extends StatelessWidget {
  const _LevelName({
    required this.level,
    required this.label,
    required this.labelColor,
    this.color = AppColors.text,
    required this.side,
  });

  final LevelProgress level;
  final String label;
  final Color labelColor;
  final Color color;
  final Widget side;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: AppText.label.copyWith(color: labelColor)),
              Text(
                level.code.code,
                style: AppText.display.copyWith(color: color),
              ),
              Text(
                level.summary.name,
                style: AppText.frenchSmall.copyWith(color: color),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpace.sm),
        ExcludeSemantics(child: side),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.value, this.label);

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Container(
        padding: const EdgeInsets.all(AppSpace.md),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: AppText.heading2.copyWith(color: AppColors.successText),
            ),
            Text(
              label,
              style: AppText.caption.copyWith(color: AppColors.textMuted),
            ),
          ],
        ),
      ),
    );
  }
}

class _Lock extends StatelessWidget {
  const _Lock();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      decoration: const BoxDecoration(
        color: AppColors.primarySoft,
        shape: BoxShape.circle,
      ),
      child: const AppIcon(
        AppIcons.lock,
        size: 26,
        color: AppColors.primaryText,
      ),
    );
  }
}
