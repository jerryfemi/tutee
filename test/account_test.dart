import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/domain/account_rules.dart';
import 'package:tutee/features/account/account_field.dart';
import 'package:tutee/features/account/account_screen.dart';
import 'package:tutee/features/account/check_email_screen.dart';

import 'support/app_helpers.dart';
import 'support/lesson_helpers.dart';

void main() {
  Finder field(String label) => find.descendant(
    of: find.byWidgetPredicate((w) => w is AccountField && w.label == label),
    matching: find.byType(TextField),
  );

  test('an email needs both sides', () {
    for (final wrong in ['', 'ada', 'ada@', 'ada@mail', '@mail.com']) {
      expect(AccountRules.emailProblem(wrong), isNotNull, reason: wrong);
    }
    expect(AccountRules.emailProblem(' ada@mail.com '), isNull);
  });

  testWidgets('sign up says what to fix, and never pretends to work', (
    tester,
  ) async {
    await openApp(tester, location: '/sign-up');
    await tester.enterText(field('Email'), 'ada@');
    await tester.enterText(field('Password'), 'short');
    await tap(tester, 'Create account');
    expect(find.text('That email looks unfinished.'), findsOneWidget);
    expect(find.text('Use at least 8 characters.'), findsOneWidget);

    await tester.enterText(field('Email'), 'ada@mail.com');
    await tester.enterText(field('Password'), 'long enough');
    await tap(tester, 'Create account');
    expect(find.text('That email looks unfinished.'), findsNothing);
    expect(find.text("Accounts aren't ready yet."), findsOneWidget);
  });

  testWidgets('the pages lead to each other', (tester) async {
    final router = await openApp(tester, location: '/sign-up');
    await tap(tester, 'I already have an account');
    expect(router.location, '/log-in');
    await tap(tester, 'Forgot password?');
    expect(router.location, '/reset-password');
    await tapOn(tester, find.byTooltip('Back'));
    expect(router.location, '/log-in');
  });

  testWidgets('a password can be shown, and typed twice', (tester) async {
    await openApp(tester, location: '/new-password');
    bool hidden() =>
        tester.widget<TextField>(field('New password')).obscureText;
    expect(hidden(), isTrue);
    await tapOn(tester, find.byTooltip('Show the password').first);
    expect(hidden(), isFalse);

    await tester.enterText(field('New password'), 'bonjour pompon');
    await tester.enterText(field('Type it again'), 'bonjour');
    await tap(tester, 'Save and log in');
    expect(find.text("They don't match yet."), findsOneWidget);
    await tester.enterText(field('Type it again'), 'bonjour pompon');
    await tester.pumpAndSettle();
    expect(find.text('They match.'), findsOneWidget);
  });

  testWidgets('logging out and deleting ask first', (tester) async {
    final done = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: AccountScreen(
          email: 'ada@mail.com',
          hasGoogle: false,
          words: 9,
          onChange: () {},
          onLogOut: () => done.add('out'),
          onDelete: () => done.add('deleted'),
        ),
      ),
    );
    await tap(tester, 'Log out');
    await tap(tester, 'Stay');
    await tap(tester, 'Delete my account');
    await tap(tester, 'Keep my account');
    expect(done, isEmpty);
    await tap(tester, 'Log out');
    await tapOn(tester, find.text('Log out').last);
    expect(done, ['out']);
  });

  for (final page in [
    '/sign-up',
    '/log-in',
    '/reset-password',
    '/new-password',
  ]) {
    testWidgets('$page fits large text on a small phone', (tester) async {
      await openApp(
        tester,
        location: page,
        size: const Size(320, 568),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('check your email fits too', (tester) async {
    await openApp(tester, size: const Size(320, 568), textScale: 1.6);
    final context = tester.element(find.byType(Scaffold).first);
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) =>
            CheckEmailScreen(email: 'ada@mail.com', onAgain: () {}),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('ada@mail.com'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
