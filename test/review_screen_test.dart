import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/text/french_text.dart';
import 'package:tutee/core/widgets/option_tile.dart';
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

  /// The meaning of the word on the card, from [cards].
  String meaning(WidgetTester tester, List<VocabCard> cards) => cards
      .firstWhere(
        (c) => find.text(c.french.withFrenchSpacing).evaluate().isNotEmpty,
      )
      .english;

  /// A meaning on offer that isn't [right].
  Finder otherThan(String right) =>
      find.byWidgetPredicate((w) => w is OptionTile && w.text != right).first;

  Future<void> skipSpeaking(WidgetTester tester) async {
    final skip = find.text("I can't speak now");
    if (skip.evaluate().isNotEmpty) await tapOn(tester, skip);
  }

  Future<void> grade(
    WidgetTester tester,
    List<VocabCard> cards,
    String label,
  ) async {
    await skipSpeaking(tester);
    await tapOn(tester, tile(meaning(tester, cards)));
    await tap(tester, label);
  }

  testWidgets('say the word, hear both, then pick what it means', (
    tester,
  ) async {
    final audio = FakeAudio();
    final cards = waitingCards().take(1).toList();
    await openApp(
      tester,
      location: '/practice',
      progress: progress,
      cards: cards,
      audio: audio,
    );
    await tap(tester, 'Review 1 word');
    // Nothing gives the meaning away before it is said.
    expect(find.text('Say it out loud'), findsOneWidget);
    expect(find.byType(OptionTile), findsNothing);

    await tapMic(tester, 'Start recording');
    await tapMic(tester, 'Stop recording');
    await tester.tap(find.bySemanticsLabel('Play You'));
    expect(audio.played.last.$1, 'mine.wav');
    await tap(tester, 'Sounds good');

    expect(find.text('What does it mean?'), findsOneWidget);
    expect(find.byType(OptionTile), findsNWidgets(3));
    await tapOn(tester, tile(cards.single.english));
    expect(find.text('You got it!'), findsOneWidget);
    expect(find.text('bon-ZHOOR'), findsOneWidget);
    // A word picked right can't be graded as forgotten.
    expect(find.text('Again'), findsNothing);
    expect(find.text('3 days'), findsOneWidget);
  });

  testWidgets('review every word, then the streak, then back', (tester) async {
    final audio = FakeAudio();
    final router = await openApp(
      tester,
      location: '/practice',
      progress: progress,
      cards: waitingCards().take(2).toList(),
      audio: audio,
    );
    await tap(tester, 'Review 2 words');
    expect(audio.played.last.$1, 'Bonjour');
    final cards = waitingCards().take(2).toList();

    await skipSpeaking(tester);
    expect(find.text('bon-ZHOOR'), findsNothing);
    await tapOn(tester, otherThan(cards.first.english));
    expect(find.textContaining('So close. You picked'), findsOneWidget);
    expect(find.text(cards.first.english), findsOneWidget);
    expect(find.text('Easy'), findsNothing);
    await tap(tester, 'Next');

    // "I can't speak now" holds for the rest of the review.
    expect(find.text("I can't speak now"), findsNothing);
    await grade(tester, cards, 'Good');
    // The forgotten one is back.
    expect(find.text('Bonjour'), findsOneWidget);
    await grade(tester, cards, 'Good');

    expect(find.text("C'est fini !".withFrenchSpacing), findsOneWidget);
    expect(find.text('All done for today.'), findsOneWidget);
    expect(find.text('Next review tomorrow'), findsOneWidget);
    await tap(tester, 'Back to practice');
    expect(find.byType(StreakScreen), findsOneWidget);
    await tester.pump(AppMotion.streakTick);
    expect(find.text('2'), findsOneWidget);
    await tap(tester, 'Keep going');
    expect(router.location, '/practice');
    expect(find.text('Next review tomorrow'), findsOneWidget);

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
    await tap(tester, 'Review 9 words');
    await grade(tester, waitingCards(), 'Easy');
    await tapOn(tester, find.byTooltip('Stop reviewing'));
    expect(find.text('Review 8 words'), findsOneWidget);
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
    await tap(tester, 'Review 9 words');
    expect(tester.takeException(), isNull);
    expect(tester.takeException(), isNull);
    await tapMic(tester, 'Start recording');
    await tapMic(tester, 'Stop recording');
    expect(tester.takeException(), isNull);
    await tap(tester, 'Sounds good');
    expect(tester.takeException(), isNull);
    await tapOn(tester, otherThan(meaning(tester, waitingCards())));
    expect(tester.takeException(), isNull);
  });
}
