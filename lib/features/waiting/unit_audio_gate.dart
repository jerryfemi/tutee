import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/course_providers.dart';
import '../../app/providers.dart';
import '../../app/unit_audio_providers.dart';
import '../../core/widgets/async_view.dart';
import '../../domain/audio/unit_audio.dart';
import 'level_preparing.dart';
import 'no_internet.dart';
import 'unit_preparing.dart';
import 'waiting_for_wifi.dart';

/// Opens [child] once the unit's recordings are on the phone. Until then the
/// learner sees how the download goes, or what it waits for.
class UnitAudioGate extends ConsumerWidget {
  const UnitAudioGate({super.key, required this.unitId, required this.child});

  final String unitId;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = unitAudioProvider(unitId);
    void retry() => ref.invalidate(provider);
    void close() => context.canPop() ? context.pop() : context.go('/road');
    void finishedLessons() => context.go('/road');

    return AsyncView(
      value: ref.watch(provider),
      onRetry: retry,
      builder: (audio) => switch (audio) {
        AudioReady() => child,
        AudioPreparing(:final progress) => _Preparing(
          unitId: unitId,
          progress: progress,
          onClose: close,
        ),
        AudioOffline() => NoInternet(
          onRetry: retry,
          onFinishedLessons: finishedLessons,
          onClose: close,
        ),
        AudioWaitingForWifi(:final bytes) => WaitingForWifi(
          bytes: bytes,
          onUseMobileData: ref
              .read(mobileDataOnceProvider(unitId).notifier)
              .allow,
          onFinishedLessons: finishedLessons,
          onClose: close,
        ),
      },
    );
  }
}

/// The road to a new level for its first unit, and the unit itself after that.
class _Preparing extends ConsumerWidget {
  const _Preparing({
    required this.unitId,
    required this.progress,
    required this.onClose,
  });

  final String unitId;
  final double progress;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncView(
      value: ref.watch(syllabusProvider),
      onRetry: () => reloadCourse(ref),
      builder: (syllabus) {
        final level = syllabus.levels.firstWhere(
          (level) => level.units.any((unit) => unit.id == unitId),
        );
        final index = level.units.indexWhere((unit) => unit.id == unitId);
        final title = level.units[index].title;
        return index == 0
            ? LevelPreparing(
                level: level.level.code,
                firstUnit: title,
                progress: progress,
                onClose: onClose,
              )
            : UnitPreparing(
                number: index + 1,
                title: title,
                progress: progress,
                onClose: onClose,
              );
      },
    );
  }
}
