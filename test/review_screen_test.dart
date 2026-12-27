import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/text/french_text.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/data/repositories/progress_repository.dart';
import 'package:tutee/features/streak/streak_screen.dart';

import 'support/app_helpers.dart';
import 'support/lesson_helpers.dart';

void main() {
  final yesterday = DateTime.now().subtract(const Duration(days: 1));
  final progress = UserProgress(
    completedLessonIds: const {'a1-u01-l1'},
    streakDays: 1,
    lastStudyDate: yesterday,
  );

  Future<void> grade(WidgetTester tester, String label) async {
    await tap(tester, 'Show answer');
    await tap(tester, label);
  }

  testWidgets('review every word, then the streak, then back', (tester) async {
    final audio = FakeAudio();
    final router = await openApp(
      tester,
      location: '/practice',
      progress: progress,
      cards: waitingCards().take(2).toList(),
      audio: audio,
    );
    expect(find.text('Ready to review'), findsOneWidget);
    await tap(tester, 'Start');
    expect(audio.played.last.$1, 'Bonjour');
    expect(find.text('Hello / Good morning'), findsNothing);

    await tap(tester, 'Show answer');
    expect(find.text('Hello / Good morning'), findsOneWidget);
    expect(find.text('bon-ZHOOR'), findsOneWidget);
    expect(find.text('3 days'), findsOneWidget);
    await tap(tester, 'Again');
    await grade(tester, 'Good');
    // The forgotten one is back.
    expect(find.text('Bonjour'), findsOneWidget);
    await grade(tester, 'Good');

    expect(find.text("C'est fini !".withFrenchSpacing), findsOneWidget);
    expect(find.text('All done for today.'), findsOneWidget);
    expect(find.text('Next review tomorrow'), findsOneWidget);
    await tap(tester, 'Back to practice');
    expect(find.byType(StreakScreen), findsOneWidget);
    await tester.pump(AppMotion.streakTick);
    expect(find.text('2'), findsOneWidget);
    await tap(tester, 'Keep going');
    expect(router.location, '/practice');
    expect(
      find.text("C'est tout frais !".withFrenchSpacing),
      findsOneWidget,
    );

    final saved = await ProgressRepository().loadProgress();
    expect(saved.streakDays, 2);
  });

  testWidgets('leaving halfway keeps what was answered', (tester) async {
    await openApp(
      tester,
      location: '/practice',
      progress: progress,
      cards: waitingCards(),
    );
    await tap(tester, 'Start');
    await grade(tester, 'Easy');
    await tapOn(tester, find.byTooltip('Stop reviewing'));
    expect(find.text('8 words'), findsOneWidget);
    // Not a finished review, so not a day of study.
    final saved = await ProgressRepository().loadProgress();
    expect(saved.streakDays, 1);
  });

  testWidgets('without any words yet it leads to the lessons', (tester) async {
    final router = await openApp(tester, location: '/practice');
    await tap(tester, 'Go to your lessons');
    expect(router.location, '/');
  });

  testWidgets('fits a small phone with large text', (tester) async {
    await openApp(
      tester,
      location: '/practice',
      progress: progress,
      cards: waitingCards(),
      size: const Size(320, 568),
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
    await tap(tester, 'Start');
    expect(tester.takeException(), isNull);
    await tap(tester, 'Show answer');
    expect(tester.takeException(), isNull);
  });
}
