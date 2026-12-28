import 'package:freezed_annotation/freezed_annotation.dart';

import 'cefr_level.dart';
import 'exercise.dart';
import 'lesson_item.dart';
import 'roleplay_scenario.dart';

part 'unit.freezed.dart';
part 'unit.g.dart';

/// A full unit, loaded from e.g. assets/content/a1/unit_01.json.
@freezed
abstract class Unit with _$Unit {
  const Unit._();

  const factory Unit({
    required String id,
    required CefrLevel level,
    required int number,
    required String title,

    /// One line for the top of the unit's page.
    String? summary,

    /// "By the end of this unit you can..." statements.
    required List<String> goals,
    required List<Lesson> lessons,
    RoleplayScenario? roleplay,
  }) = _Unit;

  factory Unit.fromJson(Map<String, dynamic> json) => _$UnitFromJson(json);

  /// Every item across all lessons; used for tutor vocabulary and SRS cards.
  List<LessonItem> get allItems =>
      [for (final lesson in lessons) ...lesson.items];
}

/// One lesson (12-15 minutes, 30-60 exercises; see docs/CURRICULUM.md).
@freezed
abstract class Lesson with _$Lesson {
  const factory Lesson({
    required String id,
    required String title,
    required List<LessonItem> items,
    required List<Exercise> exercises,

    /// How many exercises each phase has, in order (warm-up, meet, recognise,
    /// use, speak, wrap-up). Empty until a lesson is fully written.
    @Default(<int>[]) List<int> phaseSizes,

    /// What its words are about, in a word or two, e.g. "Greetings". Lessons
    /// can share one. The learner can practise it on its own.
    String? topic,

    /// What the learner can do afterwards, such as "You can greet anyone in
    /// French."
    String? outcome,
  }) = _Lesson;

  factory Lesson.fromJson(Map<String, dynamic> json) => _$LessonFromJson(json);
}
