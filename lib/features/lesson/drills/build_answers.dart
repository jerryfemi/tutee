import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../app/theme.dart';
import '../../../core/widgets/french_text_field.dart';
import '../../../core/widgets/squishy_button.dart';
import '../../../core/widgets/word_tile.dart';
import '../../../data/models/models.dart';
import '../../../domain/drills/sentence_build.dart';

/// Tap words into a sentence. Tap a placed word to take it back.
class BuildAnswers extends HookWidget {
  const BuildAnswers({
    super.key,
    required this.exercise,
    required this.tiles,
    required this.onAnswer,
  });

  final Exercise exercise;
  final List<String> tiles;
  final ValueChanged<AnswerGrade> onAnswer;

  @override
  Widget build(BuildContext context) {
    final build = useState(
      useMemoized(() => SentenceBuild.start(exercise, tiles, Random())),
    );
    final grade = useState<AnswerGrade?>(null);
    final open = grade.value == null;
    final SentenceBuild(tiles: words, :placed) = build.value;

    void check() {
      final result = exercise.grade(build.value.sentence);
      grade.value = result;
      onAnswer(result);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          container: true,
          label: 'Your sentence',
          child: Container(
            constraints: BoxConstraints(minHeight: open ? 132 : 0),
            padding: const EdgeInsets.all(AppSpace.lg),
            decoration: BoxDecoration(
              color: AppColors.bg,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: answerOutline(grade.value), width: 2),
            ),
            child: Wrap(
              spacing: AppSpace.sm,
              runSpacing: AppSpace.sm,
              children: [
                for (final (i, tile) in placed.indexed)
                  WordTile(
                    i == 0 ? _capital(words[tile]) : words[tile],
                    onPressed: open
                        ? () => build.value = build.value.takeBack(tile)
                        : null,
                  ),
              ],
            ),
          ),
        ),
        if (open) ...[
          const SizedBox(height: AppSpace.lg),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: AppSpace.sm,
            runSpacing: AppSpace.sm,
            children: [
              for (final (tile, word) in words.indexed)
                WordTile(
                  word,
                  used: build.value.isPlaced(tile),
                  onPressed: () => build.value = build.value.place(tile),
                ),
            ],
          ),
          const SizedBox(height: AppSpace.lg),
          SquishyButton(
            label: 'Check',
            onPressed: build.value.canCheck ? check : null,
          ),
        ],
      ],
    );
  }
}

String _capital(String word) =>
    word.isEmpty ? word : word[0].toUpperCase() + word.substring(1);
