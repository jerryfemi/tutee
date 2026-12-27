import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../core/services/notification_service.dart';
import '../domain/reminder_plan.dart';
import '../features/reminders/reminder_words.dart';
import 'now_provider.dart';
import 'providers.dart';

part 'reminder_providers.g.dart';

@Riverpod(keepAlive: true)
NotificationService notificationService(Ref ref) => NotificationService();

/// Plans the reminders again whenever something changes them: the settings, a
/// lesson, a review, or opening the app.
@Riverpod(keepAlive: true)
Future<void> plannedReminders(Ref ref) async {
  final service = ref.watch(notificationServiceProvider);
  if (!service.isSupported) return;

  final now = ref.watch(nowProvider);
  // Not after every answer in a lesson: only what the plan is made of.
  final learner = ref.watch(
    progressProvider.selectAsync(
      (p) => (
        reminders: p.settings.reminders,
        lastStudied: p.lastStudyDate,
        streak: p.streakDays,
      ),
    ),
  );
  final cards = ref.watch(cardsProvider.future);
  final (:reminders, :lastStudied, :streak) = await learner;

  await service.replaceAll([
    for (final planned in planReminders(
      reminders: reminders,
      cards: await cards,
      lastStudied: lastStudied,
      streak: streak,
      now: now,
    ))
      planned.notice,
  ]);
}
