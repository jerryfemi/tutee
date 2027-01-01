import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/models/models.dart';
import '../domain/course/course_map.dart';
import '../domain/course/next_lesson.dart';
import '../domain/course/recordings.dart';
import 'providers.dart';

part 'course_providers.g.dart';

/// Whether a learner can open a unit: it is written, and Pompon recorded it.
@riverpod
Future<bool> unitIsOpen(Ref ref, String unitId) async {
  final syllabus = await ref.watch(syllabusProvider.future);
  return syllabus.findUnit(unitId)?.isAvailable ?? false;
}

/// Whether every recorded unit and lesson is open from the start. Only in a
/// test build, made with `--dart-define=UNLOCK_ALL=true`, so that later levels
/// can be tried on a phone without finishing the ones before them.
@riverpod
bool unlockAll(Ref ref) => const bool.fromEnvironment('UNLOCK_ALL');

/// Every unit that is written and recorded, in course order.
@riverpod
Future<List<Unit>> writtenUnits(Ref ref) async {
  final syllabus = await ref.watch(syllabusProvider.future);
  // No await inside the loops: debug builds for the web lose the loop's
  // variables there, and nothing loads.
  return Future.wait([
    for (final level in syllabus.levels)
      for (final unit in level.units)
        if (unit.isAvailable) ref.watch(unitProvider(unit.id).future),
  ]);
}

/// Loads the course again after it failed, for "Try again". A screen's own
/// provider is not enough: what failed is often one that it waits for.
void reloadCourse(WidgetRef ref) {
  ref
    ..invalidate(syllabusProvider)
    ..invalidate(unitProvider)
    ..invalidate(writtenUnitsProvider);
  // Saved on the device, so only read again when that is what failed.
  if (ref.read(progressProvider).hasError) ref.invalidate(progressProvider);
  if (ref.read(cardsProvider).hasError) ref.invalidate(cardsProvider);
}

/// Every written word and phrase by id, for what a review card doesn't hold:
/// how it sounds, and an example.
@riverpod
Future<Map<String, LessonItem>> lessonItems(Ref ref) async => {
  for (final unit in await ref.watch(writtenUnitsProvider.future))
    for (final item in unit.allItems) item.id: item,
};

/// Pompon's recordings of words, examples and right answers, by the French.
@riverpod
Future<Recordings> recordings(Ref ref) async =>
    Recordings.inUnits(await ref.watch(writtenUnitsProvider.future));

/// Null when every written lesson is done.
@riverpod
Future<NextLesson?> nextLesson(Ref ref) async {
  // Both watched before waiting, so neither is let go of in between.
  final units = ref.watch(writtenUnitsProvider.future);
  final progress = ref.watch(progressProvider.future);
  return NextLesson.find(await units, await progress);
}

@riverpod
Future<CourseMap> courseMap(Ref ref) async {
  final syllabus = ref.watch(syllabusProvider.future);
  final units = ref.watch(writtenUnitsProvider.future);
  final progress = ref.watch(progressProvider.future);
  return CourseMap.of(await syllabus, await units, await progress);
}
