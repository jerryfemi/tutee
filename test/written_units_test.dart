import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tutee/app/course_providers.dart';
import 'package:tutee/app/providers.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/data/repositories/content_repository.dart';

UnitSummary _summary(
  String id, {
  bool written = true,
  bool recorded = true,
}) => UnitSummary(
  id: id,
  number: 1,
  title: id,
  focus: '',
  contentPath: written ? '$id.json' : null,
  isRecorded: recorded,
);

LevelSummary _level(CefrLevel level, List<UnitSummary> units) => LevelSummary(
  level: level,
  name: level.name,
  description: '',
  estimatedHours: '',
  units: units,
);

class _SmallCourse implements ContentRepository {
  @override
  Future<Syllabus> loadSyllabus() async => Syllabus(
    levels: [
      _level(CefrLevel.a1, [_summary('one'), _summary('soon', written: false)]),
      _level(CefrLevel.a2, [
        _summary('two'),
        _summary('silent', recorded: false),
        _summary('three'),
      ]),
    ],
  );

  @override
  Future<Unit> loadUnit(String unitId) async => Unit(
    id: unitId,
    level: CefrLevel.a1,
    number: 1,
    title: unitId,
    goals: const [],
    lessons: const [],
  );
}

/// Loading these once broke, but only in debug builds for the web. To run this
/// the same way: `flutter test --platform chrome test/written_units_test.dart`.
void main() {
  test('every written and recorded unit loads, in course order', () async {
    final container = ProviderContainer.test(
      retry: noAutomaticRetry,
      overrides: [contentRepositoryProvider.overrideWithValue(_SmallCourse())],
    );
    final units = container.listen(writtenUnitsProvider.future, (_, _) {});
    expect((await units.read()).map((u) => u.id), ['one', 'two', 'three']);
  });
}
