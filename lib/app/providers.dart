import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/services/audio_service.dart';
import '../data/models/models.dart';
import '../data/repositories/content_repository.dart';
import '../data/repositories/progress_repository.dart';

// ---- Services & repositories ------------------------------------------------

final contentRepositoryProvider =
    Provider<ContentRepository>((ref) => ContentRepository());

final progressRepositoryProvider =
    Provider<ProgressRepository>((ref) => ProgressRepository());

final audioServiceProvider = Provider<AudioService>((ref) {
  final service = AudioService();
  ref.onDispose(service.dispose);
  return service;
});

// ---- Content ------------------------------------------------------------------

final syllabusProvider = FutureProvider<Syllabus>(
  (ref) => ref.watch(contentRepositoryProvider).loadSyllabus(),
);

final unitProvider = FutureProvider.family<Unit, String>(
  (ref, unitId) => ref.watch(contentRepositoryProvider).loadUnit(unitId),
);

// ---- Progress -----------------------------------------------------------------

final progressProvider =
    AsyncNotifierProvider<ProgressNotifier, UserProgress>(ProgressNotifier.new);

class ProgressNotifier extends AsyncNotifier<UserProgress> {
  @override
  Future<UserProgress> build() =>
      ref.read(progressRepositoryProvider).loadProgress();

  Future<void> completeLesson(String lessonId) async {
    final current = state.value ?? const UserProgress();
    final updated = current.completeLesson(lessonId);
    state = AsyncData(updated);
    await ref.read(progressRepositoryProvider).saveProgress(updated);
  }
}
