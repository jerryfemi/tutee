import 'json_utils.dart';

enum ExerciseType {
  /// Read a prompt, pick the right answer.
  multipleChoice,

  /// Hear audio, pick what was said.
  listenAndChoose,

  /// Type the missing word in a sentence ("Je ___ Ada." -> "suis").
  fillGap,

  /// Hear a phrase, record yourself saying it; compared via transcription.
  repeatAfterMe,

  /// Match French items to their English meaning.
  match,
}

class Exercise {
  const Exercise({
    required this.id,
    required this.type,
    required this.prompt,
    required this.answer,
    this.options = const [],
    this.pairs = const {},
    this.itemId,
    this.audio,
    this.hint,
  });

  final String id;
  final ExerciseType type;
  final String prompt;

  /// The correct answer (for match exercises, unused: see [pairs]).
  final String answer;
  final List<String> options;

  /// For [ExerciseType.match]: French -> English.
  final Map<String, String> pairs;

  /// The lesson item this exercise practises, if any.
  final String? itemId;
  final String? audio;
  final String? hint;

  bool check(String given) =>
      _normalise(given) == _normalise(answer);

  static String _normalise(String s) => s
      .toLowerCase()
      .trim()
      .replaceAll(RegExp(r'[.!?,;:]'), '')
      .replaceAll('’', "'")
      .replaceAll(RegExp(r'\s+'), ' ');

  factory Exercise.fromJson(Json json) => Exercise(
        id: json['id'] as String,
        type: parseEnum(
            ExerciseType.values, json['type'], ExerciseType.multipleChoice),
        prompt: json['prompt'] as String? ?? '',
        answer: json['answer'] as String? ?? '',
        options: parseStringList(json['options']),
        pairs: (json['pairs'] as Map?)?.map(
              (k, v) => MapEntry(k.toString(), v.toString()),
            ) ??
            const {},
        itemId: json['itemId'] as String?,
        audio: json['audio'] as String?,
        hint: json['hint'] as String?,
      );

  Json toJson() => {
        'id': id,
        'type': type.name,
        'prompt': prompt,
        'answer': answer,
        if (options.isNotEmpty) 'options': options,
        if (pairs.isNotEmpty) 'pairs': pairs,
        if (itemId != null) 'itemId': itemId,
        if (audio != null) 'audio': audio,
        if (hint != null) 'hint': hint,
      };
}
