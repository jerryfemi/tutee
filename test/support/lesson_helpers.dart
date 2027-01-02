import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tutee/app/course_providers.dart';
import 'package:tutee/app/providers.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/lip_sync/spoken_line.dart';
import 'package:tutee/core/services/audio_service.dart';
import 'package:tutee/core/services/recording_service.dart';
import 'package:tutee/core/services/sound.dart';
import 'package:tutee/core/services/speech_checker.dart';
import 'package:tutee/core/text/french_text.dart';
import 'package:tutee/core/widgets/option_tile.dart';
import 'package:tutee/core/widgets/word_pick_tile.dart';
import 'package:tutee/core/widgets/word_tile.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/course/recordings.dart';
import 'package:tutee/domain/drills/mistake_spot.dart';

/// Remembers what was played instead of playing it.
class FakeAudio extends Fake implements AudioService {
  final played = <(String, {bool slow})>[];

  /// Set it to have Pompon say something.
  @override
  final speaking = ValueNotifier<SpokenLine?>(null);

  @override
  final ValueNotifier<Sound?> playing = ValueNotifier(null);

  /// Set it to have a sound go on until it is stopped or [playing] is null.
  bool holds = false;

  @override
  Future<void> play(Sound sound) async {
    played.add(switch (sound) {
      FrenchSound(:final french, :final slow) => (french, slow: slow),
      RecordedSound(:final path) => (path, slow: false),
    });
    if (holds) playing.value = sound;
  }

  @override
  Future<void> stop() async => playing.value = null;

  @override
  Future<void> dispose() async {}
}

/// Waits for [answer], like a real checker would.
class FakeChecker implements SpeechChecker {
  final asked = <(String, String)>[];
  late Completer<SpeechCheck?> answer = Completer();

  @override
  Future<SpeechCheck?> check({
    required String recording,
    required String french,
  }) {
    asked.add((recording, french));
    return answer.future;
  }
}

Future<void> tapOn(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> tap(WidgetTester tester, String text) =>
    tapOn(tester, find.text(text));

/// An answer to tap, in any of the drills.
Finder tile(String text) => find.byWidgetPredicate(
  (w) =>
      (w is OptionTile && w.text == text) ||
      (w is WordPickTile && w.word == text),
);

/// A word that hasn't been placed in the sentence yet. Capitals don't matter.
Finder bankTile(String word) => find
    .byWidgetPredicate(
      (w) =>
          w is WordTile &&
          w.word.toLowerCase() == word.toLowerCase() &&
          !w.used,
    )
    .last;

/// A mic that always hears something, or none at all.
class FakeRecording extends Fake implements RecordingService {
  FakeRecording({this.hasMic = true});

  bool hasMic;
  bool isOn = false;

  @override
  Future<bool> askForMic() async => hasMic;

  @override
  Future<bool> start() async => isOn = hasMic;

  @override
  Future<String?> stop() async {
    isOn = false;
    return 'mine.wav';
  }

  @override
  Stream<double> get loudness => Stream.value(0.5);

  @override
  Future<void> dispose() async {}
}

/// One drill on its own, and the grades it gives.
Future<List<AnswerGrade>> showDrill(
  WidgetTester tester,
  Widget Function(ValueChanged<AnswerGrade>) drill, {
  FakeAudio? audio,
  FakeRecording? recording,
  FakeChecker? checker,
  Map<String, String> recordings = const {},
}) async {
  final grades = <AnswerGrade>[];
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        audioServiceProvider.overrideWithValue(audio ?? FakeAudio()),
        recordingServiceProvider.overrideWithValue(
          recording ?? FakeRecording(),
        ),
        speechCheckerProvider.overrideWithValue(checker),
        recordingsProvider.overrideWith((ref) => Recordings(recordings)),
      ],
      child: MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(body: drill(grades.add)),
      ),
    ),
  );
  return grades;
}

OptionTileState stateOf(WidgetTester tester, String text) =>
    tester.widget<OptionTile>(tile(text)).state;

/// Doesn't wait for things to settle: Pompon's rings breathe for as long as he
/// listens.
Future<void> tapMic(WidgetTester tester, String label) async {
  final mic = find.byTooltip(label);
  await tester.ensureVisible(mic);
  await tester.pump();
  await tester.tap(mic);
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
}

/// Answers [e] right and goes on to the next one.
Future<void> playRight(WidgetTester tester, Exercise e) async {
  switch (e) {
    case WordCardExercise() || SoundCardExercise():
      return tap(tester, 'Got it');
    case RuleCardExercise(:final answer):
      await tapOn(tester, tile(answer));
      await tap(tester, 'Show me the rule');
      return tap(tester, 'Got it');
    case ShadowingExercise() || RepeatAfterMeExercise() || SayItExercise():
      await tapMic(tester, 'Start recording');
      await tapMic(tester, 'Stop recording');
      return tap(tester, 'Sounds good');
    case MultipleChoiceExercise(:final answer) ||
            ListenAndChooseExercise(:final answer) ||
            SoundAlikeExercise(:final answer) ||
            OddOneOutExercise(:final answer) ||
            FillGapExercise(:final answer)
        when e.isTapped:
      await tapOn(tester, tile(answer));
    case MatchExercise(:final pairs):
      for (final MapEntry(:key, :value) in pairs.entries) {
        await tapOn(tester, tile(key));
        await tapOn(tester, tile(value));
      }
    case SpeedRoundExercise(:final pairs):
      // Settling would run the timer out. The choice is remembered.
      if (find.text('No timer').evaluate().isNotEmpty) {
        await tap(tester, 'No timer');
      }
      await tap(tester, 'Start');
      for (var i = 0; i < pairs.length; i++) {
        final word = pairs.keys.firstWhere(
          (w) => find.text(w.withFrenchSpacing).evaluate().isNotEmpty,
        );
        await tapOn(tester, tile(pairs[word]!));
        await tester.pump(AppMotion.flashRight);
        await tester.pumpAndSettle();
      }
    case DictationExercise(:final answer) ||
        TranslateExercise(:final answer) ||
        FillGapExercise(:final answer):
      await tester.enterText(find.byType(TextField), answer);
      await tester.pumpAndSettle();
      await tap(tester, 'Check');
    case BuildSentenceExercise(:final answer):
      for (final word in normaliseAnswer(answer).split(' ')) {
        await tapOn(tester, bankTile(word));
      }
      await tap(tester, 'Check');
    case FixTheMistakeExercise(:final options):
      final spot = MistakeSpot.of(e);
      await tap(tester, spot.words[spot.index].withFrenchSpacing);
      await tapOn(
        tester,
        tile(
          options.firstWhere(
            (o) => e.grade(spot.replacedBy(o).join(' ')).passes,
          ),
        ),
      );
    default:
      await tap(tester, 'I got it');
  }
  expect(find.text('Perfect!'), findsOneWidget, reason: e.id);
  await tap(tester, 'Next');
}
