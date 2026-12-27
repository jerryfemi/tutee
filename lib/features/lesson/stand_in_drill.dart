import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/text/french_text.dart';
import '../../core/widgets/phrase_card.dart';
import '../../core/widgets/squishy_button.dart';
import '../../data/models/models.dart';

/// Holds the place of a drill that isn't built yet: it shows the question and
/// the answer, and the learner says how it went. Steps 3.3 to 3.6 in
/// docs/PLAN.md replace it, one drill type at a time.
class StandInDrill extends StatelessWidget {
  const StandInDrill({
    super.key,
    required this.exercise,
    required this.item,
    required this.onAnswer,
  });

  final Exercise exercise;

  /// The lesson item it practises, when it has one.
  final LessonItem? item;

  /// Null once answered.
  final ValueChanged<AnswerGrade>? onAnswer;

  @override
  Widget build(BuildContext context) {
    final (label, question, answer) = _describe(exercise);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if ((exercise, item) case (WordCardExercise(), final item?)) ...[
          PhraseCard(
            label: label,
            french: item.french,
            pronunciation: item.pronunciation,
            english: item.english,
            audioAsset: item.audio,
          ),
          if (item.note case final note?) ...[
            const SizedBox(height: AppSpace.lg),
            Text(note, style: AppText.body),
          ],
        ] else ...[
          Text(label,
              style: AppText.label.copyWith(color: AppColors.primaryText)),
          const SizedBox(height: AppSpace.sm),
          Text(question.withFrenchSpacing, style: AppText.heading2),
          if (answer != null) ...[
            const SizedBox(height: AppSpace.lg),
            Text(
              answer.withFrenchSpacing,
              style: AppText.body.copyWith(color: AppColors.textMuted),
            ),
          ],
        ],
        if (onAnswer case final answered?) ...[
          const SizedBox(height: AppSpace.xxl),
          SquishyButton(
            label: 'I got it',
            onPressed: () => answered(AnswerGrade.correct),
          ),
          const SizedBox(height: AppSpace.md),
          SquishyButton(
            label: 'I missed it',
            variant: SquishyVariant.soft,
            onPressed: () => answered(AnswerGrade.tryAgain),
          ),
        ],
      ],
    );
  }
}

/// A name, a question and an answer for the drills Lesson 1 uses.
(String, String, String?) _describe(Exercise exercise) => switch (exercise) {
      WordCardExercise() => ('New word', '', null),
      ShadowingExercise(:final french) => ('Say it with Pompon', french, null),
      MultipleChoiceExercise(:final prompt, :final answer) =>
        ('Pick one', prompt, answer),
      ListenAndChooseExercise(:final prompt, :final answer) =>
        ('Listen and pick', prompt, answer),
      OddOneOutExercise(:final options, :final answer) =>
        ('Odd one out', options.join(' · '), answer),
      MatchExercise(:final prompt, :final pairs) =>
        ('Match', prompt, _lines(pairs)),
      SpeedRoundExercise(:final pairs) =>
        ('Word flash', 'What do these mean?', _lines(pairs)),
      DictationExercise(:final answer) =>
        ('Type what you hear', answer, null),
      FillGapExercise(:final prompt, :final answer) =>
        ('Fill the gap', prompt, answer),
      BuildSentenceExercise(:final english, :final answer) =>
        ('Build the sentence', english, answer),
      FixTheMistakeExercise(:final wrong, :final answer) =>
        ('Fix the mistake', wrong, answer),
      TranslateExercise(:final english, :final answer) =>
        ('Write it in French', english, answer),
      RepeatAfterMeExercise(:final prompt, :final answer) =>
        ('Say it back', prompt, answer),
      SayItExercise(:final english, :final answer) =>
        ('Say it in French', english, answer),
      _ => (
          'Coming soon',
          'This drill is still being built.',
          exercise.correctAnswers.firstOrNull,
        ),
    };

String _lines(Map<String, String> pairs) => [
      for (final MapEntry(:key, :value) in pairs.entries) '$key: $value',
    ].join('\n');
