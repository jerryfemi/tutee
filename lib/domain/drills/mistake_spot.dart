import '../../data/models/models.dart';

/// The words of a [FixTheMistakeExercise], and which one is wrong.
class MistakeSpot {
  const MistakeSpot({required this.words, required this.index});

  /// The first word that differs from the answer is the wrong one.
  factory MistakeSpot.of(FixTheMistakeExercise exercise) {
    final words = _words(exercise.wrong);
    final right = _words(exercise.answer).map(normaliseAnswer).toList();
    final index = words.indexed
        .firstWhere(
          (w) => w.$1 >= right.length || normaliseAnswer(w.$2) != right[w.$1],
          orElse: () => (words.length - 1, words.last),
        )
        .$1;
    return MistakeSpot(words: words, index: index);
  }

  /// A mark after a space, as in "journée !", stays with its word.
  final List<String> words;
  final int index;

  /// The sentence with [word] in place of the wrong one.
  List<String> replacedBy(String word) => [
    for (final (i, old) in words.indexed) i == index ? word : old,
  ];

  static List<String> _words(String sentence) =>
      sentence.trim().split(RegExp(r'\s+(?![?!:;»])'));
}
