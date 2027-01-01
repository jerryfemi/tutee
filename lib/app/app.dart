import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/widgets/motion/tap_spot.dart';
import '../features/opening/opening_curtain.dart';
import 'reminder_providers.dart';
import 'router.dart';
import 'theme.dart';
import 'unit_audio_providers.dart';

class TuteeApp extends ConsumerWidget {
  const TuteeApp({super.key, this.router, this.opening = false});

  /// For tests that start on another screen.
  final GoRouter? router;

  /// Whether the app starts with its opening screen.
  final bool opening;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Kept up to date for as long as the app is open.
    ref
      ..listen(plannedRemindersProvider, (_, _) {})
      ..listen(audioAheadProvider, (_, _) {})
      ..listen(audioUpdatesProvider, (_, _) {});

    return MaterialApp.router(
      title: 'Tutee',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      // Dark theme isn't designed yet, so the app stays light for now.
      themeMode: ThemeMode.light,
      routerConfig: router ?? appRouter,
      builder: (context, child) => TapSpot(
        child: opening ? OpeningCurtain(child: child!) : child!,
      ),
    );
  }
}
