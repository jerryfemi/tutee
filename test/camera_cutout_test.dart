import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/app_helpers.dart';

/// The height of the status bar on an iPhone with the camera in the screen.
const _camera = 59.0;

void main() {
  for (final size in [const Size(402, 874), const Size(375, 812)]) {
    for (final textScale in [1.0, 1.6]) {
      for (final page in [
        '/',
        '/welcome',
        '/road',
        '/road/a1',
        '/practice',
        '/me',
        '/unit/a1-u01',
        '/unit/a1-u01/lesson/a1-u01-l1',
        '/review',
        '/settings/reminders',
        '/settings/sound',
        '/settings/privacy',
        '/settings/help',
        '/sign-up',
        '/log-in',
        '/reset-password',
        '/new-password',
      ]) {
        testWidgets('$page opens clear of the camera at $size, text '
            '$textScale', (tester) async {
          tester.view
            ..padding = const FakeViewPadding(top: _camera, bottom: 34)
            ..viewPadding = const FakeViewPadding(top: _camera, bottom: 34);
          await openApp(
            tester,
            location: page,
            size: size,
            textScale: textScale,
            cards: waitingCards(),
          );
          final texts = find.byType(Text).hitTestable();
          expect(texts, findsWidgets);
          for (final text in texts.evaluate()) {
            final top = tester.getRect(find.byWidget(text.widget).first).top;
            expect(
              top,
              greaterThanOrEqualTo(_camera),
              reason: (text.widget as Text).data,
            );
          }
        });
      }
    }
  }
}
