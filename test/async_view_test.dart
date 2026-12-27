import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/widgets/async_view.dart';
import 'package:tutee/core/widgets/pompon/pompon_orb.dart';
import 'package:tutee/core/widgets/status_view.dart';

void main() {
  /// Each load waits for the next completer, so the test decides how it ends.
  late List<Completer<List<String>>> loads;
  final wordsProvider = FutureProvider<List<String>>((ref) {
    loads.add(Completer());
    return loads.last.future;
  }, retry: (_, _) => null);

  Future<void> show(WidgetTester tester) async {
    loads = [];
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(
            body: Consumer(
              builder: (context, ref, _) => AsyncView(
                value: ref.watch(wordsProvider),
                onRetry: () => ref.invalidate(wordsProvider),
                empty: (words) => words.isEmpty
                    ? const StatusView.empty(
                        french: 'Rien',
                        message: 'Nothing here yet.',
                      )
                    : null,
                builder: (words) => Text(words.join(' ')),
              ),
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('a quick load never flashes the loading state', (tester) async {
    await show(tester);
    expect(find.byType(PomponOrb), findsNothing);

    loads.single.complete(['Bonjour']);
    await tester.pump();
    expect(find.text('Bonjour'), findsOneWidget);
    expect(find.byType(PomponOrb), findsNothing);
  });

  testWidgets('a slow load shows Pompon thinking', (tester) async {
    await show(tester);
    await tester.pump(AppMotion.loadingDelay);
    await tester.pump();
    expect(find.text('Un instant…'), findsOneWidget);
    expect(find.bySemanticsLabel('Pompon is thinking'), findsOneWidget);
  });

  testWidgets('an error is friendly, and Try again loads it', (tester) async {
    await show(tester);
    loads.single.completeError('secret technical detail');
    await tester.pump();
    await tester.pump();
    expect(find.textContaining('secret'), findsNothing);
    expect(find.text('Oups\u00A0!'), findsOneWidget);

    await tester.tap(find.text('Try again'));
    await tester.pump();
    await tester.pump();
    expect(loads, hasLength(2));
    expect(find.bySemanticsLabel('Pompon is thinking'), findsOneWidget);

    // The button waits while it loads, so taps don't pile up.
    await tester.tap(find.text('Try again'));
    await tester.pump();
    expect(loads, hasLength(2));

    loads.last.complete(['Salut']);
    await tester.pump();
    await tester.pump();
    expect(find.text('Salut'), findsOneWidget);
  });

  testWidgets('nothing to show gets the empty state', (tester) async {
    await show(tester);
    loads.single.complete([]);
    await tester.pump();
    expect(find.text('Nothing here yet.'), findsOneWidget);
  });

  testWidgets('data stays on screen when a reload fails', (tester) async {
    await show(tester);
    loads.single.complete(['Bonjour']);
    await tester.pump();

    final context = tester.element(find.text('Bonjour'));
    ProviderScope.containerOf(context).invalidate(wordsProvider);
    await tester.pump();
    loads.last.completeError('offline');
    await tester.pump();
    await tester.pump();
    expect(find.text('Bonjour'), findsOneWidget);
  });

  testWidgets('the error fits a small phone with large text', (tester) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(body: StatusView.error(onRetry: () {})),
      ),
    );
    expect(tester.takeException(), isNull);
  });
}
