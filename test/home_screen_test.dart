import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/text/french_text.dart';
import 'package:tutee/core/widgets/pompon/pompon.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/features/streak/streak_pill.dart';

import 'support/app_helpers.dart';
import 'support/written_units.dart';

void main() {
  final yesterday = DateTime.now().subtract(const Duration(days: 1));
  final inLesson2 = UserProgress(
    completedLessonIds: const {'a1-u01-l1'},
    lessonRuns: const {
      'a1-u01-l2': LessonRun(doneIds: {'a1-u01-l2-e1'}),
    },
    streakDays: 4,
    bestStreak: 15,
    lastStudyDate: yesterday,
  );

  testWidgets('a first day goes straight to lesson 1', (tester) async {
    final router = await openApp(tester);
    expect(find.text('Bienvenue !'.withFrenchSpacing), findsOneWidget);
    expect(find.text('15 min'), findsOneWidget);
    await tester.tap(find.text('Start lesson 1'));
    await tester.pumpAndSettle();
    expect(router.location, '/unit/a1-u01/lesson/a1-u01-l1');
  });

  testWidgets('later it continues where the learner stopped', (tester) async {
    final router = await openApp(tester, progress: inLesson2, cards: waitingCards());
    expect(find.text("What's your name?"), findsOneWidget);
    expect(find.text('15 min left'), findsOneWidget);
    expect(find.text('Review 9 words'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(router.location, '/unit/a1-u01/lesson/a1-u01-l2');
  });

  testWidgets('Pompon waves hello, then rests', (tester) async {
    Pompon pompon() => tester.widget(find.byType(Pompon));
    await openApp(tester);
    expect(pompon().reaction, PomponReaction.wave);
    await tester.pump(AppMotion.wave);
    expect(pompon().reaction, PomponReaction.none);
  });

  testWidgets('the streak opens its sheet, which leads to the lesson', (
    tester,
  ) async {
    final router = await openApp(tester, progress: inLesson2);
    await tester.tap(find.byType(StreakPill));
    await tester.pumpAndSettle();
    expect(find.text('4 days in a row'), findsOneWidget);
    expect(find.text('Your best so far is 15.'), findsOneWidget);
    await tester.tap(find.text('Continue').last);
    await tester.pumpAndSettle();
    expect(router.location, '/unit/a1-u01/lesson/a1-u01-l2');
  });

  testWidgets('with every lesson done there is still something to do', (
    tester,
  ) async {
    await openApp(
      tester,
      progress: UserProgress(
        completedLessonIds: {
          for (final unit in writtenUnits)
            for (final lesson in unit.lessons) lesson.id,
        },
        streakDays: 1,
        lastStudyDate: DateTime.now(),
      ),
    );
    expect(find.text('Review words'), findsOneWidget);
    expect(find.text('Done for today'), findsOneWidget);
  });

  testWidgets('large text on a small phone still fits', (tester) async {
    await openApp(
      tester,
      progress: inLesson2,
      cards: waitingCards(),
      size: const Size(320, 568),
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
    await tester.tap(find.byType(StreakPill));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
