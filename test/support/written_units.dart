import 'dart:convert';
import 'dart:io';

import 'package:tutee/data/models/models.dart';

/// Every unit the syllabus says is written, in course order. Tests that go
/// through all lessons use it, so a new unit is tested once it is listed.
final List<Unit> writtenUnits = [
  for (final level in _syllabus.levels)
    for (final unit in level.units)
      if (unit.contentPath case final path?) Unit.fromJson(_read(path)),
];

/// The units a learner can open: written, and recorded in Pompon's voice.
final List<Unit> openUnits = [
  for (final level in _syllabus.levels)
    for (final unit in level.units)
      if (unit.isAvailable) Unit.fromJson(_read(unit.contentPath!)),
];

final _syllabus = Syllabus.fromJson(_read('assets/content/syllabus.json'));

Json _read(String path) => jsonDecode(File(path).readAsStringSync()) as Json;
