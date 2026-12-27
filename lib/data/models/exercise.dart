import 'package:freezed_annotation/freezed_annotation.dart';

part 'exercise.freezed.dart';
part 'exercise.g.dart';

/// Every drill type from docs/CURRICULUM.md, each with exactly the fields it
/// needs. In the content JSON, `"type"` is the constructor name below
/// (e.g. `"type": "fillGap"`). A type that isn't listed here is an error
/// instead of silently becoming a different drill.
///
/// Show one with a switch. Dart reports any drill without a case:
///
/// ```dart
/// switch (exercise) {
///   case MultipleChoiceExercise(:final prompt, :final options): ...
///   case FillGapExercise(:final prompt): ...
/// }
/// ```
///
/// Shared by all: [id], [itemId] (the lesson item it practises) and [hint].
/// The live role-play isn't here: it belongs to the unit (RoleplayScenario).
@Freezed(unionKey: 'type')
sealed class Exercise with _$Exercise {
  // ---- Meet it ----------------------------------------------------------------

  /// Shows the lesson item [itemId]: French, English, audio, example.
  const factory Exercise.wordCard({
    required String id,
    String? itemId,
    String? hint,
  }) = WordCardExercise;

  /// Repeat right after Pompon, copying his rhythm.
  const factory Exercise.shadowing({
    required String id,
    required String french,
    String? audio,
    String? itemId,
    String? hint,
  }) = ShadowingExercise;

  // ---- Hear and recognise -------------------------------------------------------

  /// Hear [french], pick its meaning or its words.
  const factory Exercise.listenAndChoose({
    required String id,
    required String prompt,
    required String answer,
    required List<String> options,

    /// What is said out loud. Defaults to [answer] when the options are French.
    String? french,
    String? audio,
    String? itemId,
    String? hint,
  }) = ListenAndChooseExercise;

  /// Words flash up; tap the meaning before time runs out.
  const factory Exercise.speedRound({
    required String id,

    /// French -> English.
    required Map<String, String> pairs,
    @Default(3) int secondsPerWord,
    String? itemId,
    String? hint,
  }) = SpeedRoundExercise;

  /// Two words that sound alike: hear [french], pick which one was used.
  const factory Exercise.soundAlike({
    required String id,
    required String french,
    required String answer,
    required List<String> options,
    String? audio,
    String? itemId,
    String? hint,
  }) = SoundAlikeExercise;

  /// Hear it, type it.
  const factory Exercise.dictation({
    required String id,
    required String answer,
    String? audio,
    String? itemId,
    String? hint,
  }) = DictationExercise;

  /// Tap the word that doesn't belong.
  const factory Exercise.oddOneOut({
    required String id,
    required List<String> options,
    required String answer,

    /// Shown after answering, e.g. "The others are question words."
    String? why,
    String? itemId,
    String? hint,
  }) = OddOneOutExercise;

  // ---- Understand meaning ---------------------------------------------------------

  const factory Exercise.multipleChoice({
    required String id,
    required String prompt,
    required String answer,
    required List<String> options,
    String? itemId,
    String? hint,
  }) = MultipleChoiceExercise;

  /// Match pairs: French-English, question-answer, or opposites.
  const factory Exercise.match({
    required String id,
    required String prompt,
    required Map<String, String> pairs,
    String? itemId,
    String? hint,
  }) = MatchExercise;

  /// See the [reply], pick or type the question word that fits.
  const factory Exercise.questionForAnswer({
    required String id,
    required String reply,
    required String answer,
    @Default(<String>[]) List<String> options,
    String? itemId,
    String? hint,
  }) = QuestionForAnswerExercise;

  // ---- Grammar and structure --------------------------------------------------------

  /// [prompt] has a gap written as "___". With [options], pick; without, type.
  const factory Exercise.fillGap({
    required String id,
    required String prompt,
    required String answer,
    @Default(<String>[]) List<String> options,
    String? itemId,
    String? hint,
  }) = FillGapExercise;

  /// Tap word tiles into order.
  const factory Exercise.buildSentence({
    required String id,
    required String english,
    required List<String> tiles,
    required String answer,

    /// Other correct orders or wordings.
    @Default(<String>[]) List<String> alsoCorrect,
    String? itemId,
    String? hint,
  }) = BuildSentenceExercise;

  /// Sort versions of the same sentence.
  const factory Exercise.registerSort({
    required String id,
    required String english,

    /// In the correct order, casual first. The screen shuffles them.
    required List<String> casualToFormal,
    String? itemId,
    String? hint,
  }) = RegisterSortExercise;

  /// Spot and correct the error.
  const factory Exercise.fixTheMistake({
    required String id,
    required String wrong,
    required String answer,
    required String why,
    @Default(<String>[]) List<String> alsoCorrect,
    String? itemId,
    String? hint,
  }) = FixTheMistakeExercise;

  /// Rewrite [prompt] following [instruction], e.g. "Use ne… jamais".
  const factory Exercise.transform({
    required String id,
    required String instruction,
    required String prompt,
    required String answer,
    @Default(<String>[]) List<String> alsoCorrect,
    String? itemId,
    String? hint,
  }) = TransformExercise;

  /// English to French, typed (or with [tiles]).
  const factory Exercise.translate({
    required String id,
    required String english,
    required String answer,
    @Default(<String>[]) List<String> alsoCorrect,
    @Default(<String>[]) List<String> tiles,
    String? itemId,
    String? hint,
  }) = TranslateExercise;

  // ---- Speak ----------------------------------------------------------------------

  /// Hear the phrase, record yourself, get word-by-word feedback.
  const factory Exercise.repeatAfterMe({
    required String id,
    required String prompt,
    required String answer,
    String? audio,
    String? itemId,
    String? hint,
  }) = RepeatAfterMeExercise;

  /// See English, say the French.
  const factory Exercise.sayIt({
    required String id,
    required String english,
    required String answer,
    @Default(<String>[]) List<String> alsoCorrect,
    String? itemId,
    String? hint,
  }) = SayItExercise;

  /// Turn a statement into a question with the voice alone.
  const factory Exercise.intonation({
    required String id,
    required String statement,
    required String question,
    String? audio,
    String? itemId,
    String? hint,
  }) = IntonationExercise;

  /// Pompon asks; the learner answers out loud. Many answers are fine.
  const factory Exercise.answerPompon({
    required String id,
    required String question,
    required String english,
    @Default(<String>[]) List<String> sampleAnswers,
    String? audio,
    String? itemId,
    String? hint,
  }) = AnswerPomponExercise;

  /// The learner asks Pompon questions using the given words.
  const factory Exercise.interviewPompon({
    required String id,
    required String goal,
    required List<String> mustUse,
    @Default(3) int questionCount,
    String? itemId,
    String? hint,
  }) = InterviewPomponExercise;

  // ---- Games and real life ------------------------------------------------------------

  /// A text-message thread with gaps.
  const factory Exercise.chatFill({
    required String id,
    required List<ChatLine> lines,
    @Default(<String>[]) List<String> options,
    String? itemId,
    String? hint,
  }) = ChatFillExercise;

  /// Ask questions until you guess what Pompon is thinking of.
  const factory Exercise.guessGame({
    required String id,
    required String secret,
    required String secretEnglish,
    @Default(<String>[]) List<String> usefulQuestions,
    String? itemId,
    String? hint,
  }) = GuessGameExercise;

  /// Question suspects to solve a small case.
  const factory Exercise.detective({
    required String id,
    required String story,
    required List<Suspect> suspects,

    /// Name of the guilty suspect.
    required String answer,
    String? itemId,
    String? hint,
  }) = DetectiveExercise;

  factory Exercise.fromJson(Map<String, dynamic> json) =>
      _$ExerciseFromJson(json);
}

/// One message in a [ChatFillExercise].
@freezed
abstract class ChatLine with _$ChatLine {
  const factory ChatLine({
    /// Who sent it, e.g. "Awa" or "Toi".
    required String from,

    /// The message. A gap is written as "___".
    required String text,

    /// The word for the gap. Null when the line has no gap.
    String? answer,
  }) = _ChatLine;

  factory ChatLine.fromJson(Map<String, dynamic> json) =>
      _$ChatLineFromJson(json);
}

/// Someone to question in a [DetectiveExercise].
@freezed
abstract class Suspect with _$Suspect {
  const factory Suspect({
    required String name,

    /// French question -> French reply.
    required Map<String, String> replies,
  }) = _Suspect;

  factory Suspect.fromJson(Map<String, dynamic> json) =>
      _$SuspectFromJson(json);
}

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
        BuildSentenceExercise(:final answer, :final alsoCorrect) =>
          [answer, ...alsoCorrect],
        FixTheMistakeExercise(:final answer, :final alsoCorrect) =>
          [answer, ...alsoCorrect],
        TransformExercise(:final answer, :final alsoCorrect) =>
          [answer, ...alsoCorrect],
        TranslateExercise(:final answer, :final alsoCorrect) =>
          [answer, ...alsoCorrect],
        RepeatAfterMeExercise(:final answer) => [answer],
        SayItExercise(:final answer, :final alsoCorrect) =>
          [answer, ...alsoCorrect],
        DetectiveExercise(:final answer) => [answer],
        WordCardExercise() ||
        ShadowingExercise() ||
        SpeedRoundExercise() ||
        MatchExercise() ||
        RegisterSortExercise() ||
        IntonationExercise() ||
        AnswerPomponExercise() ||
        InterviewPomponExercise() ||
        ChatFillExercise() ||
        GuessGameExercise() =>
          const [],
      };

  /// Cards only show or say something, so there is nothing to get right.
  bool get isCard => this is WordCardExercise || this is ShadowingExercise;

  /// True when the learner taps one of the given answers instead of typing.
  bool get isTapped => switch (this) {
        ListenAndChooseExercise() ||
        SoundAlikeExercise() ||
        OddOneOutExercise() ||
        MultipleChoiceExercise() ||
        DetectiveExercise() =>
          true,
        QuestionForAnswerExercise(:final options) ||
        FillGapExercise(:final options) =>
          options.isNotEmpty,
        _ => false,
      };

  /// Capitals, extra spaces and punctuation never matter. A slip on an accent
  /// is forgiven when typing, but not when tapping: there, "ou" and "où" can
  /// be two different options.
  AnswerGrade grade(String given) {
    final typed = normaliseAnswer(given);
    final answers = correctAnswers.map(normaliseAnswer);
    if (answers.contains(typed)) return AnswerGrade.correct;
    if (!isTapped && answers.map(_withoutAccents).contains(_withoutAccents(typed))) {
      return AnswerGrade.missedAccent;
    }
    return AnswerGrade.tryAgain;
  }
}

const _plainLetters = {
  'à': 'a', 'â': 'a', 'ä': 'a', 'á': 'a',
  'ç': 'c',
  'é': 'e', 'è': 'e', 'ê': 'e', 'ë': 'e',
  'î': 'i', 'ï': 'i', 'í': 'i',
  'ô': 'o', 'ö': 'o', 'ó': 'o',
  'ù': 'u', 'û': 'u', 'ü': 'u', 'ú': 'u',
  'ÿ': 'y',
  'œ': 'oe', 'æ': 'ae',
};

String _withoutAccents(String s) =>
    s.split('').map((c) => _plainLetters[c] ?? c).join();

String normaliseAnswer(String s) => s
    .toLowerCase()
    .replaceAll('\u2019', "'")
    .replaceAll(RegExp(r'[.!?,;:…]'), ' ')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();
