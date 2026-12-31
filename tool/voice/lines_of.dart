import 'dart:convert';
import 'dart:io';

import 'package:tutee/core/services/app_lines.dart';

import 'spoken_line.dart';

/// The lines of a unit (`a1-u01`) or a lesson (`a1-u01-l1`), or with `app` the
/// ones outside the lessons.
List<SpokenLine> linesOf(String id) => id == 'app'
    ? [
        for (final line in AppLines.all)
          SpokenLine(french: line.french, path: line.audio),
      ]
    : spokenLinesIn(_content(id));

/// The lesson `a1-u01-l1` is in assets/content/a1/unit_01.json.
Object? _content(String id) {
  final [level, unit, ...lesson] = id.split('-');
  final file = File('assets/content/$level/unit_${unit.substring(1)}.json');
  final json = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  if (lesson.isEmpty) return json;
  return (json['lessons'] as List).firstWhere((lesson) => lesson['id'] == id);
}
