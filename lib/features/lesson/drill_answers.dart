import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/services/sound.dart';
import '../../core/widgets/motion/arrive.dart';
import '../../core/widgets/speaker_button.dart';
import '../../data/models/models.dart';
import 'drills/build_answers.dart';
import 'drills/choice_answers.dart';
import 'drills/fix_answers.dart';
import 'drills/match_answers.dart';
import 'drills/odd_one_out_answers.dart';
import 'drills/sound_alike_answers.dart';
import 'drills/stand_in_answers.dart';
import 'drills/typed_answers.dart';

/// The answers to tap, type or build for a drill, in the white sheet under
/// Pompon.
class DrillAnswers extends StatelessWidget {
  const DrillAnswers({
    super.key,
    required this.exercise,
    required this.answered,
    required this.sound,
    required this.onAnswer,
  });

  final Exercise exercise;
  final bool answered;

  /// Null for a drill that is only read.
  final FrenchSound? sound;
  final ValueChanged<AnswerGrade> onAnswer;

  @override
  Widget build(BuildContext context) {
    final answers = _answers();
    // Choices arrive one by one, by themselves.
    return answers is ChoiceAnswers ? answers : Arrive(child: answers);
  }

  Widget _answers() {
    final exercise = this.exercise;
    return switch (exercise) {
      MultipleChoiceExercise(:final options) || FillGapExercise(:final options)
          when options.isNotEmpty =>
        ChoiceAnswers(exercise: exercise, options: options, onAnswer: onAnswer),
      ListenAndChooseExercise(:final options) => _Heard(
        sound: answered ? null : sound,
        child: ChoiceAnswers(
          exercise: exercise,
          options: options,
          onAnswer: onAnswer,
        ),
      ),
      SoundAlikeExercise() => _Heard(
        sound: answered ? null : sound,
        child: SoundAlikeAnswers(exercise: exercise, onAnswer: onAnswer),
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

/// Answers to something that was heard, with a way to hear it slower.
class _Heard extends StatelessWidget {
  const _Heard({required this.sound, required this.child});

  /// Null once it was answered.
  final FrenchSound? sound;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        child,
        if (sound case final sound?) ...[
          const SizedBox(height: AppSpace.sm),
          SoundLink(
            'Play it slower',
            sound: sound.copyWith(slow: true),
            icon: AppIcons.slower,
          ),
        ],
      ],
    );
  }
}
