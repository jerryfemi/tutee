import 'cefr_level.dart';
import 'json_utils.dart';

/// The whole course outline, loaded from assets/content/syllabus.json.
/// It lists every level and unit, even ones whose content isn't written yet.
class Syllabus {
  const Syllabus({required this.levels});

  final List<LevelSummary> levels;

  factory Syllabus.fromJson(Json json) =>
      Syllabus(levels: parseList(json['levels'], LevelSummary.fromJson));

  Json toJson() => {'levels': levels.map((l) => l.toJson()).toList()};

  UnitSummary? findUnit(String unitId) {
    for (final level in levels) {
      for (final unit in level.units) {
        if (unit.id == unitId) return unit;
      }
    }
    return null;
  }
}

class LevelSummary {
  const LevelSummary({
    required this.level,
    required this.description,
    required this.estimatedHours,
    required this.units,
  });

  final CefrLevel level;
  final String description;

  /// Cumulative guided-study hours to reach this level, e.g. "60-100".
  final String estimatedHours;
  final List<UnitSummary> units;

  factory LevelSummary.fromJson(Json json) => LevelSummary(
        level: CefrLevel.fromCode(json['level'] as String? ?? 'A1'),
        description: json['description'] as String? ?? '',
        estimatedHours: json['estimatedHours'] as String? ?? '',
        units: parseList(json['units'], UnitSummary.fromJson),
      );

  Json toJson() => {
        'level': level.code,
        'description': description,
        'estimatedHours': estimatedHours,
        'units': units.map((u) => u.toJson()).toList(),
      };
}

class UnitSummary {
  const UnitSummary({
    required this.id,
    required this.number,
    required this.title,
    required this.focus,
    this.contentPath,
    this.isCapstone = false,
  });

  /// Stable id, e.g. "a1-u01". Used as the key for progress.
  final String id;
  final int number;
  final String title;

  /// Main grammar or skill focus, e.g. "être".
  final String focus;

  /// Asset path of the full unit JSON. Null until the unit is written.
  final String? contentPath;
  final bool isCapstone;

  bool get isAvailable => contentPath != null;

  factory UnitSummary.fromJson(Json json) => UnitSummary(
        id: json['id'] as String,
        number: json['number'] as int? ?? 0,
        title: json['title'] as String? ?? '',
        focus: json['focus'] as String? ?? '',
        contentPath: json['contentPath'] as String?,
        isCapstone: json['isCapstone'] as bool? ?? false,
      );

  Json toJson() => {
        'id': id,
        'number': number,
        'title': title,
        'focus': focus,
        if (contentPath != null) 'contentPath': contentPath,
        if (isCapstone) 'isCapstone': true,
      };
}
