import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/core/services/sound.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/features/lesson/drills/speaking/compare_takes.dart';
import 'package:tutee/features/lesson/drills/speaking/speaking_drill.dart';
import 'package:tutee/features/lesson/drills/speaking/use_recorder.dart';

import 'support/lesson_helpers.dart';

const _say = RepeatAfterMeExercise(
  id: 'r',
  prompt: '',
  answer: 'Bonsoir, madame.',
);
const _item = LessonItem(
  id: 'bonsoir',
  type: LessonItemType.word,
  french: 'Bonsoir',
  english: 'Good evening',
  exampleFrench: 'Bonsoir, madame.',
  exampleEnglish: "Good evening, ma'am.",
);

void main() {
  late FakeAudio audio;
  late FakeRecording mic;
  late List<String> ends;

  setUp(() {
    audio = FakeAudio();
    mic = FakeRecording();
    ends = [];
  });

  Future<void> show(WidgetTester tester, [Exercise exercise = _say]) async {
    tester.view
      ..physicalSize = const Size(390, 760)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await showDrill(
      tester,
      audio: audio,
      recording: mic,
      (_) => SpeakingDrill(
        exercise: exercise,
        item: _item,
        onDone: () => ends.add('done'),
        onSkip: () => ends.add('skipped'),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('record, compare, try again, and be happy with it', (
    tester,
  ) async {
    await show(tester);
    expect(find.text("Good evening, ma'am."), findsOneWidget);

    await tapMic(tester, 'Start recording');
    expect(find.text("You're speaking"), findsOneWidget);
    expect(mic.isOn, isTrue);
    await tapMic(tester, 'Stop recording');
    expect(mic.isOn, isFalse);

    await tester.tap(find.bySemanticsLabel('Play Pompon'));
    await tester.tap(find.bySemanticsLabel('Play You'));
    expect(audio.played.map((p) => p.$1), ['Bonsoir, madame.', 'mine.wav']);

    await tap(tester, 'Again');
    expect(find.text('Tap and talk'), findsOneWidget);
    expect(ends, isEmpty);
    await tapMic(tester, 'Start recording');
    await tapMic(tester, 'Stop recording');
    await tap(tester, 'Sounds good');
    expect(ends, ['done']);
  });

  testWidgets('a line without a recording of its own plays the one it is given', (
    tester,
  ) async {
    await showDrill(
      tester,
      audio: audio,
      recording: mic,
      (_) => SpeakingDrill(
        exercise: const SayItExercise(
          id: 's',
          english: "Good evening, ma'am.",
          answer: 'Bonsoir, madame.',
        ),
        item: _item,
        audio: 'bonsoir_madame.mp3',
        onDone: () {},
        onSkip: () {},
      ),
    );
    await tapMic(tester, 'Start recording');
    await tapMic(tester, 'Stop recording');
    expect(
      tester.widget<CompareTakes>(find.byType(CompareTakes)).pompon,
      const Sound.french('Bonsoir, madame.', asset: 'bonsoir_madame.mp3'),
    );
  });

  testWidgets('without a mic it says why, and can be tried again or skipped', (
    tester,
  ) async {
    mic.hasMic = false;
    await show(tester);
    await tapMic(tester, 'Start recording');
    expect(find.textContaining("I can't hear you."), findsOneWidget);

    mic.hasMic = true;
    await tapMic(tester, 'Start recording');
    expect(find.text("Tap when you're done"), findsOneWidget);
    await tester.tap(find.text("I can't speak now"));
    expect(ends, ['skipped']);
  });

  testWidgets('the mic never stays on by itself', (tester) async {
    await show(tester);
    await tapMic(tester, 'Start recording');
    await tester.pump(longestTake);
    await tester.pump();
    expect(mic.isOn, isFalse);
    expect(find.text('Listen to both'), findsOneWidget);
    await tap(tester, 'Again');

    // Leaving the app stops it too.
    await tapMic(tester, 'Start recording');
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    expect(mic.isOn, isTrue, reason: 'only covered for a moment');
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    await tester.pump();
    expect(mic.isOn, isFalse);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
  });

  testWidgets('from memory: the French shows only as a hint, or afterwards', (
    tester,
  ) async {
    await show(
      tester,
      const SayItExercise(
        id: 's',
        english: 'Good evening!',
        answer: 'Bonsoir, madame.',
      ),
    );
    expect(find.textContaining('madame'), findsNothing);
    await tap(tester, 'Hint');
    expect(find.text('Bonsoir'), findsOneWidget);
    expect(find.text('Hint'), findsNothing);
    expect(find.textContaining('madame'), findsNothing);

    await tapMic(tester, 'Start recording');
    await tapMic(tester, 'Stop recording');
    expect(find.text('Bonsoir, madame.'), findsOneWidget);
  });
}
