import 'exercise.dart';

/// How an answer went.
enum AnswerGrade {
  correct,

  /// Passed a drill with several parts, such as matching, with a slip or two.
  mostlyRight,

  /// Right words with an accent missing or different. Counts as right, with a
  /// nudge.
  missedAccent,

  /// Not right yet: show the answer and bring the drill back later.
  tryAgain;

  bool get passes => this != tryAgain;
}

extension ExerciseChecking on Exercise {
  /// Every answer that counts as right. Empty for drills that aren't checked
  /// against one text: cards, matching, sorting, open speaking and games.
  List<String> get correctAnswers => switch (this) {
    ListenAndChooseExercise(:final answer) => [answer],
    SoundAlikeExercise(:final answer) => [answer],
    DictationExercise(:final answer) => [answer],
    OddOneOutExercise(:final answer) => [answer],
    MultipleChoiceExercise(:final answer) => [answer],
    QuestionForAnswerExercise(:final answer) => [answer],
    FillGapExercise(:final answer) => [answer],
    BuildSentenceExercise(:final answer, :final alsoCorrect) => [
      answer,
      ...alsoCorrect,
    ],
    FixTheMistakeExercise(:final answer, :final alsoCorrect) => [
      answer,
      ...alsoCorrect,
    ],
    TransformExercise(:final answer, :final alsoCorrect) => [
      answer,
      ...alsoCorrect,
    ],
    TranslateExercise(:final answer, :final alsoCorrect) => [
      answer,
      ...alsoCorrect,
    ],
    RepeatAfterMeExercise(:final answer) => [answer],
    SayItExercise(:final answer, :final alsoCorrect) => [
      answer,
      ...alsoCorrect,
    ],
    DetectiveExercise(:final answer) => [answer],
    WordCardExercise() ||
    SoundCardExercise() ||
    RuleCardExercise() ||
    ShadowingExercise() ||
    SpeedRoundExercise() ||
    MatchExercise() ||
    RegisterSortExercise() ||
    IntonationExercise() ||
    AnswerPomponExercise() ||
    InterviewPomponExercise() ||
    ChatFillExercise() ||
    GuessGameExercise() => const [],
  };

  /// Cards only show or say something, so there is nothing to get right.
  bool get isCard =>
      this is WordCardExercise ||
      this is SoundCardExercise ||
      this is RuleCardExercise ||
      this is ShadowingExercise;

  /// Said out loud. The learner judges it themselves for now, so there is no
  /// feedback after it.
  bool get isSpoken =>
      this is ShadowingExercise ||
      this is RepeatAfterMeExercise ||
      this is SayItExercise;

  /// Whether it counts in the lesson's score: only what the app can check.
  bool get isScored => !isCard && !isSpoken;

  /// True when the learner taps one of the given answers instead of typing.
  bool get isTapped => switch (this) {
    ListenAndChooseExercise() ||
    SoundAlikeExercise() ||
    OddOneOutExercise() ||
    MultipleChoiceExercise() ||
    DetectiveExercise() => true,
    QuestionForAnswerExercise(:final options) ||
    FillGapExercise(:final options) ||
    FixTheMistakeExercise(:final options) => options.isNotEmpty,
    _ => false,
  };

  /// True when the learner types the answer, so the screen needs room for the
  /// keyboard.
  bool get isTyped => switch (this) {
    DictationExercise() => true,
    TranslateExercise(:final tiles) => tiles.isEmpty,
    FillGapExercise() || FixTheMistakeExercise() => !isTapped,
    _ => false,
  };

  /// Capitals, extra spaces and punctuation never matter. A slip on an accent
  /// is forgiven when typing, but not when tapping: there, "ou" and "où" can
  /// be two different options.
  AnswerGrade grade(String given) {
    final typed = normaliseAnswer(given);
    final answers = correctAnswers.map(normaliseAnswer);
    if (answers.contains(typed)) return AnswerGrade.correct;
    if (!isTapped &&
        answers.map(_withoutAccents).contains(_withoutAccents(typed))) {
      return AnswerGrade.missedAccent;
    }
    return AnswerGrade.tryAgain;
  }
}

const _plainLetters = {
  'à': 'a',
  'â': 'a',
  'ä': 'a',
  'á': 'a',
  'ç': 'c',
  'é': 'e',
  'è': 'e',
  'ê': 'e',
  'ë': 'e',
  'î': 'i',
  'ï': 'i',
  'í': 'i',
  'ô': 'o',
  'ö': 'o',
  'ó': 'o',
  'ù': 'u',
  'û': 'u',
  'ü': 'u',
  'ú': 'u',
  'ÿ': 'y',
  'œ': 'oe',
  'æ': 'ae',
};

String _withoutAccents(String s) =>
    s.split('').map((c) => _plainLetters[c] ?? c).join();

String normaliseAnswer(String s) => s
    .toLowerCase()
    .replaceAll('\u2019', "'")
    .replaceAll(RegExp(r'[.!?,;:…]'), ' ')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();
