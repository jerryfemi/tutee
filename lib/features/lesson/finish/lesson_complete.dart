import 'package:flutter/material.dart';

import '../../../app/theme.dart';
import '../../../core/icons/app_icons.dart';
import '../../../core/widgets/celebration.dart';
import '../../../core/widgets/squishy_button.dart';
import '../../../core/widgets/stat_tile.dart';
import '../../../core/widgets/text_link.dart';
import '../../../core/widgets/word_chip.dart';
import '../../../data/models/models.dart';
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
    return Celebration(
      title: 'Bravo !',
      message: lesson.outcome ?? 'Lesson complete.',
      confetti: true,
      child: _Results(result: result, onNext: onNext, onDone: onDone),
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
        StatRow(stats),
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
