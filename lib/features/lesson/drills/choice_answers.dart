import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../app/theme.dart';
import '../../../core/widgets/motion/arrive.dart';
import '../../../core/widgets/motion/flight.dart';
import '../../../core/widgets/option_tile.dart';
import '../../../data/models/models.dart';
import '../../../domain/drills/mix.dart';

/// Options one under the other, checked as soon as one is tapped. For
/// "Pick one" and "Listen and pick".
class ChoiceAnswers extends HookWidget {
  const ChoiceAnswers({
    super.key,
    required this.exercise,
    required this.options,
    required this.onAnswer,
  });

  final Exercise exercise;
  final List<String> options;
  final ValueChanged<AnswerGrade> onAnswer;

  @override
  Widget build(BuildContext context) {
    final order = useMemoized(() => mix(options, random: Random()));
    final picked = useState<String?>(null);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, option) in order.indexed) ...[
          if (i > 0) const SizedBox(height: AppSpace.md),
          Arrive(
            order: i,
            child: FlightStart(
              id: option,
              child: OptionTile(
                option,
                state: optionState(exercise, option, picked: picked.value),
                onPressed: picked.value != null
                    ? null
                    : () {
                        picked.value = option;
                        onAnswer(exercise.grade(option));
                      },
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// How [option] looks once [picked]: the right one is always shown.
OptionTileState optionState(
  Exercise exercise,
  String option, {
  required String? picked,
}) {
  if (picked == null) return OptionTileState.idle;
  if (exercise.grade(option).passes) return OptionTileState.correct;
  return option == picked ? OptionTileState.retry : OptionTileState.idle;
}
