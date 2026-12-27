import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../app/theme.dart';
import '../../../core/icons/app_icons.dart';
import '../../../core/text/french_text.dart';
import '../../../core/widgets/confetti.dart';
import '../../../core/widgets/fill_or_scroll.dart';
import '../../../core/widgets/pompon/pompon.dart';
import '../../../core/widgets/pompon/standing_pompon.dart';
import '../../../core/widgets/size_to_space.dart';
import '../../../core/widgets/squishy_button.dart';
import '../../../core/widgets/stat_tile.dart';
import '../../../core/widgets/text_link.dart';
import '../../../core/widgets/word_chip.dart';
import '../../../data/models/models.dart';
import '../drill_layout.dart';
import 'lesson_result.dart';

/// Pompon celebrates, and the learner sees what they did.
class LessonComplete extends StatelessWidget {
  const LessonComplete({
    super.key,
    required this.result,
    required this.onNext,
    required this.onDone,
  });

  final LessonResult result;

  /// Null when there is no next lesson to play.
  final VoidCallback? onNext;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final lesson = result.lesson;
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light,
      child: ColoredBox(
        color: AppColors.primary,
        child: Stack(
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: AppLayout.lesson),
                child: FillOrScroll(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: SafeArea(
                          bottom: false,
                          child: _Cheer(outcome: lesson.outcome),
                        ),
                      ),
                      LessonSheet(
                        child: SafeArea(
                          top: false,
                          child: _Results(
                            result: result,
                            onNext: onNext,
                            onDone: onDone,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const Positioned.fill(
              child: Confetti(background: AppColors.primary),
            ),
          ],
        ),
      ),
    );
  }
}

class _Cheer extends StatelessWidget {
  const _Cheer({required this.outcome});

  final String? outcome;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpace.phoneGutter,
        AppSpace.xl,
        AppSpace.phoneGutter,
        0,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            'Bravo !'.withFrenchSpacing,
            style: AppText.display.copyWith(color: AppColors.onPrimary),
          ),
          Text(
            outcome ?? 'Lesson complete.',
            style: AppText.title.copyWith(color: AppColors.onPrimary),
            textAlign: TextAlign.center,
          ),
          // Room for his hair when he jumps for joy.
          const SizedBox(height: AppSpace.xxxl),
          SizeToSpace(
            min: 120,
            max: 240,
            builder: (height) => ExcludeSemantics(
              child: StandingPompon(
                height: height,
                reaction: PomponReaction.happy,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Results extends StatelessWidget {
  const _Results({
    required this.result,
    required this.onNext,
    required this.onDone,
  });

  final LessonResult result;
  final VoidCallback? onNext;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final items = result.lesson.items;
    final stats = [
      if (items.isNotEmpty)
        ('${items.length}', result.isNew ? 'new words' : 'words'),
      ('${result.minutes} min', 'of French'),
      if (result.score case final score?) ('$score%', 'right first time'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, (value, label)) in stats.indexed) ...[
                if (i > 0) const SizedBox(width: AppSpace.sm),
                Expanded(
                  child: StatTile(value: value, label: label),
                ),
              ],
            ],
          ),
        ),
        if (result.isNew && items.isNotEmpty) ...[
          const SizedBox(height: AppSpace.lg),
          Text('Back for review tomorrow', style: AppText.label),
          const SizedBox(height: AppSpace.sm),
          _ReviewWords(items),
        ],
        const SizedBox(height: AppSpace.lg),
        if (onNext != null) ...[
          SquishyButton(
            label: 'Next lesson',
            icon: AppIcons.next,
            onPressed: onNext,
          ),
          const SizedBox(height: AppSpace.xs),
          TextLink('Done for today', onPressed: onDone),
        ] else
          SquishyButton(label: 'Done for today', onPressed: onDone),
      ],
    );
  }
}

/// The first few words, and how many more there are.
class _ReviewWords extends StatelessWidget {
  const _ReviewWords(this.items);

  final List<LessonItem> items;

  static const _shown = 2;

  @override
  Widget build(BuildContext context) {
    final more = items.length - _shown;
    return Wrap(
      spacing: AppSpace.sm,
      runSpacing: AppSpace.sm,
      children: [
        for (final item in items.take(_shown)) WordChip(item.french),
        if (more > 0) WordChip('+$more'),
      ],
    );
  }
}
