import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/widgets/pompon/crowd.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/stat_tile.dart';
import '../../core/widgets/week_row.dart';
import '../../core/widgets/word_chip.dart';
import '../../domain/streak.dart';
import '../streak/streak_screen.dart';

/// What comes after a lesson: result tiles, the week, and every version of the
/// streak screen.
class FinishPiecesDemo extends HookWidget {
  const FinishPiecesDemo({super.key});

  static const _days = {
    StreakKind.first: 1,
    StreakKind.ordinary: 4,
    StreakKind.milestone: 100,
    StreakKind.welcomeBack: 1,
  };

  static const _words = [
    'Salut',
    'Merci',
    'Pardon',
    'Ça va ?',
    'Enchanté',
    'À bientôt !',
  ];

  @override
  Widget build(BuildContext context) {
    final kind = useState(StreakKind.ordinary);
    final turn = useState(0);
    final results = useState(0);
    const week = [true, true, false, true, false, false, false];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpace.phoneGutter),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          child: Crowd(
            key: ValueKey(results.value),
            height: 200,
            things: [
              for (final word in _words) WordChip(word, onPressed: () {}),
            ],
          ),
        ),
        const SizedBox(height: AppSpace.md),
        StatRow(key: ValueKey((#stats, results.value)), const [
          ('6', 'new words'),
          ('92%', 'right first time'),
        ]),
        const SizedBox(height: AppSpace.md),
        SquishyButton(label: 'Gather', onPressed: () => results.value++),
        const SizedBox(height: AppSpace.md),
        const WeekRow(studied: week),
        const SizedBox(height: AppSpace.md),
        Wrap(
          spacing: AppSpace.sm,
          children: [
            for (final k in StreakKind.values)
              ChoiceChip(
                label: Text(k.name),
                selected: kind.value == k,
                onSelected: (_) => kind.value = k,
                shape: const StadiumBorder(),
              ),
          ],
        ),
        const SizedBox(height: AppSpace.sm),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: SizedBox(
            height: 760,
            child: StreakScreen(
              key: ValueKey((kind.value, turn.value)),
              streak: StreakDay(
                kind: kind.value,
                days: _days[kind.value]!,
                best: 13,
                week: week,
                today: 3,
              ),
              onDone: () => turn.value++,
            ),
          ),
        ),
      ],
    );
  }
}
