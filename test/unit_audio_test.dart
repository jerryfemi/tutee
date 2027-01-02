import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/misc.dart' show Override;
import 'package:tutee/app/audio_files_providers.dart';
import 'package:tutee/app/providers.dart';
import 'package:tutee/core/services/audio_downloads.dart';
import 'package:tutee/core/services/connection_service.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/data/repositories/progress_repository.dart';
import 'package:tutee/domain/audio/audio_place.dart';
import 'package:tutee/features/lesson/intro/lesson_intro.dart';
import 'package:tutee/features/waiting/level_preparing.dart';
import 'package:tutee/features/waiting/no_internet.dart';
import 'package:tutee/features/waiting/unit_preparing.dart';
import 'package:tutee/features/waiting/waiting_for_wifi.dart';

import 'support/app_helpers.dart';
import 'support/lesson_helpers.dart';

/// Downloads that go as far as the test says.
class _Downloads extends Fake implements AudioDownloads {
  final ready = <String>{};
  final asked = <String>[];
  StreamController<double> _now = StreamController();

  void progress(double value) => _now.add(value);

  void finish() {
    ready.add(asked.last);
    _now.add(1);
    _now.close();
  }

  void stop(Object cause) {
    _now.addError(DownloadStopped(cause));
    _now.close();
  }

  final updated = <String>[];

  @override
  Future<bool> isReady(String unit) async => ready.contains(unit);

  @override
  Future<List<String>> downloadedUnits() async => ready.toList();

  @override
  Future<void> update(String unit) async => updated.add(unit);

  @override
  Future<int> missingBytes(String unit) async => 1400000;

  @override
  Stream<double> download(String unit) {
    asked.add(unit);
    _now = StreamController();
    return _now.stream;
  }

  @override
  File fileOf(String unit, String name) => File('/phone/$unit/$name');
}

class _Connection extends Fake implements ConnectionService {
  _Connection(this._first);

  final Connection _first;
  final _changes = StreamController<Connection>();

  void change(Connection connection) => _changes.add(connection);

  @override
  Stream<Connection> watch() async* {
    yield _first;
    yield* _changes.stream;
  }
}

const _offline = SocketException('No internet');

void main() {
  late _Downloads downloads;
  late _Connection connection;

  setUp(() {
    downloads = _Downloads();
    connection = _Connection(Connection.wifi);
  });

  /// The course with A2 recorded or not, and no level after it.
  Future<Syllabus> syllabusWith({required bool a2Recorded}) async {
    final syllabus = await fileContent().loadSyllabus();
    return syllabus.copyWith(
      levels: [
        for (final level in syllabus.levels)
          level.copyWith(
            units: [
              for (final unit in level.units)
                unit.copyWith(
                  isRecorded: switch (level.level) {
                    CefrLevel.a1 => unit.isRecorded,
                    CefrLevel.a2 => a2Recorded,
                    _ => false,
                  },
                ),
            ],
          ),
      ],
    );
  }

  Future<Syllabus> syllabusWithA2() => syllabusWith(a2Recorded: true);

  List<Override> overrides() => [
    audioDownloadsProvider.overrideWith((ref) => downloads),
    connectionServiceProvider.overrideWithValue(connection),
  ];

  Future<GoRouter> openLesson(
    WidgetTester tester, {
    String unit = 'a2-u01',
    bool wifiOnly = false,
    List<Override> more = const [],
  }) async {
    final syllabus = await tester.runAsync(syllabusWithA2);
    final router = await openApp(
      tester,
      location: '/unit/$unit/lesson/$unit-l1',
      progress: UserProgress(
        plan: const LearnerPlan(),
        settings: LearnerSettings(wifiOnly: wifiOnly),
      ),
      overrides: [
        ...overrides(),
        syllabusProvider.overrideWith((ref) async => syllabus!),
        ...more,
      ],
      settle: false,
    );
    await _settle(tester);
    return router;
  }

  group('opening a lesson that is not on the phone', () {
    testWidgets('it opens by itself when the download is done', (tester) async {
      await openLesson(tester);
      expect(downloads.asked, ['a2/u01']);
      downloads.progress(0.4);
      await _settle(tester);
      expect(
        tester.widget<LevelPreparing>(find.byType(LevelPreparing)).progress,
        0.4,
      );
      expect(find.text('On prépare le niveau A2…'), findsOneWidget);

      downloads.finish();
      await _settle(tester);
      expect(find.byType(LessonIntro), findsOneWidget);
    });

    testWidgets('a later unit of the level shows its own name', (tester) async {
      downloads.ready.add('a2/u01'); // Unit 3 repeats one of its lines
      await openLesson(tester, unit: 'a2-u03');
      downloads.progress(0.2);
      await _settle(tester);
      final screen = tester.widget<UnitPreparing>(find.byType(UnitPreparing));
      expect(screen.number, 3);
      expect(screen.progress, 0.2);
    });

    testWidgets('without internet it says so and tries again by itself', (
      tester,
    ) async {
      await openLesson(tester);
      downloads.stop(_offline);
      await _settle(tester);
      expect(find.byType(NoInternet), findsOneWidget);
      expect(downloads.asked, hasLength(1));

      await tester.pump(const Duration(seconds: 10));
      await _settle(tester);
      expect(downloads.asked, hasLength(2));
      expect(find.byType(NoInternet), findsOneWidget); // until something comes
      downloads.progress(0.5);
      await _settle(tester);
      expect(find.byType(LevelPreparing), findsOneWidget);
    });

    testWidgets('it carries on when the connection is back', (tester) async {
      connection = _Connection(Connection.none);
      await openLesson(tester);
      downloads.stop(_offline);
      await _settle(tester);
      expect(find.byType(NoInternet), findsOneWidget);

      connection.change(Connection.mobileData);
      await _settle(tester);
      expect(downloads.asked, hasLength(2));
      downloads.finish();
      await _settle(tester);
      expect(find.byType(LessonIntro), findsOneWidget);
    });

    testWidgets('Try again and Go to finished lessons work', (tester) async {
      final router = await openLesson(tester);
      downloads.stop(_offline);
      await _settle(tester);
      await tester.tap(find.text('Try again'));
      await _settle(tester);
      expect(downloads.asked, hasLength(2));
      await tester.tap(find.text('Go to finished lessons'));
      await _settle(tester);
      expect(router.location, '/road');
    });

    testWidgets('something wrong on our side is not called no internet', (
      tester,
    ) async {
      await openLesson(tester);
      downloads.stop(const FormatException('Status 404'));
      await _settle(tester);
      expect(find.byType(NoInternet), findsNothing);
      expect(find.text('Oups\u00A0!'), findsOneWidget);
      await tester.tap(find.text('Try again'));
      await _settle(tester);
      expect(downloads.asked, hasLength(2));
    });
  });

  group('only on Wi-Fi', () {
    testWidgets('mobile data waits, until it is allowed once', (tester) async {
      connection = _Connection(Connection.mobileData);
      await openLesson(tester, wifiOnly: true);
      expect(find.byType(WaitingForWifi), findsOneWidget);
      expect(find.textContaining('1.4 MB'), findsOneWidget);
      expect(downloads.asked, isEmpty);

      await tester.tap(find.text('Use mobile data this once'));
      await _settle(tester);
      expect(downloads.asked, ['a2/u01']);
    });

    testWidgets('it starts when Wi-Fi comes', (tester) async {
      connection = _Connection(Connection.mobileData);
      await openLesson(tester, wifiOnly: true);
      expect(downloads.asked, isEmpty);
      connection.change(Connection.wifi);
      await _settle(tester);
      expect(downloads.asked, ['a2/u01']);
    });

    testWidgets('mobile data is fine when the switch is off', (tester) async {
      connection = _Connection(Connection.mobileData);
      await openLesson(tester);
      expect(downloads.asked, ['a2/u01']);
    });

    testWidgets('Settings has the switch only when there are downloads', (
      tester,
    ) async {
      final onlyA1 = await tester.runAsync(
        () => syllabusWith(a2Recorded: false),
      );
      await openApp(
        tester,
        location: '/me',
        overrides: [
          ...overrides(),
          syllabusProvider.overrideWith((ref) async => onlyA1!),
        ],
      );
      expect(find.text('Only on Wi-Fi'), findsNothing);
      await tester.pumpWidget(const SizedBox());

      final syllabus = await tester.runAsync(syllabusWithA2);
      await openApp(
        tester,
        location: '/me',
        overrides: [
          ...overrides(),
          syllabusProvider.overrideWith((ref) async => syllabus!),
        ],
      );
      final row = find.text('Only on Wi-Fi');
      expect(tester.getSemantics(row), isSemantics(isToggled: false));
      await tapOn(tester, row);
      expect(tester.getSemantics(row), isSemantics(isToggled: true));
      final saved = await ProgressRepository().loadProgress();
      expect(saved.settings.wifiOnly, isTrue);
    });
  });

  testWidgets('A1 opens without asking for anything', (tester) async {
    await openLesson(tester, unit: 'a1-u01');
    expect(find.byType(LessonIntro), findsOneWidget);
    expect(downloads.asked, isEmpty);
  });

  group('getting the next units ready', () {
    /// The learner is in A1's unit [number]. Units are found in course order.
    Future<void> learnerIn(WidgetTester tester, int number) async {
      final syllabus = await tester.runAsync(syllabusWithA2);
      final done = <String>{
        for (var i = 1; i < number; i++)
          for (final lesson in writtenUnit(i).lessons) lesson.id,
      };
      await openApp(
        tester,
        progress: UserProgress(
          plan: const LearnerPlan(),
          completedLessonIds: done,
        ),
        overrides: [
          ...overrides(),
          syllabusProvider.overrideWith((ref) async => syllabus!),
        ],
        settle: false,
      );
      await _settle(tester);
    }

    testWidgets('nothing downloads early in A1', (tester) async {
      await learnerIn(tester, 7);
      expect(downloads.asked, isEmpty);
    });

    testWidgets('A2 comes near the end of A1, one unit at a time', (
      tester,
    ) async {
      await learnerIn(tester, 10);
      expect(downloads.asked, ['a2/u01']);
      downloads.finish();
      await _settle(tester);
      expect(downloads.asked, ['a2/u01', 'a2/u02']);
      downloads.finish();
      await _settle(tester);
      expect(downloads.asked, hasLength(2)); // two ahead is enough
    });
  });

  group('a unit that reuses recordings of an earlier one', () {
    // As if Unit 3 says a line that was recorded in Unit 1.
    Future<void> openUnit3(WidgetTester tester) async {
      final unit = Unit.fromJson(
        jsonDecode(File('assets/content/a2/unit_03.json').readAsStringSync())
            as Json,
      );
      final first = unit.lessons.first;
      final reusing = unit.copyWith(
        lessons: [
          first.copyWith(
            items: [
              first.items.first.copyWith(audio: 'assets/audio/a2/u01/cafe.mp3'),
              first.items[1].copyWith(audio: 'assets/audio/a1/u01/cafe.mp3'),
              ...first.items.skip(2),
            ],
          ),
          ...unit.lessons.skip(1),
        ],
      );
      await openLesson(
        tester,
        unit: 'a2-u03',
        more: [unitProvider('a2-u03').overrideWith((ref) async => reusing)],
      );
    }

    testWidgets('gets both, and shows one progress', (tester) async {
      await openUnit3(tester);
      expect(downloads.asked, ['a2/u03']);
      downloads.progress(0.5);
      await _settle(tester);
      double shown() =>
          tester.widget<UnitPreparing>(find.byType(UnitPreparing)).progress;
      expect(shown(), 0.25);

      downloads.finish();
      await _settle(tester);
      expect(downloads.asked, ['a2/u03', 'a2/u01']); // never A1's
      expect(shown(), 0.5);
      downloads.finish();
      await _settle(tester);
      expect(find.byType(LessonIntro), findsOneWidget);
    });

    testWidgets('gets only what is missing', (tester) async {
      downloads.ready.add('a2/u01');
      await openUnit3(tester);
      downloads.finish();
      await _settle(tester);
      expect(downloads.asked, ['a2/u03']);
      expect(find.byType(LessonIntro), findsOneWidget);
    });
  });

  group('recordings corrected since the download', () {
    Future<void> open(WidgetTester tester, {bool wifiOnly = false}) async {
      downloads.ready.add('a2/u01');
      await openApp(
        tester,
        progress: UserProgress(
          plan: const LearnerPlan(),
          settings: LearnerSettings(wifiOnly: wifiOnly),
        ),
        overrides: overrides(),
        settle: false,
      );
      await _settle(tester);
    }

    testWidgets('are fetched when the app opens', (tester) async {
      await open(tester);
      expect(downloads.updated, ['a2/u01']);
    });

    testWidgets('wait for Wi-Fi if the learner chose that', (tester) async {
      connection = _Connection(Connection.mobileData);
      await open(tester, wifiOnly: true);
      expect(downloads.updated, isEmpty);
      connection.change(Connection.wifi);
      await _settle(tester);
      expect(downloads.updated, ['a2/u01']);
    });
  });

  test('the app carries no audio after A1', () {
    final folders = RegExp(r'^    - assets/audio/(\S+)/$', multiLine: true)
        .allMatches(File('pubspec.yaml').readAsStringSync())
        .map((match) => match[1]!);
    expect(folders, hasLength(11)); // A1's units, and the app's own lines
    expect(folders.where((folder) => !AudioPlace.isInApp('$folder/')), isEmpty);
  });

  test('only the levels after A1 are downloaded', () async {
    expect(AudioPlace.folderOf('a2-u01'), 'a2/u01');
    expect(AudioPlace.of('assets/audio/a2/u01/cafe.mp3'), (
      folder: 'a2/u01',
      name: 'cafe.mp3',
    ));
    final container = ProviderContainer(overrides: overrides());
    addTearDown(container.dispose);
    final find = container.read(findDownloadedProvider);
    expect(await find('assets/audio/a1/u01/bonjour.mp3'), isNull);
    expect(await find('assets/audio/app/speed_sample.mp3'), isNull);
    for (final level in ['a2', 'b1', 'b2', 'c1', 'c2']) {
      final file = await find('assets/audio/$level/u02/cafe.mp3');
      expect(file?.path, '/phone/$level/u02/cafe.mp3');
    }
  });

  test('anything that may cost money counts as mobile data', () {
    Connection of(List<ConnectivityResult> ways) =>
        ConnectionService.connectionOf(ways);
    expect(of([ConnectivityResult.none]), Connection.none);
    expect(of([ConnectivityResult.wifi]), Connection.wifi);
    expect(
      of([ConnectivityResult.wifi, ConnectivityResult.vpn]),
      Connection.wifi,
    );
    expect(of([ConnectivityResult.mobile]), Connection.mobileData);
    expect(of([ConnectivityResult.vpn]), Connection.mobileData);
  });
}

/// Pompon never stands still on the waiting screens, so pumpAndSettle would
/// wait forever.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 12; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}
