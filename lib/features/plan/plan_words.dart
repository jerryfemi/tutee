import '../../core/text/time_text.dart';
import '../../data/models/models.dart';
import '../../domain/course/course_map.dart';
import '../../domain/course/level_time.dart';

/// What reaching a level means for the learner, in their words.
extension GoalWords on CefrLevel {
  /// Two words at most, for a tile.
  String get inShort => switch (this) {
    CefrLevel.a1 => 'First words',
    CefrLevel.a2 => 'Everyday',
    CefrLevel.b1 => 'Travel',
    CefrLevel.b2 => 'Real talk',
    CefrLevel.c1 => 'Fluent',
    CefrLevel.c2 => 'Near-native',
  };

  String get promise => switch (this) {
    CefrLevel.a1 => 'Introduce yourself and ask simple things',
    CefrLevel.a2 => 'Handle shops, plans and small talk',
    CefrLevel.b1 => 'Get by anywhere French is spoken',
    CefrLevel.b2 => 'Hold a real conversation',
    CefrLevel.c1 => 'Speak with ease, at work or anywhere',
    CefrLevel.c2 => 'Follow and say almost anything',
  };
}

extension PlanWords on LearnerPlan {
  /// "20 minutes a day".
  String get pace => '${minutesInWords(minutesPerDay)} a day';
}

extension NextLevelWords on CourseMap {
  /// "A1 in about 3 months". Null when nobody can say.
  String? nextLevelWith(LearnerPlan plan) =>
      switch (daysToFinishLevel(minutesPerDay: plan.minutesPerDay)) {
        final days? => '${current.code.code} in ${aboutDays(days)}',
        null => null,
      };
}
