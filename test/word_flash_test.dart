import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/widgets/option_tile.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/data/repositories/progress_repository.dart';
import 'package:tutee/features/lesson/drills/word_flash.dart';

import 'support/lesson_helpers.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  const pairs = {'Merci': 'Thank you', 'Salut': 'Hi', 'Oui': 'Yes'};
  const flash = SpeedRoundExercise(id: 's', pairs: pairs, secondsPerWord: 3);
  const almost = Duration(milliseconds: 2900);
  const rest = Duration(milliseconds: 200);

  Future<List<AnswerGrade>> start(WidgetTester tester) async {
    final grades = await showDrill(
      tester,
      (onAnswer) => WordFlash(exercise: flash, onAnswer: onAnswer),
    );
    await tester.pump();
    // Nothing runs before Start.
    await tester.pump(const Duration(seconds: 10));
    await tester.tap(find.text('Start'));
    await tester.pump();
    return grades;
  }

  String word(WidgetTester tester) =>
      pairs.keys.firstWhere((w) => find.text(w).evaluate().isNotEmpty);

  bool misses(WidgetTester tester) => tester
      .widgetList<OptionTile>(find.byType(OptionTile))
      .any((t) => t.state != OptionTileState.idle);

  testWidgets('running out of time shows the answer, then moves on', (
    tester,
  ) async {
    final grades = await start(tester);
    for (var i = 1; i <= 3; i++) {
      final current = word(tester);
      await tester.pump(almost);
      expect(misses(tester), isFalse);
      await tester.pump(rest);
      await tester.pump();
      expect(stateOf(tester, pairs[current]!), OptionTileState.correct);
      await tester.pump(AppMotion.flashMiss);
      await tester.pump();
    }
    expect(grades, [AnswerGrade.tryAgain]);
    expect(find.text('0 / 3'), findsOneWidget);
    expect(find.text('Merci · Thank you'), findsOneWidget);
    await tester.pumpAndSettle();
  });

  testWidgets('a wrong pick shows both, and the streak starts again', (
    tester,
  ) async {
    final grades = await start(tester);
    for (var i = 0; i < 2; i++) {
      await tester.tap(tile(pairs[word(tester)]!));
      await tester.pump();
      await tester.pump(AppMotion.flashRight);
      await tester.pump();
    }
    expect(find.text('2 in a row'), findsOneWidget);
    final right = pairs[word(tester)]!;
    final wrong = pairs.values.firstWhere((v) => v != right);
    await tester.tap(tile(wrong));
    await tester.pump();
    expect(stateOf(tester, wrong), OptionTileState.retry);
    expect(stateOf(tester, right), OptionTileState.correct);
    expect(find.text('2 in a row'), findsNothing);
    await tester.pump(AppMotion.flashMiss);
    await tester.pumpAndSettle();
    expect(grades, [AnswerGrade.mostlyRight]);
  });

  testWidgets('without the timer a word waits, and that is remembered', (
    tester,
  ) async {
    await start(tester);
    await tester.tap(find.text('No timer'));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(minutes: 2));
    expect(misses(tester), isFalse);
    expect(find.text('1 of 3'), findsOneWidget);
    final saved = await ProgressRepository().loadProgress();
    expect(saved.untimedWordFlash, isTrue);
  });

  testWidgets('a word waits while something covers the lesson', (tester) async {
    await start(tester);
    final context = tester.element(find.byType(WordFlash));
    showDialog<void>(context: context, builder: (_) => const Text('Leave?'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 30));
    expect(misses(tester), isFalse);

    Navigator.of(context).pop();
    await tester.pump();
    await tester.pump(almost);
    expect(misses(tester), isFalse, reason: 'full time again');
    await tester.pump(rest);
    await tester.pump();
    expect(misses(tester), isTrue);
    await tester.pump(AppMotion.flashMiss);
  });

  testWidgets('there is no countdown with a screen reader on', (tester) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(accessibleNavigation: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await start(tester);
    await tester.pump(const Duration(minutes: 1));
    expect(misses(tester), isFalse);
    expect(find.text('No timer'), findsNothing);
  });
}
