import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/widgets/pompon/pompon.dart';
import 'package:tutee/features/opening/opening_curtain.dart';
import 'package:tutee/features/opening/opening_screen.dart';

void main() {
  Future<void> open(
    WidgetTester tester, {
    VoidCallback? onTap,
    bool reduceMotion = false,
  }) => tester.pumpWidget(
    MaterialApp(
      home: MediaQuery(
        data: MediaQueryData(disableAnimations: reduceMotion),
        child: OpeningCurtain(
          child: TextButton(onPressed: onTap ?? () {}, child: const Text('app')),
        ),
      ),
    ),
  );

  Pompon pompon(WidgetTester tester) => tester.widget(find.byType(Pompon));

  testWidgets('Pompon pops up over the name, then the app is there', (
    tester,
  ) async {
    await open(tester);
    expect(find.text('tutee'), findsOneWidget);
    expect(pompon(tester).reaction, PomponReaction.splash);

    await tester.pump(AppMotion.opening);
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

    await tester.tap(find.text('app'));
    expect(pressed, 1);
  });

  testWidgets('with reduce motion on, Pompon waves instead', (tester) async {
    await open(tester, reduceMotion: true);
    expect(pompon(tester).reaction, PomponReaction.wave);
    await tester.pump(AppMotion.opening);
    await tester.pumpAndSettle();
  });

  testWidgets('it fits a small phone on its side', (tester) async {
    tester.view.physicalSize = const Size(568, 320);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await open(tester);
    expect(tester.takeException(), isNull);
    await tester.pump(AppMotion.opening);
    await tester.pumpAndSettle();
  });
}
