import 'dart:convert';

import 'package:flutter/services.dart' show AssetBundle, rootBundle;

import '../models/models.dart';

/// Loads course content (syllabus and units) from the JSON files bundled
/// in assets/content/. Content ships with the app, so it works offline and
/// needs no paid Firebase plan.
class ContentRepository {
  ContentRepository({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  static const syllabusPath = 'assets/content/syllabus.json';

  final AssetBundle _bundle;
  final Map<String, Unit> _unitCache = {};
  Syllabus? _syllabus;

  Future<Syllabus> loadSyllabus() async {
    final cached = _syllabus;
    if (cached != null) return cached;
    final raw = await _read(syllabusPath);
    final syllabus = Syllabus.fromJson(jsonDecode(raw) as Json);
    _syllabus = syllabus;
    return syllabus;
  }

  Future<Unit> loadUnit(String unitId) async {
    final cached = _unitCache[unitId];
    if (cached != null) return cached;

    final summary = (await loadSyllabus()).findUnit(unitId);
    final path = summary?.contentPath;
    if (path == null) {
      throw StateError('Unit $unitId has no content yet.');
    }
    final raw = await _read(path);
    final unit = Unit.fromJson(jsonDecode(raw) as Json);
    _unitCache[unitId] = unit;
    return unit;
  }

  /// Flutter's own cache would also keep a failed load, so trying again would
  /// never work. What did load is kept above.
  Future<String> _read(String path) => _bundle.loadString(path, cache: false);
}
