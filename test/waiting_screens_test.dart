import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/widgets/pompon/standing_pompon.dart';
import 'package:tutee/features/dev/waiting_demo.dart';
import 'package:tutee/features/settings/wifi_only_row.dart';
import 'package:tutee/features/waiting/level_preparing.dart';
import 'package:tutee/features/waiting/no_internet.dart';
import 'package:tutee/features/waiting/unit_preparing.dart';
import 'package:tutee/features/waiting/waiting_for_wifi.dart';

void main() {
  late List<String> pressed;
  setUp(() => pressed = []);
  VoidCallback press(String name) =>
      () => pressed.add(name);

  Widget level([double progress = 0.5]) => LevelPreparing(
    level: 'A2',
    firstUnit: 'Last weekend',
    progress: progress,
    onClose: press('close'),
  );
  Widget unit() => UnitPreparing(
    number: 3,
    title: 'Daily habits',
    progress: 0.62,
    onClose: press('close'),
  );
  Widget offline() => NoInternet(
    onRetry: press('retry'),
    onFinishedLessons: press('finished'),
    onClose: press('close'),
  );
  Widget wifi() => WaitingForWifi(
    bytes: 1400000,
    onUseMobileData: press('mobile data'),
    onFinishedLessons: press('finished'),
    onClose: press('close'),
  );

  Future<void> show(
    WidgetTester tester,
    Widget screen, {
    Size size = const Size(390, 844),
    double textScale = 1,
    bool still = false,
  }) async {
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(textScale),
            disableAnimations: still,
          ),
          child: child!,
        ),
        home: screen,
      ),
    );
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('a new level says how far it is and what comes first', (
    tester,
  ) async {
    await show(tester, level());
    expect(find.text('On prépare le niveau A2…'), findsOneWidget);
    expect(find.text('First up: Last weekend'), findsOneWidget);
    expect(
      tester.getSemantics(find.bySemanticsLabel('Getting A2 ready')),
      isSemantics(value: '50%'),
    );
    await tester.tap(find.byTooltip('Close'));
    expect(pressed, ['close']);
  });

  testWidgets('Pompon walks as far as the download is', (tester) async {
    double place() => tester.getTopLeft(find.byType(StandingPompon)).dx;
    await show(tester, level(0), still: true);
    final start = place();
    await show(tester, level(), still: true);
    final half = place();
    await show(tester, level(1), still: true);
    expect(half, greaterThan(start));
    expect(place() - half, moreOrLessEquals(half - start));
  });

  testWidgets('opening a unit names it and shows how much is ready', (
    tester,
  ) async {
    await show(tester, unit());
    expect(find.text('Daily habits'), findsOneWidget);
    expect(find.text('Unit 3 · it stays on your phone'), findsOneWidget);
    expect(
      tester.getSemantics(find.bySemanticsLabel('Pompon is thinking')),
      isSemantics(value: '62% ready'),
    );
    await tester.tap(find.byTooltip('Close'));
    expect(pressed, ['close']);
  });

  testWidgets('without internet the learner can try again or go elsewhere', (
    tester,
  ) async {
    await show(tester, offline());
    expect(find.text('Pas de connexion'), findsOneWidget);
    await tester.tap(find.text('Try again'));
    await tester.tap(find.text('Go to finished lessons'));
    await tester.tap(find.byTooltip('Close'));
    expect(pressed, ['retry', 'finished', 'close']);
  });

  testWidgets('waiting for Wi-Fi says how big the unit is', (tester) async {
    await show(tester, wifi());
    expect(find.textContaining('about 1.4 MB'), findsOneWidget);
    await tester.tap(find.text('Use mobile data this once'));
    await tester.tap(find.text('Go to finished lessons'));
    await tester.tap(find.byTooltip('Close'));
    expect(pressed, ['mobile data', 'finished', 'close']);
  });

  testWidgets('they fit small phones, large text and wide screens', (
    tester,
  ) async {
    for (final screen in [level(), unit(), offline(), wifi()]) {
      final name = '${screen.runtimeType}';
      await show(tester, screen, size: const Size(320, 568), textScale: 2);
      expect(tester.takeException(), isNull, reason: name);
      await show(tester, screen, size: const Size(844, 390));
      expect(tester.takeException(), isNull, reason: name);
      await show(tester, screen, size: const Size(1280, 800));
      expect(tester.takeException(), isNull, reason: name);
    }
  });

  testWidgets('the Wi-Fi row says what its switch does', (tester) async {
    bool? chosen;
    Future<void> row({required bool on}) => show(
      tester,
      Scaffold(
        body: WifiOnlyRow(on: on, onChanged: (value) => chosen = value),
      ),
    );
    await row(on: false);
    expect(find.text('Saves your mobile data'), findsOneWidget);
    await tester.tap(find.text('Only on Wi-Fi'));
    expect(chosen, isTrue);

    await row(on: true);
    expect(find.text('New lessons wait for Wi-Fi'), findsOneWidget);
    await tester.tap(find.text('Only on Wi-Fi'));
    expect(chosen, isFalse);
  });

  testWidgets('the test bench opens each screen and closes it', (tester) async {
    await show(
      tester,
      const Scaffold(body: SingleChildScrollView(child: WaitingDemo())),
    );
    for (final (row, words) in const [
      ('Going to a new level', 'Preparing your new level.'),
      ('Opening a unit', 'Pompon is setting things up.'),
      ('No internet', 'Pas de connexion'),
      ('Waiting for Wi-Fi', 'On attend le Wi-Fi…'),
    ]) {
      await tester.tap(find.text(row));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(find.text(words), findsOneWidget);
      await tester.tap(find.byTooltip('Close'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(find.text(words), findsNothing);
    }
  });
}
