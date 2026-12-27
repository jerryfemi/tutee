import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/data/repositories/progress_repository.dart';
import 'package:tutee/domain/reminder_plan.dart';

import 'support/app_helpers.dart';
import 'support/fake_notifications.dart';
import 'support/lesson_helpers.dart';

void main() {
  const page = '/settings/reminders';
  Future<Reminders> saved() async =>
      (await ProgressRepository().loadProgress()).settings.reminders;
  UserProgress having(Reminders reminders) => UserProgress(
    plan: const LearnerPlan(),
    settings: LearnerSettings(reminders: reminders),
  );

  testWidgets('a reminder is asked for, saved and planned', (tester) async {
    final phone = FakeNotifications();
    await openApp(tester, location: '/me', notifications: phone);
    expect(phone.planned, isEmpty);
    await tap(tester, 'Reminders');
    expect(phone.asked, 0);
    expect(find.textContaining('On y va'), findsOneWidget);

    await tap(tester, 'Daily reminder');
    expect(phone.asked, 1);
    expect((await saved()).daily, isTrue);
    expect(phone.planned.length, greaterThanOrEqualTo(reminderDays - 1));

    await tap(tester, 'Daily reminder');
    expect(phone.planned, isEmpty);
  });

  testWidgets('days can be left out, but not all of them', (tester) async {
    final semantics = tester.ensureSemantics();
    await openApp(
      tester,
      location: page,
      progress: having(const Reminders(daily: true, days: {1, 2})),
      notifications: FakeNotifications(),
    );
    await tapOn(tester, find.bySemanticsLabel(RegExp('^Monday')));
    expect((await saved()).days, {2});
    await tapOn(tester, find.bySemanticsLabel(RegExp('^Tuesday')));
    expect((await saved()).days, {2});
    semantics.dispose();
  });

  testWidgets('the time can be changed', (tester) async {
    await openApp(
      tester,
      location: page,
      progress: having(const Reminders(words: true)),
      notifications: FakeNotifications(),
    );
    await tap(tester, '7:30 PM');
    await tester.drag(find.text('7'), const Offset(0, -40));
    await tester.pumpAndSettle();
    await tap(tester, 'Set the time');
    expect((await saved()).minuteOfDay, 20 * 60 + 30);
    expect(find.text('8:30 PM'), findsOneWidget);
  });

  testWidgets('a refusal keeps it off and says what to do', (tester) async {
    final phone = FakeNotifications(allows: false);
    await openApp(tester, location: page, notifications: phone);
    expect(find.text('Notifications are off'), findsNothing);
    await tap(tester, 'Streak reminder');
    expect(find.text('Notifications are off'), findsOneWidget);
    expect((await saved()).anyOn, isFalse);

    phone.allows = true;
    await tap(tester, 'Streak reminder');
    expect(find.text('Notifications are off'), findsNothing);
    expect((await saved()).streak, isTrue);
  });

  testWidgets('a browser does not offer them', (tester) async {
    final browser = FakeNotifications(isSupported: false);
    await openApp(tester, location: '/me', notifications: browser);
    expect(find.text('Reminders'), findsNothing);
  });

  testWidgets('it fits a small phone with large text', (tester) async {
    await openApp(
      tester,
      location: page,
      size: const Size(320, 568),
      textScale: 2,
      progress: having(const Reminders(daily: true)),
      notifications: FakeNotifications(),
    );
    expect(tester.takeException(), isNull);
    await tapOn(tester, find.text('7:30 PM'));
    expect(tester.takeException(), isNull);
  });
}
