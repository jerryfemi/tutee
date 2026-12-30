import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme.dart';
import '../../../core/icons/app_icons.dart';
import '../../../core/widgets/page_top.dart';
import '../../../core/widgets/pompon/pompon.dart';
import '../../../core/widgets/pompon/standing_pompon.dart';
import '../../../core/widgets/size_to_space.dart';
import '../../../core/widgets/speech_bubble.dart';
import '../../../core/widgets/squishy_button.dart';
import '../../../core/widgets/stage_and_panel.dart';
import '../../../core/widgets/tag.dart';
import '../../../data/models/models.dart';
import '../../../domain/course/lesson_name.dart';
import '../../../domain/course/lesson_time.dart';
import 'lesson_fact.dart';
import 'lesson_words.dart';

/// Before a lesson: what it is about, how long it takes, and its words.
class LessonIntro extends StatelessWidget {
  const LessonIntro({
    super.key,
    required this.unit,
    required this.lesson,
    required this.onStart,
  });

  final Unit unit;
  final Lesson lesson;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.primarySoft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SafeArea(
            bottom: false,
            child: PageTop(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SquishyIconButton(
                    icon: AppIcons.back,
                    label: 'Back',
                    size: AppSpace.minTouch,
                    onPressed: () => context.pop(),
                  ),
                  const SizedBox(width: AppSpace.sm),
                  Flexible(
                    child: Tag('${unit.level.code} · Unit ${unit.number}'),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            // The header is under the status bar already.
            child: MediaQuery.removePadding(
              context: context,
              removeTop: true,
              child: StageAndPanel(
                stage: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpace.xl,
                    ),
                    child: SpeechBubble.line(
                      'On y va ?',
                      'Shall we?',
                      tail: BubbleTail.right,
                    ),
                  ),
                  const SizedBox(height: AppSpace.xl),
                  SizeToSpace(
                    min: 120,
                    max: ScreenSize.of(context).tallestPompon,
                    builder: (height) => ExcludeSemantics(
                      child: StandingPompon(
                        height: height,
                        reaction: PomponReaction.wave,
                      ),
                    ),
                  ),
                ],
                panel: _About(unit: unit, lesson: lesson, onStart: onStart),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _About extends StatelessWidget {
  const _About({
    required this.unit,
    required this.lesson,
    required this.onStart,
  });

  final Unit unit;
  final Lesson lesson;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final words = lesson.items.length;
    final facts = [
      LessonFact(AppIcons.clock, '${lesson.minutes} min'),
      if (words > 0)
        LessonFact(
          AppIcons.book,
          words == 1 ? '1 new word' : '$words new words',
        ),
      if (lesson.exercises.any((e) => e.isSpoken))
        const LessonFact(AppIcons.mic, 'You speak'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          lesson.isSoundStop
              ? 'Sound stop'
              : '${unit.titleOf(lesson)} of ${unit.numberedLessons.length}',
          style: AppText.label.copyWith(color: AppColors.primaryText),
        ),
        Semantics(
          header: true,
          child: Text(lesson.title, style: AppText.heading2),
        ),
        if (lesson.outcome case final outcome?)
          Text(
            outcome,
            style: AppText.note.copyWith(color: AppColors.textMuted),
          ),
        const SizedBox(height: AppSpace.md),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpace.sm,
            children: [for (final fact in facts) Expanded(child: fact)],
          ),
        ),
        if (words > 0) ...[
          const SizedBox(height: AppSpace.sm),
          LessonWords(lesson.items),
        ],
        const SizedBox(height: AppSpace.md),
        SquishyButton(
          label: 'Start lesson',
          icon: AppIcons.play,
          onPressed: onStart,
        ),
      ],
    );
  }
}
