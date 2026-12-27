import '../../data/models/models.dart';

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
