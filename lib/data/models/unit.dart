import 'cefr_level.dart';
import 'exercise.dart';
import 'json_utils.dart';
import 'lesson_item.dart';
import 'roleplay_scenario.dart';

/// A full unit, loaded from e.g. assets/content/a1/unit_01.json.
class Unit {
  const Unit({
    required this.id,
    required this.level,
    required this.number,
    required this.title,
    required this.goals,
    required this.lessons,
    this.roleplay,
  });

  final String id;
  final CefrLevel level;
  final int number;
  final String title;

  /// "By the end of this unit you can..." statements.
  final List<String> goals;
  final List<Lesson> lessons;
  final RoleplayScenario? roleplay;

  /// Every item across all lessons; used for tutor vocabulary and SRS cards.
  List<LessonItem> get allItems =>
      [for (final lesson in lessons) ...lesson.items];

  factory Unit.fromJson(Json json) => Unit(
        id: json['id'] as String,
        level: CefrLevel.fromCode(json['level'] as String? ?? 'A1'),
        number: json['number'] as int? ?? 0,
        title: json['title'] as String? ?? '',
        goals: parseStringList(json['goals']),
        lessons: parseList(json['lessons'], Lesson.fromJson),
        roleplay: json['roleplay'] is Map
            ? RoleplayScenario.fromJson(Json.from(json['roleplay'] as Map))
            : null,
      );

  Json toJson() => {
        'id': id,
        'level': level.code,
        'number': number,
        'title': title,
        'goals': goals,
        'lessons': lessons.map((l) => l.toJson()).toList(),
        if (roleplay != null) 'roleplay': roleplay!.toJson(),
      };
}

/// One short lesson (about 10-15 minutes) inside a unit.
class Lesson {
  const Lesson({
    required this.id,
    required this.title,
    required this.items,
    required this.exercises,
  });

  final String id;
  final String title;
  final List<LessonItem> items;
  final List<Exercise> exercises;

  factory Lesson.fromJson(Json json) => Lesson(
        id: json['id'] as String,
        title: json['title'] as String? ?? '',
        items: parseList(json['items'], LessonItem.fromJson),
        exercises: parseList(json['exercises'], Exercise.fromJson),
      );

  Json toJson() => {
        'id': id,
        'title': title,
        'items': items.map((i) => i.toJson()).toList(),
        'exercises': exercises.map((e) => e.toJson()).toList(),
      };
}
