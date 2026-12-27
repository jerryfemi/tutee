import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../core/services/audio_service.dart';
import '../data/models/models.dart';
import '../data/repositories/content_repository.dart';
import '../data/repositories/progress_repository.dart';

part 'providers.g.dart';

// Each function or class below becomes a provider with "Provider" added:
//   unit(...)          -> unitProvider(unitId)
//   ProgressNotifier   -> progressProvider ("Notifier" is dropped)
//
// Plain @riverpod: thrown away when no screen is using it.
// keepAlive: true: stays for as long as the app runs.

// ---- Services & repositories ------------------------------------------------

@Riverpod(keepAlive: true)
ContentRepository contentRepository(Ref ref) => ContentRepository();

@Riverpod(keepAlive: true)
ProgressRepository progressRepository(Ref ref) => ProgressRepository();

@Riverpod(keepAlive: true)
AudioService audioService(Ref ref) {
  final service = AudioService();
  ref.onDispose(service.dispose);
  return service;
}

// ---- Content ------------------------------------------------------------------

@riverpod
Future<Syllabus> syllabus(Ref ref) =>
    ref.watch(contentRepositoryProvider).loadSyllabus();

@riverpod
Future<Unit> unit(Ref ref, String unitId) =>
    ref.watch(contentRepositoryProvider).loadUnit(unitId);

// ---- Progress -----------------------------------------------------------------

@Riverpod(keepAlive: true)
class ProgressNotifier extends _$ProgressNotifier {
  @override
  Future<UserProgress> build() =>
      ref.watch(progressRepositoryProvider).loadProgress();

  /// Keeps the learner's place after every answer. A finished run marks the
  /// lesson done.
  Future<void> saveLessonRun(Lesson lesson, LessonRun run) async {
    // Wait for saved progress first, so a quick tap can't overwrite it.
    final current = await future;
    final updated = run.isFinished(lesson)
        ? current.completeLesson(lesson.id)
        : current.copyWith(
            lessonRuns: {...current.lessonRuns, lesson.id: run},
          );
    state = AsyncData(updated);
    await ref.read(progressRepositoryProvider).saveProgress(updated);
  }
}
