import 'package:freezed_annotation/freezed_annotation.dart';

import 'cefr_level.dart';

part 'learner_plan.freezed.dart';
part 'learner_plan.g.dart';

/// How much French the learner says they have.
enum StartingPoint { zero, fewWords, simpleSentences, shortChat }

/// What the learner told Pompon when they met.
@freezed
abstract class LearnerPlan with _$LearnerPlan {
  const factory LearnerPlan({
    /// What Pompon calls them. Null when they would rather not say.
    String? name,
    @Default(StartingPoint.zero) StartingPoint start,

    /// The level they want to reach.
    @Default(CefrLevel.b2) CefrLevel goal,
    @Default(20) int minutesPerDay,
  }) = _LearnerPlan;

  factory LearnerPlan.fromJson(Map<String, dynamic> json) =>
      _$LearnerPlanFromJson(json);
}
