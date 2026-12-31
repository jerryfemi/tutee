import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/models/models.dart';
import '../domain/course/course_map.dart';
import '../domain/course/next_lesson.dart';
import 'providers.dart';

part 'course_providers.g.dart';

/// Every unit that is written, in course order.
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

/// Pompon's recording of each word taught and of its example, by the French.
@riverpod
Future<Map<String, String>> wordRecordings(Ref ref) async => {
  for (final item in (await ref.watch(lessonItemsProvider.future)).values) ...{
    item.french: ?item.audio,
    ?item.exampleFrench: ?item.exampleAudio,
  },
};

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
