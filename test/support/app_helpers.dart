import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/misc.dart' show Override;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tutee/app/app.dart';
import 'package:tutee/app/providers.dart';
import 'package:tutee/app/reminder_providers.dart';
import 'package:tutee/app/router.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/data/repositories/content_repository.dart';
import 'package:tutee/data/repositories/progress_repository.dart';

import 'fake_notifications.dart';
import 'lesson_helpers.dart';

/// Reads the real course from the project folder.
class _FileBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async =>
      ByteData.sublistView(File(key).readAsBytesSync());

  // Not through load, which hands large files to another isolate.
  @override
  Future<String> loadString(String key, {bool cache = true}) async =>
      File(key).readAsStringSync();
}

ContentRepository fileContent() => ContentRepository(bundle: _FileBundle());

/// A1's written unit [number], as it is in the app.
Unit writtenUnit(int number) => Unit.fromJson(
  jsonDecode(File('assets/content/a1/unit_0$number.json').readAsStringSync())
      as Json,
);

/// Lesson 1's cards, all due since yesterday.
List<VocabCard> waitingCards() {
  final unit = writtenUnit(1);
  final yesterday = DateTime.now().subtract(const Duration(days: 1));
  return [
    for (final item in unit.lessons.first.items)
      VocabCard(
        id: item.id,
        deck: Deck.lesson,
        french: item.french,
        english: item.english,
        srs: SrsState(due: yesterday, intervalDays: 1, repetitions: 1),
      ),
  ];
}

/// Opens the whole app at [location], with [progress] and [cards] saved on the
/// device. Returns its router, to see where the learner ends up.
Future<GoRouter> openApp(
  WidgetTester tester, {
  String location = '/',
  UserProgress progress = const UserProgress(plan: LearnerPlan()),
  List<VocabCard> cards = const [],
  Size size = const Size(390, 844),
  double textScale = 1,
  FakeAudio? audio,
  FakeRecording? recording,
  FakeNotifications? notifications,
  ContentRepository? content,
  List<Override> overrides = const [],
  bool opening = false,
  bool settle = true,
}) async {
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  SharedPreferences.setMockInitialValues({});
  final saved = ProgressRepository();
  await saved.saveProgress(progress);
  await saved.saveCards(cards);

  final router = buildRouter(initialLocation: location);
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      retry: noAutomaticRetry,
      overrides: [
        contentRepositoryProvider.overrideWithValue(content ?? fileContent()),
        audioServiceProvider.overrideWithValue(audio ?? FakeAudio()),
        recordingServiceProvider.overrideWithValue(
          recording ?? FakeRecording(),
        ),
        notificationServiceProvider.overrideWithValue(
          notifications ?? FakeNotifications(),
        ),
        ...overrides,
      ],
      child: TuteeApp(router: router, opening: opening),
    ),
  );
  if (settle) await tester.pumpAndSettle();
  return router;
}

extension Location on GoRouter {
  /// The screen on top, also when it was pushed.
  String get location => state.uri.path;
}
