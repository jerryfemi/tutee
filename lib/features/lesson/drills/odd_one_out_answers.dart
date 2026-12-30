import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../app/course_providers.dart';
import '../../../app/theme.dart';
import '../../../core/widgets/word_pick_tile.dart';
import '../../../data/models/models.dart';
import '../../../domain/drills/mix.dart';
import 'choice_answers.dart';

/// Words two by two, each with its own sound. Tap the one that doesn't belong.
class OddOneOutAnswers extends HookConsumerWidget {
  const OddOneOutAnswers({
    super.key,
    required this.exercise,
    required this.onAnswer,
  });

  final OddOneOutExercise exercise;
  final ValueChanged<AnswerGrade> onAnswer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final order = useMemoized(() => mix(exercise.options, random: Random()));
    final picked = useState<String?>(null);
    final recordings = ref.watch(wordRecordingsProvider).value;

    Widget tile(String word) => WordPickTile(
      word,
      audio: recordings?[word],
      state: optionState(exercise, word, picked: picked.value),
      onPressed: picked.value != null
          ? null
          : () {
              picked.value = word;
              onAnswer(exercise.grade(word));
            },
    );

    return Column(
      children: [
        for (var i = 0; i < order.length; i += 2) ...[
          if (i > 0) const SizedBox(height: AppSpace.md),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: tile(order[i])),
                const SizedBox(width: AppSpace.md),
                Expanded(
                  child: i + 1 < order.length
                      ? tile(order[i + 1])
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
