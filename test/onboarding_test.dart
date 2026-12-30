import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/core/text/french_text.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/data/repositories/progress_repository.dart';

import 'support/app_helpers.dart';
import 'support/lesson_helpers.dart';

void main() {
  Future<UserProgress> saved() => ProgressRepository().loadProgress();

  testWidgets('someone new says a word, makes a plan and starts lesson 1', (
    tester,
  ) async {
    final router = await openApp(tester, progress: const UserProgress());
    expect(router.location, '/welcome');

    await tap(tester, 'Turn on my mic');
    await tapMic(tester, 'Start recording');
    await tapMic(tester, 'Stop recording');
    await tap(tester, 'Sounds good');
    expect(find.text('You just spoke French.'), findsOneWidget);
    await tap(tester, 'Keep going');

    await tester.enterText(find.byType(TextField), ' Ada ');
    await tester.pumpAndSettle();
    await tap(tester, 'Continue');
    await tap(tester, 'B1');
    await tap(tester, '2 hours');
    expect(
      find.text('Your plan: B1, 2 hours a day. Next stop: A1 in about 6 weeks.'),
      findsOneWidget,
    );
    await tap(tester, 'Build my plan');

    expect(find.text('Your plan is ready, Ada.'), findsOneWidget);
    expect(find.text('A1 in about 6 weeks'), findsOneWidget);
    expect(
      (await saved()).plan,
      const LearnerPlan(
        name: 'Ada',
        goal: CefrLevel.b1,
        minutesPerDay: 120,
      ),
    );
    await tap(tester, "Let's go");
    expect(router.location, '/');
    expect(find.text('This is Home'), findsOneWidget);
  });

  testWidgets('no mic and no name are fine too', (tester) async {
    await openApp(
      tester,
      progress: const UserProgress(),
      recording: FakeRecording(hasMic: false),
    );
    await tap(tester, 'Turn on my mic');
    expect(find.text('The mic is off'), findsOneWidget);
    await tap(tester, 'Go on without it');
    await tap(tester, "I'd rather not say");
    await tap(tester, 'Build my plan');
    expect(find.text('Your plan is ready.'), findsOneWidget);
  });

  testWidgets('an hour a day is suggested for B2 and up', (tester) async {
    await openApp(tester, progress: const UserProgress());
    await tap(tester, 'Not now');
    await tap(tester, "I'd rather not say");
    // B2 is the goal until another one is picked.
    expect(find.text('Suggested for B2'), findsOneWidget);
    await tap(tester, 'B1');
    expect(find.textContaining('Suggested'), findsNothing);
    await tap(tester, 'C1');
    expect(find.text('Suggested for C1'), findsOneWidget);
  });

  testWidgets('going back keeps the answers', (tester) async {
    await openApp(tester, progress: const UserProgress());
    await tap(tester, 'Not now');
    await tester.enterText(find.byType(TextField), 'Ada');
    await tester.pumpAndSettle();
    await tap(tester, 'Continue');
    await tapOn(tester, find.byTooltip('Back'));
    expect(find.text('Ada'), findsOneWidget);
    // The phone's own back does the same.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Turn on my mic'), findsOneWidget);
  });

  testWidgets('a learner from before the welcome goes straight to Home', (
    tester,
  ) async {
    final router = await openApp(
      tester,
      progress: const UserProgress(completedLessonIds: {'a1-u01-l1'}),
    );
    expect(router.location, '/');
    expect(find.text('Salut !'.withFrenchSpacing), findsOneWidget);
    expect(find.text('Good to see you.'), findsOneWidget);
  });

  testWidgets('Home and the road know the plan', (tester) async {
    await openApp(
      tester,
      progress: UserProgress(
        plan: const LearnerPlan(name: 'Ada'),
        completedLessonIds: const {'a1-u01-l1'},
        lastStudyDate: DateTime.now(),
        minutesThatDay: 11,
      ),
    );
    expect(find.text('Salut, Ada !'.withFrenchSpacing), findsOneWidget);
    expect(find.textContaining('9 minutes left today'), findsOneWidget);
    await tap(tester, 'Road');
    expect(find.textContaining('Goal: B2'), findsOneWidget);
    expect(find.text('Your goal'), findsOneWidget);
  });

  testWidgets('large text on a small phone still fits', (tester) async {
    await openApp(
      tester,
      progress: const UserProgress(),
      size: const Size(320, 568),
      textScale: 2,
    );
    for (final button in [
      'Turn on my mic',
      "I can't speak now",
      "I'd rather not say",
      'Build my plan',
    ]) {
      expect(tester.takeException(), isNull, reason: 'before $button');
      await tap(tester, button);
    }
    expect(tester.takeException(), isNull);
  });

  test('the daily goal counts one day at a time', () {
    final day = DateTime(2026, 3, 1, 9);
    final once = const UserProgress(
      plan: LearnerPlan(),
    ).finishReview(minutes: 5, now: day);
    final twice = once.finishReview(minutes: 6, now: day);
    expect(twice.minutesLeftOn(day), 9);
    final tomorrow = day.add(const Duration(days: 1));
    expect(twice.minutesLeftOn(tomorrow), 20);
    expect(
      twice.finishReview(minutes: 30, now: tomorrow).minutesLeftOn(tomorrow),
      0,
    );
  });
}
