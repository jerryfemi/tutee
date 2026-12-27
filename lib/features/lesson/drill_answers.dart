import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/text_link.dart';
import '../../data/models/models.dart';
import 'drills/build_answers.dart';
import 'drills/choice_answers.dart';
import 'drills/fix_answers.dart';
import 'drills/match_answers.dart';
import 'drills/odd_one_out_answers.dart';
import 'drills/stand_in_answers.dart';
import 'drills/typed_answers.dart';

/// The answers to tap, type or build for a drill, in the white sheet under
/// Pompon.
class DrillAnswers extends StatelessWidget {
  const DrillAnswers({
    super.key,
    required this.exercise,
    required this.answered,
    required this.onListen,
    required this.onAnswer,
  });

  final Exercise exercise;
  final bool answered;
  final void Function({bool slow}) onListen;
  final ValueChanged<AnswerGrade> onAnswer;

  @override
  Widget build(BuildContext context) {
    final exercise = this.exercise;
    return switch (exercise) {
      MultipleChoiceExercise(:final options) || FillGapExercise(:final options)
          when options.isNotEmpty =>
        ChoiceAnswers(exercise: exercise, options: options, onAnswer: onAnswer),
      ListenAndChooseExercise(:final options) => Column(
        children: [
          ChoiceAnswers(
            exercise: exercise,
            options: options,
            onAnswer: onAnswer,
          ),
          if (!answered) ...[
            const SizedBox(height: AppSpace.sm),
            TextLink(
              'Play it slower',
              icon: AppIcons.slower,
              onPressed: () => onListen(slow: true),
            ),
          ],
        ],
      ),
      OddOneOutExercise() => OddOneOutAnswers(
        exercise: exercise,
        onAnswer: onAnswer,
      ),
      MatchExercise() => MatchAnswers(exercise: exercise, onAnswer: onAnswer),
      BuildSentenceExercise(:final tiles) || TranslateExercise(:final tiles)
          when tiles.isNotEmpty =>
        BuildAnswers(exercise: exercise, tiles: tiles, onAnswer: onAnswer),
      FixTheMistakeExercise(:final options) when options.isNotEmpty =>
        FixAnswers(exercise: exercise, onAnswer: onAnswer),
      _ when exercise.isTyped => TypedAnswers(
        exercise: exercise,
        onAnswer: onAnswer,
      ),
      _ => StandInAnswers(
        exercise: exercise,
        answered: answered,
        onAnswer: onAnswer,
      ),
    };
  }
}
