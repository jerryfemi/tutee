import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../core/services/audio_service.dart';
import '../core/services/recording_service.dart';
import '../core/services/speech_checker.dart';
import '../data/models/models.dart';
import '../data/repositories/content_repository.dart';
import '../data/repositories/progress_repository.dart';
import '../domain/srs/lesson_cards.dart';
import 'audio_files_providers.dart';

part 'providers.g.dart';

// Each function or class below becomes a provider with "Provider" added:
//   unit(...)          -> unitProvider(unitId)
//   ProgressNotifier   -> progressProvider ("Notifier" is dropped)
//
// Plain @riverpod: thrown away when no screen is using it.
// keepAlive: true: stays for as long as the app runs.

/// Riverpod would try failed providers again by itself, for most of a minute.
/// Everything is on the device, so that rarely helps, and Pompon would seem to
/// be loading all that time. The learner gets "Try again" straight away.
Duration? noAutomaticRetry(int retryCount, Object error) => null;

// ---- Services & repositories ------------------------------------------------

@Riverpod(keepAlive: true)
ContentRepository contentRepository(Ref ref) => ContentRepository();

@Riverpod(keepAlive: true)
ProgressRepository progressRepository(Ref ref) => ProgressRepository();

@Riverpod(keepAlive: true)
AudioService audioService(Ref ref) {
  final service = AudioService(
    null,
    null,
    null,
    ref.watch(findDownloadedProvider),
  );
  ref.listen(
    progressProvider.select((p) => p.value?.settings.speed),
    (_, speed) => service.pace = (speed ?? SpeakingSpeed.normal).pace,
    fireImmediately: true,
  );
  ref.onDispose(service.dispose);
  return service;
}

/// Lives only while a speaking drill is open, so the mic is let go after.
@riverpod
RecordingService recordingService(Ref ref) {
  final service = RecordingService();
  ref.onDispose(service.dispose);
  return service;
}

/// Null until the backend can check speech (step 5.4). Speaking drills then let
/// the learner judge by ear.
@riverpod
SpeechChecker? speechChecker(Ref ref) => null;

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
  /// lesson done and adds its words to the review cards.
  Future<void> saveLessonRun(Lesson lesson, LessonRun run) async {
    // Wait for saved progress first, so a quick tap can't overwrite it.
    final current = await future;
    final now = DateTime.now();
    final finished = run.isFinished(lesson);
    final updated = finished
        ? current.finishLesson(lesson.id, run, now: now)
        : current.copyWith(
            lessonRuns: {...current.lessonRuns, lesson.id: run},
          );
    state = AsyncData(updated);
    final cards = ref.read(cardsProvider.notifier);
    await ref.read(progressRepositoryProvider).saveProgress(updated);
    if (finished) await cards.addLesson(lesson, run, now: now);
  }

  Future<void> finishReview({required int minutes, required DateTime now}) =>
      _change((p) => p.finishReview(minutes: minutes, now: now));

  /// Keeps what was missed and done after every answer in a practice, so
  /// leaving halfway loses nothing.
  Future<void> savePractice(LessonRun run) =>
      _change((p) => p.withPractice(run));

  Future<void> finishPractice(
    LessonRun run, {
    required bool isPick,
    required DateTime now,
  }) => _change((p) => p.finishPractice(run, isPick: isPick, now: now));

  Future<void> setPlan(LearnerPlan plan) =>
      _change((p) => p.copyWith(plan: plan));

  Future<void> setSettings(LearnerSettings settings) =>
      _change((p) => p.copyWith(settings: settings));

  Future<void> setUntimedWordFlash(bool untimed) =>
      _change((p) => p.copyWith(untimedWordFlash: untimed));

  Future<void> sawRoad(double place) =>
      _change((p) => p.copyWith(lastRoadPlace: place));

  Future<void> _change(UserProgress Function(UserProgress) change) async {
    final current = await future;
    final updated = change(current);
    if (updated == current) return;
    state = AsyncData(updated);
    await ref.read(progressRepositoryProvider).saveProgress(updated);
  }
}

/// Whether Pompon's French lines have English under them.
@riverpod
bool showEnglish(Ref ref) =>
    ref.watch(progressProvider.select((p) => p.value?.settings.showEnglish)) ??
    true;

/// Every review card the learner has.
@Riverpod(keepAlive: true)
class CardsNotifier extends _$CardsNotifier {
  @override
  Future<List<VocabCard>> build() =>
      ref.watch(progressRepositoryProvider).loadCards();

  Future<void> addLesson(
    Lesson lesson,
    LessonRun run, {
    required DateTime now,
  }) async {
    await _save(withLessonCards(await future, lesson, run, now: now));
  }

  /// Replaces the saved card with [card] after a review.
  Future<void> updateCard(VocabCard card) async => _save([
    for (final saved in await future) saved.id == card.id ? card : saved,
  ]);

  Future<void> _save(List<VocabCard> cards) async {
    state = AsyncData(cards);
    await ref.read(progressRepositoryProvider).saveCards(cards);
  }
}
