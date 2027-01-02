import '../../data/models/models.dart';

/// The line above Pompon's question, naming the drill.
String drillLabel(Exercise exercise) => switch (exercise) {
  WordCardExercise() => 'New word',
  SoundCardExercise() => 'New sound',
  RuleCardExercise() => 'Take a guess',
  ShadowingExercise() => 'Say it with Pompon',
  MultipleChoiceExercise() => 'Pick one',
  ListenAndChooseExercise(:final prompt) => prompt,
  SoundAlikeExercise() => 'Which one do you hear?',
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
      SoundCardExercise(:final french, :final audio) => (french, audio),
      SoundAlikeExercise(:final options, :final answer) => (
        options.firstWhere((o) => o.word == answer).french,
        options.firstWhere((o) => o.word == answer).audio,
      ),
      DictationExercise(:final answer, :final audio) => (answer, audio),
      ShadowingExercise() || RepeatAfterMeExercise() => spokenLine(exercise!),
      _ => null,
    };

/// How the answer starts, for a learner who is stuck. Null for drills where
/// that wouldn't help, or that have help of their own.
String? drillHint(Exercise exercise) {
  final options = switch (exercise) {
    MultipleChoiceExercise(:final options) ||
    FillGapExercise(:final options) => options,
    TranslateExercise() ||
    BuildSentenceExercise() ||
    DictationExercise() => const <String>[],
    _ => null,
  };
  final answer = exercise.correctAnswers.firstOrNull;
  if (options == null || answer == null) return null;

  // The first word of a sentence, or half a word.
  final words = answer.split(' ');
  var letters = words.length > 1
      ? words.first.length
      : (answer.length / 2).ceil().clamp(1, 4);
  bool fitsAnother() => options.any(
    (o) => o != answer && o.startsWith(answer.substring(0, letters)),
  );
  while (letters < answer.length && fitsAnother()) {
    letters++;
  }
  // A digit or a single letter would give the whole answer away.
  if (letters >= answer.length) return null;
  return answer.substring(0, letters).replaceFirst(RegExp(r'[\s,.!?]+$'), '');
}

/// Why the answer is what it is. Without a reason of its own, a right answer
/// repeats what the word means, and a miss also says when to use it.
String? drillReason(Exercise exercise, LessonItem? item, AnswerGrade grade) =>
    switch (exercise) {
      OddOneOutExercise(why: final why?) => why,
      FixTheMistakeExercise(:final why) => why,
      // What each word means is on its tile by then.
      SoundAlikeExercise() => null,
      _ when !exercise.isTapped || item == null => null,
      _ when grade.passes => '${item.french} · ${item.english}',
      _ => ['${item.french} · ${item.english}', ?item.note].join('\n'),
    };

/// What the learner says in a speaking drill, and Pompon's recording of it.
(String, String?) spokenLine(Exercise exercise) => switch (exercise) {
  ShadowingExercise(:final french, :final audio) => (french, audio),
  RepeatAfterMeExercise(:final answer, :final audio) => (answer, audio),
  _ => (exercise.correctAnswers.first, null),
};

/// How [french] sounds and what it means, when the lesson item says so.
///
/// Without [showEnglish], only how it sounds.
String phraseHelp(
  String french,
  LessonItem? item, {
  bool showEnglish = true,
}) {
  bool same(String? other) =>
      other != null && normaliseAnswer(other) == normaliseAnswer(french);
  final parts = same(item?.french)
      ? [item!.pronunciation, if (showEnglish) item.english]
      : [
          if (showEnglish && same(item?.exampleFrench)) item!.exampleEnglish,
        ];
  return parts.nonNulls.join(' · ');
}
