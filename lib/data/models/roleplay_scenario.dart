import 'json_utils.dart';

/// A live conversation with the AI tutor at the end of a unit.
/// The tutor's system prompt is built from these fields plus the unit's
/// vocabulary, so the AI only uses language the learner has already met.
class RoleplayScenario {
  const RoleplayScenario({
    required this.id,
    required this.title,
    required this.setting,
    required this.aiRole,
    required this.learnerGoal,
    this.openingLine,
    this.targetPhrases = const [],
    this.maxTurns = 6,
  });

  final String id;
  final String title;

  /// Where the scene happens, e.g. "A party in Paris".
  final String setting;

  /// Who the AI plays, e.g. "a friendly guest meeting you for the first time".
  final String aiRole;

  /// What the learner should manage to do, in English.
  final String learnerGoal;

  /// What the AI says first, in French.
  final String? openingLine;

  /// Phrases the learner is expected to use; the tutor nudges toward them.
  final List<String> targetPhrases;

  /// After this many exchanges the tutor ends the scene and gives feedback.
  final int maxTurns;

  factory RoleplayScenario.fromJson(Json json) => RoleplayScenario(
        id: json['id'] as String,
        title: json['title'] as String? ?? '',
        setting: json['setting'] as String? ?? '',
        aiRole: json['aiRole'] as String? ?? '',
        learnerGoal: json['learnerGoal'] as String? ?? '',
        openingLine: json['openingLine'] as String?,
        targetPhrases: parseStringList(json['targetPhrases']),
        maxTurns: json['maxTurns'] as int? ?? 6,
      );

  Json toJson() => {
        'id': id,
        'title': title,
        'setting': setting,
        'aiRole': aiRole,
        'learnerGoal': learnerGoal,
        if (openingLine != null) 'openingLine': openingLine,
        if (targetPhrases.isNotEmpty) 'targetPhrases': targetPhrases,
        'maxTurns': maxTurns,
      };
}
