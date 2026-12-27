import 'package:freezed_annotation/freezed_annotation.dart';

part 'roleplay_scenario.freezed.dart';
part 'roleplay_scenario.g.dart';

/// A live conversation with Pompon at the end of a unit.
/// His system prompt is built from these fields plus the unit's vocabulary,
/// so he only uses language the learner has already met.
@freezed
abstract class RoleplayScenario with _$RoleplayScenario {
  const factory RoleplayScenario({
    required String id,
    required String title,

    /// Where the scene happens, e.g. "A party in Paris".
    required String setting,

    /// Who the AI plays, e.g. "a friendly guest meeting you for the first time".
    required String aiRole,

    /// What the learner should manage to do, in English.
    required String learnerGoal,

    /// What the AI says first, in French.
    String? openingLine,

    /// Phrases the learner is expected to use; the tutor nudges toward them.
    @Default(<String>[]) List<String> targetPhrases,

    /// After this many exchanges the tutor ends the scene and gives feedback.
    @Default(6) int maxTurns,
  }) = _RoleplayScenario;

  factory RoleplayScenario.fromJson(Map<String, dynamic> json) =>
      _$RoleplayScenarioFromJson(json);
}
