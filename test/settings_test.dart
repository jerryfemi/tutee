import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/services/app_lines.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/data/repositories/progress_repository.dart';
import 'package:tutee/features/account/account_sheets.dart';

import 'support/app_helpers.dart';
import 'support/lesson_helpers.dart';

void main() {
  test('someone who chose the fastest speed before keeps it', () {
    final settings = LearnerSettings.fromJson({'speed': 'natural'});
    expect(settings.speed, SpeakingSpeed.fast);
    expect(settings.toJson()['speed'], 'natural');
  });

  Future<UserProgress> saved() => ProgressRepository().loadProgress();

  testWidgets('the plan and the speed can be changed', (tester) async {
    final audio = FakeAudio();
    await openApp(tester, location: '/me', audio: audio);
    await tap(tester, 'Your plan');
    await tap(tester, 'C1');
    await tap(tester, '1 hour');
    expect(find.textContaining('A1 in about 3 months'), findsOneWidget);
    await tap(tester, 'Done');
    expect(find.text('C1, 1 hour a day'), findsOneWidget);

    await tap(tester, 'Speaking speed');
    await tap(tester, 'Slow');
    expect(audio.played.single.$1, AppLines.speedSample.french);
    await tap(tester, 'Done');
    expect(find.text('Slow'), findsOneWidget);

    final progress = await saved();
    expect(progress.plan?.goal, CefrLevel.c1);
    expect(progress.settings.speed, SpeakingSpeed.slow);
  });

  testWidgets('English help can be turned off', (tester) async {
    await openApp(tester);
    expect(find.text('Shall we start?'), findsOneWidget);
    await tap(tester, 'Me');
    final row = find.text('Show English help');
    expect(tester.getSemantics(row), isSemantics(isToggled: true));
    await tapOn(tester, row);
    expect(tester.getSemantics(row), isSemantics(isToggled: false));
    await tap(tester, 'Home');
    expect(find.text('Shall we start?'), findsNothing);
  });

  testWidgets('the mic and the sound can be tested', (tester) async {
    final audio = FakeAudio();
    await openApp(tester, location: '/settings/sound', audio: audio);
    await tapMic(tester, 'Test the mic');
    expect(find.text('We can hear you'), findsOneWidget);
    await tapMic(tester, 'Stop');
    await tap(tester, 'Hear yourself');
    expect(audio.played.single.$1, 'mine.wav');
    await tap(tester, 'No');
    expect(find.textContaining('Turn the volume up'), findsOneWidget);
  });

  testWidgets('a blocked mic leads to help', (tester) async {
    await openApp(
      tester,
      location: '/settings/sound',
      recording: FakeRecording(hasMic: false),
    );
    await tapMic(tester, 'Test the mic');
    expect(find.textContaining('The mic is off'), findsOneWidget);
    await tap(tester, 'Still not working?');
    expect(find.text("Let's fix your mic"), findsOneWidget);
  });

  testWidgets('the credits name who made Pompon', (tester) async {
    await openApp(tester, location: '/settings/privacy');
    await tap(tester, 'Credits');
    expect(find.textContaining('ElmerVergara'), findsOneWidget);
    expect(find.textContaining('We added his reactions'), findsOneWidget);
    expect(find.textContaining('Kyutai TTS'), findsOneWidget);
  });

  testWidgets('deleting an account is never the easy choice', (tester) async {
    bool? sure;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async =>
                sure = await showDeleteAccountSheet(context, words: 9),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tap(tester, 'open');
    await tap(tester, 'Keep my account');
    expect(sure, isFalse);
    await tap(tester, 'open');
    await tap(tester, 'Delete everything');
    expect(sure, isTrue);
  });

  for (final page in ['/me', '/settings/sound', '/settings/privacy', '/settings/help']) {
    testWidgets('$page fits large text on a small phone', (tester) async {
      await openApp(
        tester,
        location: page,
        size: const Size(320, 568),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
    });
  }
}
