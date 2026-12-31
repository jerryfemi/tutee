import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tutee/app/course_providers.dart' show unitIsOpenProvider;
import 'package:tutee/app/providers.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/app/unit_audio_providers.dart';
import 'package:tutee/core/text/french_text.dart';
import 'package:tutee/core/widgets/feedback_panel.dart';
import 'package:tutee/core/widgets/lesson_progress_bar.dart';
import 'package:tutee/core/widgets/motion/hop.dart';
import 'package:tutee/core/widgets/word_chip.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/data/repositories/progress_repository.dart';
import 'package:tutee/domain/audio/unit_audio.dart';
import 'package:tutee/features/lesson/lesson_screen.dart';

import 'support/lesson_helpers.dart';
import 'support/written_units.dart';

const _lessonId = 'a1-u01-l1';

void main() {
  final units = writtenUnits;
  final unit = units.first;
  final lesson = unit.lessons.firstWhere((l) => l.id == _lessonId);

  late FakeAudio audio;
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    audio = FakeAudio();
  });

  /// A unit page that opens the lesson. A new scope each time, so only what
  /// was saved on the device carries over, as after a restart.
  Future<void> openLesson(
    WidgetTester tester, {
    String unitId = 'a1-u01',
    String id = _lessonId,
    Size size = const Size(390, 844),
    double textScale = 1,
  }) async {
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final router = GoRouter(routes: [
      GoRoute(
        path: '/',
        builder: (context, _) => TextButton(
          onPressed: () => context.push('/lesson'),
          child: const Text('Unit page'),
        ),
      ),
      GoRoute(
        path: '/lesson',
        builder: (_, _) => LessonScreen(unitId: unitId, lessonId: id),
      ),
    ]);
    await tester.pumpWidget(ProviderScope(
      key: UniqueKey(),
      overrides: [
        for (final unit in units)
          unitProvider(unit.id).overrideWith((_) async => unit),
        // Written lessons are tested before they are recorded.
        for (final unit in units) ...[
          unitIsOpenProvider(unit.id).overrideWith((_) async => true),
          unitAudioProvider(
            unit.id,
          ).overrideWith((_) => Stream.value(const UnitAudio.ready())),
        ],
        audioServiceProvider.overrideWithValue(audio),
        recordingServiceProvider.overrideWithValue(FakeRecording()),
      ],
      child: MaterialApp.router(theme: AppTheme.light(), routerConfig: router),
    ));
    await tester.tap(find.text('Unit page'));
    await tester.pumpAndSettle();
    // Only a lesson that wasn't started yet has an intro.
    if (find.text('Start lesson').evaluate().isNotEmpty) {
      await tap(tester, 'Start lesson');
    }
  }

  double progress(WidgetTester tester) =>
      tester.widget<LessonProgressBar>(find.byType(LessonProgressBar)).value;

  testWidgets('Lesson 1 plays from start to finish, and a miss returns',
      (tester) async {
    await openLesson(tester);

    // The very first exercise is missed.
    final first = lesson.exercises.first as MultipleChoiceExercise;
    await tapOn(
        tester, tile(first.options.firstWhere((o) => o != first.answer)));
    expect(find.text('Almost!'), findsOneWidget);
    bool hops() => tester.widget<Hop>(find.byType(Hop)).when;
    expect(hops(), isFalse);
    expect(progress(tester), 0);
    await tap(tester, 'Next');

    for (final e in lesson.exercises.skip(1)) {
      await playRight(tester, e);
    }

    // Everything else is done, so the missed one is back.
    expect(find.text('Done for today'), findsNothing);
    expect(progress(tester), lessThan(1));
    await tapOn(tester, tile(first.answer));
    expect(hops(), isTrue);
    expect(progress(tester), 1);
    await tap(tester, 'Next');

    expect(find.text('You can greet anyone in French.'), findsOneWidget);
    expect(find.text('9'), findsOneWidget);
    expect(find.byType(WordChip), findsNWidgets(6));
    final saved = await ProgressRepository().loadProgress();
    expect(saved.completedLessonIds, {_lessonId});
    expect(saved.lessonRuns, isEmpty);
    expect(saved.streakDays, 1);
    final cards = await ProgressRepository().loadCards();
    expect(cards.map((c) => c.id), lesson.items.map((i) => i.id));

    await tap(tester, 'Done for today');
    expect(find.text('Premier jour !'.withFrenchSpacing), findsOneWidget);
    await tap(tester, 'Keep going');
    expect(find.text('Unit page'), findsOneWidget);
  });

  for (final (unit, played) in [
    for (final unit in units)
      for (final lesson in unit.lessons) (unit, lesson),
  ]) {
    testWidgets('${played.id} plays through on a small phone with large text',
        (tester) async {
      await openLesson(
        tester,
        unitId: unit.id,
        id: played.id,
        size: const Size(320, 568),
        textScale: 1.6,
      );
      for (final e in played.exercises) {
        await playRight(tester, e);
        expect(tester.takeException(), isNull, reason: e.id);
      }
      // The two screens after it have to fit too.
      expect(find.text(played.outcome!), findsOneWidget);
      await tap(
        tester,
        played == unit.lessons.last ? 'Done for today' : 'Next lesson',
      );
      expect(tester.takeException(), isNull, reason: 'lesson complete');
      expect(find.text('Premier jour !'.withFrenchSpacing), findsOneWidget);
      await tester.ensureVisible(find.text('Keep going'));
      expect(tester.takeException(), isNull, reason: 'streak');
    });
  }

  testWidgets('a word from an earlier lesson is explained too',
      (tester) async {
    await openLesson(tester, id: 'a1-u01-l2');
    // "Bonsoir", from Lesson 1.
    await tapOn(tester, tile('Good night'));
    expect(find.textContaining('Bonsoir · Good evening'), findsOneWidget);
  });

  testWidgets('new words and listening drills are heard, and can be slower',
      (tester) async {
    await openLesson(tester);
    await playRight(tester, lesson.exercises[0]);
    await playRight(tester, lesson.exercises[1]);

    // The third is a listening drill, the fourth the first new word.
    await tap(tester, 'Play it slower');
    expect(audio.played,
        [('Au revoir', slow: false), ('Au revoir', slow: true)]);
    await playRight(tester, lesson.exercises[2]);
    expect(find.text('New word · 1 of 9'), findsOneWidget);
    await tap(tester, 'Slower');
    expect(audio.played.skip(2),
        [('Bonjour', slow: false), ('Bonjour', slow: true)]);
  });

  testWidgets('leaving asks first, and the place is kept', (tester) async {
    await openLesson(tester);
    await playRight(tester, lesson.exercises.first);
    // Answered, but Next not pressed: still counts.
    await tapOn(tester,
        tile((lesson.exercises[1] as MultipleChoiceExercise).answer));
    final before = progress(tester);

    await tester.tap(find.byTooltip('Leave the lesson'));
    await tester.pumpAndSettle();
    await tap(tester, 'Keep going');
    expect(find.byType(LessonProgressBar), findsOneWidget);

    // The phone's back button asks too.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tap(tester, 'Leave for now');
    expect(find.text('Unit page'), findsOneWidget);

    await openLesson(tester);
    expect(progress(tester), before);
    expect(before, closeTo(2 / lesson.exercises.length, 0.001));
  });

  testWidgets('a lesson that does not exist offers the way back',
      (tester) async {
    await openLesson(tester, id: 'nope');
    await tap(tester, 'Back to the unit');
    expect(find.text('Unit page'), findsOneWidget);
  });

  testWidgets('a miss with no single answer says it will come back',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: FeedbackPanel(grade: AnswerGrade.tryAgain, onNext: () {}),
      ),
    ));
    expect(find.text('This one will come back.'), findsOneWidget);
    expect(find.text('The answer is:'), findsNothing);
  });

  testWidgets('the progress bar jumps when motion is reduced', (tester) async {
    Widget bar(double value) => MaterialApp(
          home: MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: Center(child: LessonProgressBar(value: value)),
          ),
        );
    await tester.pumpWidget(bar(0));
    await tester.pumpWidget(bar(1));
    await tester.pump();
    final fill = find.descendant(
      of: find.byType(AnimatedFractionallySizedBox),
      matching: find.byType(DecoratedBox),
    );
    expect(tester.getSize(fill).width,
        tester.getSize(find.byType(LessonProgressBar)).width);
  });
}
