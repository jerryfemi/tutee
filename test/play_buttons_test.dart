import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/core/icons/app_icons.dart';
import 'package:tutee/core/services/sound.dart';
import 'package:tutee/core/widgets/speaker_button.dart';
import 'package:tutee/features/lesson/drills/speaking/compare_takes.dart';

import 'support/lesson_helpers.dart';

/// Every play button shows a stop icon while its own sound plays.
void main() {
  const bonjour = FrenchSound('Bonjour');
  late FakeAudio audio;
  setUp(() => audio = FakeAudio()..holds = true);

  Finder icon(AppIcons icon) =>
      find.byWidgetPredicate((w) => w is AppIcon && w.icon == icon);

  for (final (name, button) in [
    ('the quiet button', const SpeakerButton(bonjour)),
    ('the round button', const ListenButton(bonjour)),
    (
      'the link',
      const SoundLink('Hear it', sound: bonjour, icon: AppIcons.listen),
    ),
  ]) {
    testWidgets('$name plays, then stops', (tester) async {
      await showDrill(tester, (_) => Center(child: button), audio: audio);
      expect(icon(AppIcons.listen), findsOneWidget);

      await tester.tap(icon(AppIcons.listen));
      await tester.pumpAndSettle();
      expect(icon(AppIcons.stop), findsOneWidget);
      expect(icon(AppIcons.listen), findsNothing);

      await tester.tap(icon(AppIcons.stop));
      await tester.pumpAndSettle();
      expect(audio.playing.value, isNull);
      expect(icon(AppIcons.listen), findsOneWidget);
      expect(audio.played, hasLength(1), reason: 'the second tap stops');
    });
  }

  testWidgets("Pompon's take and the learner's show their own state", (
    tester,
  ) async {
    await showDrill(
      tester,
      (_) => CompareTakes(
        pompon: bonjour,
        mine: const Sound.recording('mine.wav'),
        seconds: 2,
        onAgain: () {},
        onDone: () {},
      ),
      audio: audio,
    );
    await tester.tap(find.bySemanticsLabel('Play Pompon'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Stop Pompon'), findsOneWidget);
    expect(find.bySemanticsLabel('Play You'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Play You'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Play Pompon'), findsOneWidget);
    expect(find.bySemanticsLabel('Stop You'), findsOneWidget);

    audio.playing.value = null; // it ended
    await tester.pump();
    expect(find.bySemanticsLabel('Play You'), findsOneWidget);
    expect(icon(AppIcons.stop), findsNothing);
  });
}
