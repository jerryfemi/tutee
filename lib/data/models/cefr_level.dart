import 'package:json_annotation/json_annotation.dart';

/// The six CEFR proficiency levels, in order. Written as "A1", "A2"... in JSON.
@JsonEnum(valueField: 'code')
enum CefrLevel {
  a1('A1', 'Beginner'),
  a2('A2', 'Elementary'),
  b1('B1', 'Intermediate'),
  b2('B2', 'Upper intermediate'),
  c1('C1', 'Advanced'),
  c2('C2', 'Mastery');

  const CefrLevel(this.code, this.title);

  final String code;
  final String title;
}
