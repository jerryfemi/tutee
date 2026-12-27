import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/core/widgets/confirm_sheet.dart';
import 'package:tutee/core/widgets/pompon/pompon.dart';
import 'package:tutee/core/widgets/status_view.dart';

void main() {
  test('the Rive file has every reaction by name', () {
    final riv = latin1.decode(File(Pompon.asset).readAsBytesSync());
    expect(riv, contains('reactionsEnum'));
    // Each name is stored after its length.
    for (final r in PomponReaction.values) {
      expect(riv, contains('${String.fromCharCode(r.name.length)}${r.name}'));
    }
  });

  test('a reaction stays until it is taken back, and tells its listeners', () {
    final pompon = PomponController();
    addTearDown(pompon.dispose);
    var told = 0;
    pompon.addListener(() => told++);
    pompon.reaction = PomponReaction.wave;
    pompon.reaction = PomponReaction.wave;
    pompon.state = PomponState.speaking;
    expect(pompon.reaction, PomponReaction.wave);
    expect(told, 2, reason: 'once for the wave, once for speaking');
  });

  Pompon shown(WidgetTester tester) => tester.widget(find.byType(Pompon));

  testWidgets('sad when the learner may leave, happy when they stay',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () => showConfirmSheet(
            context,
            title: 'Leave?',
            message: 'Your place is saved.',
            stayLabel: 'Stay',
            confirmLabel: 'Leave',
          ),
          child: const Text('open'),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(shown(tester).reaction, PomponReaction.sad);

    await tester.tap(find.text('Stay'));
    await tester.pump();
    expect(shown(tester).reaction, PomponReaction.happy);
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(Pompon), findsNothing);
  });

  testWidgets('oops when something fails, then he thinks while it retries',
      (tester) async {
    Future<PomponController> show({required bool retrying}) async {
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: StatusView.error(onRetry: () {}, retrying: retrying),
        ),
      ));
      await tester.pump();
      return shown(tester).controller!;
    }

    expect((await show(retrying: false)).reaction, PomponReaction.oops);
    final pompon = await show(retrying: true);
    expect(pompon.reaction, PomponReaction.none);
    expect(pompon.state, PomponState.thinking);
  });
}
