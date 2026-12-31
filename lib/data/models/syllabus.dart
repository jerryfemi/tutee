import 'package:freezed_annotation/freezed_annotation.dart';

import 'cefr_level.dart';

part 'syllabus.freezed.dart';
part 'syllabus.g.dart';

/// The whole course outline, loaded from assets/content/syllabus.json.
/// It lists every level and unit, even ones whose content isn't written yet.
@freezed
abstract class Syllabus with _$Syllabus {
  const Syllabus._();

  const factory Syllabus({required List<LevelSummary> levels}) = _Syllabus;

  factory Syllabus.fromJson(Map<String, dynamic> json) =>
      _$SyllabusFromJson(json);

  UnitSummary? findUnit(String unitId) {
    for (final level in levels) {
      for (final unit in level.units) {
        if (unit.id == unitId) return unit;
      }
    }
    return null;
  }
}

@freezed
abstract class LevelSummary with _$LevelSummary {
  const factory LevelSummary({
    required CefrLevel level,

    /// What the road calls it, e.g. "First steps".
    required String name,
    required String description,

    /// Cumulative guided-study hours to reach this level, e.g. "60-100".
    required String estimatedHours,
    @Default(<CanDo>[]) List<CanDo> canDo,
    required List<UnitSummary> units,
  }) = _LevelSummary;

  factory LevelSummary.fromJson(Map<String, dynamic> json) =>
      _$LevelSummaryFromJson(json);
}

/// Something the learner can do in real life once [unitId] is done.
@freezed
abstract class CanDo with _$CanDo {
  const factory CanDo({required String text, required String unitId}) = _CanDo;

  factory CanDo.fromJson(Map<String, dynamic> json) => _$CanDoFromJson(json);
}

@freezed
abstract class UnitSummary with _$UnitSummary {
  const UnitSummary._();

  const factory UnitSummary({
    /// Stable id, e.g. "a1-u01". Used as the key for progress.
    required String id,
    required int number,
    required String title,

    /// Main grammar or skill focus, e.g. "être".
    required String focus,

    /// Asset path of the full unit JSON. Null until the unit is written.
    String? contentPath,

    /// Whether every line in it has Pompon's voice. Until then it says "Soon",
    /// because the app never uses another voice.
    @Default(false) bool isRecorded,
    @Default(false) bool isCapstone,
  }) = _UnitSummary;

  factory UnitSummary.fromJson(Map<String, dynamic> json) =>
      _$UnitSummaryFromJson(json);

  bool get isWritten => contentPath != null;

  /// Whether a learner can open it.
  bool get isAvailable => isWritten && isRecorded;
}
