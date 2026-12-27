import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/core/widgets/pompon/standing_pompon.dart';
import 'package:tutee/core/widgets/pompon/pompon_controller.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/features/lesson/drills/speaking/speaking_drill.dart';

import 'support/lesson_helpers.dart';

void main() {
  late FakeChecker checker;
  late List<String> ends;

  setUp(() {
    checker = FakeChecker();
    ends = [];
  });

  Future<void> sayIt(WidgetTester tester) async {
    await showDrill(
      tester,
      checker: checker,
      (_) => SpeakingDrill(
        exercise: const RepeatAfterMeExercise(
          id: 'r',
          prompt: '',
          answer: 'Bonsoir, madame.',
        ),
        item: null,
        onDone: () => ends.add('done'),
        onSkip: () => ends.add('skipped'),
      ),
    );
    await tapMic(tester, 'Start recording');
    await tapMic(tester, 'Stop recording');
  }

  Future<void> answer(WidgetTester tester, SpeechCheck? check) async {
    checker.answer.complete(check);
    await tester.pumpAndSettle();
  }

  SpeechCheck heard({required bool madame}) => SpeechCheck([
    const CheckedWord('Bonsoir', isClear: true),
    CheckedWord('madame', isClear: madame),
  ]);

  PomponReaction reaction(WidgetTester tester) => tester
      .widget<StandingPompon>(find.byType(StandingPompon))
      .controller!
      .reaction;

  testWidgets('every word clear: Pompon is happy', (tester) async {
    await sayIt(tester);
    expect(find.textContaining('Let me think'), findsOneWidget);
    await answer(tester, heard(madame: true));

    expect(checker.asked, [('mine.wav', 'Bonsoir, madame.')]);
    expect(find.text('I heard every word!'), findsOneWidget);
    expect(find.bySemanticsLabel('madame, good'), findsOneWidget);
    expect(reaction(tester), PomponReaction.happy);
    await tap(tester, 'Next');
    expect(ends, ['done']);
  });

  testWidgets('one unclear word is named, and he is never sad', (tester) async {
    await sayIt(tester);
    await answer(tester, heard(madame: false));

    expect(find.textContaining('Try “madame”'), findsOneWidget);
    expect(find.bySemanticsLabel('madame, try again'), findsOneWidget);
    expect(reaction(tester), PomponReaction.none);

    // A new take is checked afresh, without the old result.
    checker.answer = Completer();
    await tap(tester, 'Again');
    await tapMic(tester, 'Start recording');
    await tapMic(tester, 'Stop recording');
    expect(find.bySemanticsLabel('madame, try again'), findsNothing);
    expect(checker.asked, hasLength(2));
    await answer(tester, null);
  });

  testWidgets('both takes can be played before the result is in', (
    tester,
  ) async {
    await sayIt(tester);
    expect(find.bySemanticsLabel('Play You'), findsOneWidget);
    await tap(tester, 'Sounds good');
    expect(ends, ['done']);
    await answer(tester, null);
  });

  testWidgets('when it fails, the learner judges by ear', (tester) async {
    await sayIt(tester);
    checker.answer.completeError(StateError('offline'));
    await tester.pumpAndSettle();
    expect(find.textContaining('How close was it?'), findsOneWidget);
    expect(find.text('Sounds good'), findsOneWidget);
  });
}
