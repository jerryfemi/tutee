import 'package:freezed_annotation/freezed_annotation.dart';

import 'cefr_level.dart';
import 'exercise.dart';
import 'lesson_item.dart';
import 'recorded_line.dart';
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

    /// Pompon saying the lines that no item or exercise has a recording of,
    /// mostly right answers. Made by tool/voice/name_answers.dart.
    @Default([]) List<RecordedLine> answers,
  }) = _Unit;

  factory Unit.fromJson(Map<String, dynamic> json) => _$UnitFromJson(json);

  /// Every item across all lessons; used for tutor vocabulary and SRS cards.
  List<LessonItem> get allItems => [
    for (final lesson in lessons) ...lesson.items,
  ];
}

enum LessonKind {
  /// Teaches or reviews words: 12-15 minutes, 30-60 exercises.
  words,

  /// A sound stop: about 5 minutes on one sound, between two lessons. It has
  /// no items, so its words don't become review cards.
  sound,
}

/// One lesson (see docs/CURRICULUM.md, and section 5 for sound stops).
@freezed
abstract class Lesson with _$Lesson {
  const Lesson._();

  const factory Lesson({
    required String id,
    required String title,
    @Default(LessonKind.words) LessonKind kind,
    required List<LessonItem> items,
    required List<Exercise> exercises,

    /// How many exercises each phase has, in order (warm-up, meet, recognise,
    /// use, speak, wrap-up; for a sound stop hear, see, say, use). Empty until
    /// a lesson is fully written.
    @Default(<int>[]) List<int> phaseSizes,

    /// What its words are about, in a word or two, e.g. "Greetings". Lessons
    /// can share one. The learner can practise it on its own.
    String? topic,

    /// What the learner can do afterwards, such as "You can greet anyone in
    /// French."
    String? outcome,
  }) = _Lesson;

  factory Lesson.fromJson(Map<String, dynamic> json) => _$LessonFromJson(json);

  bool get isSoundStop => kind == LessonKind.sound;
}
