import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/widgets/pompon/pompon.dart';
import 'package:tutee/core/widgets/pompon/pompon_landing.dart';
import 'package:tutee/core/widgets/pompon/standing_pompon.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/features/opening/opening_curtain.dart';
import 'package:tutee/features/opening/opening_motion.dart';
import 'package:tutee/features/opening/opening_screen.dart';

import 'support/app_helpers.dart';

const _place = Key('his place');

void main() {
  for (final (name, progress) in [
    ('Home', const UserProgress(plan: LearnerPlan())),
    ('the welcome', const UserProgress()),
  ]) {
    testWidgets('he ends exactly where he stands on $name', (tester) async {
      await openApp(tester, progress: progress, opening: true, settle: false);
      // The page under it loads while the opening waits and runs.
      Rect? last;
      for (var i = 0; i < 400; i++) {
        final flying = find.descendant(
          of: find.byType(OpeningScreen),
          matching: find.byType(StandingPompon),
        );
        if (flying.evaluate().isEmpty) break;
        last = tester.getRect(flying);
        await tester.pump(const Duration(milliseconds: 10));
      }
      expect(find.byType(OpeningScreen), findsNothing);

      final landing = tester.widget<PomponLanding>(find.byType(PomponLanding));
      final box = tester.getRect(find.byType(PomponLanding));
      final his = landing.figure(box.size).shift(box.topLeft);
      expect((last!.bottomCenter - his.bottomCenter).distance, lessThan(2));
      expect(last.height, closeTo(his.height, 2));
      await tester.pumpAndSettle();
    });
  }

  Future<void> open(
    WidgetTester tester, {
    VoidCallback? onTap,
    bool reduceMotion = false,
    bool hasPlace = true,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(disableAnimations: reduceMotion),
            child: OpeningCurtain(
              child: Stack(
                children: [
                  Center(
                    child: TextButton(
                      onPressed: onTap ?? () {},
                      child: const Text('app'),
                    ),
                  ),
                  if (hasPlace)
                    Align(
                      alignment: Alignment.topRight,
                      child: PomponLanding(
                        figure: (size) => Offset.zero & size,
                        child: const SizedBox(
                          key: _place,
                          width: 90,
                          height: 120,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    // Pompon can't load here, which starts the opening too.
    await tester.pump(AppMotion.openingWait);
  }

  double shown(WidgetTester tester) => tester
      .widget<Opacity>(
        find.ancestor(of: find.byKey(_place), matching: find.byType(Opacity)),
      )
      .opacity;

  Pompon pompon(WidgetTester tester) => tester.widget(find.byType(Pompon));

  testWidgets('Pompon lands on the name, then in his place in the app', (
    tester,
  ) async {
    await open(tester);
    expect(find.byType(OpeningScreen), findsOneWidget);
    expect(shown(tester), 0, reason: 'there is only one of him');

    await tester.pump(AppMotion.opening * 0.55);
    expect(find.bySemanticsLabel('tutee'), findsOneWidget);
    expect(pompon(tester).reaction, PomponReaction.happy);
    expect(shown(tester), 0);

    await tester.pump(AppMotion.opening);
    await tester.pump();
    expect(find.byType(OpeningScreen), findsNothing);
    expect(shown(tester), 1);
  });

  testWidgets('without a place for him, he fades with the blue', (
    tester,
  ) async {
    await open(tester, hasPlace: false);
    await tester.pump(AppMotion.opening);
    await tester.pump();
    expect(find.byType(OpeningScreen), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.byType(OpeningScreen), findsNothing);
  });

  testWidgets('a tap opens the app without pressing what is under it', (
    tester,
  ) async {
    var pressed = 0;
    await open(tester, onTap: () => pressed++);
    await tester.tapAt(tester.getCenter(find.byType(OpeningScreen)));
    await tester.pumpAndSettle();
    expect(pressed, 0);
    expect(find.byType(OpeningScreen), findsNothing);
    expect(shown(tester), 1);

    await tester.tap(find.text('app'));
    expect(pressed, 1);
  });

  testWidgets('with reduce motion on, he stands there and waves', (
    tester,
  ) async {
    await open(tester, reduceMotion: true);
    final before = tester.getRect(find.byType(Pompon));
    expect(pompon(tester).reaction, PomponReaction.wave);
    await tester.pump(const Duration(milliseconds: 900));
    expect(tester.getRect(find.byType(Pompon)), before);
    await tester.pumpAndSettle();
    expect(find.byType(OpeningScreen), findsNothing);
  });

  for (final size in const [Size(568, 320), Size(320, 568), Size(1440, 900)]) {
    testWidgets('it fits ${size.width} x ${size.height}', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await open(tester);
      for (var i = 0; i < 25; i++) {
        await tester.pump(const Duration(milliseconds: 100));
        expect(tester.takeException(), isNull);
      }
      expect(find.byType(OpeningScreen), findsNothing);
    });
  }

  test('he starts out of sight and ends exactly in his place', () {
    const motion = OpeningMotion(unit: 1, start: 300, ground: 250);
    const home = Offset(105, -282);
    expect(motion.pompon(0).feet.dx, -300);
    expect(motion.letter(0, -2).wide, 0);

    final landed = motion.pompon(840);
    expect(landed.feet.distance, lessThan(1));
    expect(landed.size, closeTo(1, 0.001));

    final end = motion.pompon(1800, home: home, homeSize: 0.7);
    expect((end.feet - home).distance, lessThan(0.01));
    expect(
      [end.size, end.wide, end.tall, end.turn],
      [closeTo(0.7, 0.001), 1, 1, 0],
    );
    expect(motion.blue(1800), closeTo(0, 0.001));
  });

  test('the ripple starts under his feet and runs outwards', () {
    const motion = OpeningMotion(unit: 1, start: 300, ground: 250);
    expect(motion.letter(890, 0).down, greaterThan(12));
    expect(motion.letter(890, 2).down, 0);
    for (final place in [-2, -1, 0, 1, 2]) {
      expect(motion.letter(1300, place), (down: 0.0, wide: 1.0, tall: 1.0));
    }
  });
}
