import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme.dart';
import '../../../core/icons/app_icons.dart';
import '../../../core/widgets/bottom_panel.dart';
import '../../../core/widgets/fill_or_scroll.dart';
import '../../../core/widgets/pompon/pompon.dart';
import '../../../core/widgets/pompon/standing_pompon.dart';
import '../../../core/widgets/size_to_space.dart';
import '../../../core/widgets/speech_bubble.dart';
import '../../../core/widgets/squishy_button.dart';
import '../../../core/widgets/tag.dart';
import '../../../data/models/models.dart';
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
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppLayout.lesson),
          child: FillOrScroll(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpace.phoneGutter),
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
                          child: Tag(
                            '${unit.level.code} · Unit ${unit.number}',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Expanded(child: _Invitation()),
                BottomPanel(
                  child: SafeArea(
                    top: false,
                    child: _About(unit: unit, lesson: lesson, onStart: onStart),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Invitation extends StatelessWidget {
  const _Invitation();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpace.xxxl),
          child: SpeechBubble.line(
            'On y va ?',
            'Shall we?',
            tail: BubbleTail.right,
          ),
        ),
        const SizedBox(height: AppSpace.md),
        SizeToSpace(
          min: 120,
          max: 220,
          builder: (height) => ExcludeSemantics(
            child: StandingPompon(height: height, reaction: PomponReaction.wave),
          ),
        ),
      ],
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
        LessonFact(AppIcons.book, words == 1 ? '1 new word' : '$words new words'),
      if (lesson.exercises.any((e) => e.isSpoken))
        const LessonFact(AppIcons.mic, 'You speak'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Lesson ${unit.lessons.indexOf(lesson) + 1} of '
          '${unit.lessons.length}',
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
