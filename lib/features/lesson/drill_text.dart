import '../../data/models/models.dart';

/// The line above Pompon's question, naming the drill.
String drillLabel(Exercise exercise) => switch (exercise) {
  WordCardExercise() => 'New word',
  ShadowingExercise() => 'Say it with Pompon',
  MultipleChoiceExercise() => 'Pick one',
  ListenAndChooseExercise(:final prompt) => prompt,
  OddOneOutExercise() => 'Odd one out',
  MatchExercise() => 'Match pairs',
  DictationExercise() => 'Write what you hear',
  FillGapExercise() => 'Fill the gap',
  BuildSentenceExercise() => 'Build it',
  FixTheMistakeExercise() => 'Fix it',
  TranslateExercise() => 'Say it in writing',
  RepeatAfterMeExercise() => 'Say it back',
  SayItExercise() => 'Say it in French',
  _ => 'Coming soon',
};

/// The French to hear and its recording, for drills that play it themselves.
(String, String?)? drillSound(Exercise? exercise, LessonItem? item) =>
    switch (exercise) {
      WordCardExercise() when item != null => (item.french, item.audio),
      ListenAndChooseExercise(:final french, :final answer, :final audio) => (
        french ?? answer,
        audio,
      ),
      DictationExercise(:final answer, :final audio) => (answer, audio),
      _ => null,
    };

/// Why the answer is what it is. Without a reason of its own, a right answer
/// repeats what the word means, and a miss also says when to use it.
String? drillReason(Exercise exercise, LessonItem? item, AnswerGrade grade) =>
    switch (exercise) {
      OddOneOutExercise(why: final why?) => why,
      FixTheMistakeExercise(:final why) => why,
      _ when !exercise.isTapped || item == null => null,
      _ when grade.passes => '${item.french} · ${item.english}',
      _ => ['${item.french} · ${item.english}', ?item.note].join('\n'),
    };
