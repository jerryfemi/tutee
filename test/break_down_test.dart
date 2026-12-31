import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/course/syllable_tip.dart';
import 'package:tutee/features/lesson/break_down/break_down_button.dart';
import 'package:tutee/features/lesson/break_down/lit_word.dart';
import 'package:tutee/features/lesson/break_down/part_tile.dart';
import 'package:tutee/features/lesson/drills/word_card.dart';

import 'support/lesson_helpers.dart';

Syllable _part(String letters, [String french = '']) =>
    Syllable(letters: letters, guide: '', french: french, audio: '$french.mp3');

final _merci = LessonItem(
  id: 'merci',
  type: LessonItemType.word,
  french: 'Merci',
  english: 'Thank you',
  audio: 'merci.mp3',
  syllables: [_part('mer', 'mer'), _part('ci', 'si')],
);

Future<void> _show(WidgetTester tester, LessonItem item, FakeAudio audio) =>
    showDrill(
      tester,
      audio: audio,
      (_) => WordCard(item: item, number: 1, total: 9, onDone: () {}),
    );

/// The sound that is on comes to its end.
Future<void> _ends(WidgetTester tester, FakeAudio audio) async {
  audio.playing.value = null;
  await tester.pump(AppMotion.betweenParts);
  await tester.pumpAndSettle();
}

List<bool> _lit(WidgetTester tester) => [
  for (final tile in tester.widgetList<PartTile>(find.byType(PartTile)))
    tile.isLit,
];

void main() {
  late FakeAudio audio;
  setUp(() => audio = FakeAudio()..holds = true);
  List<String> played() => [
    for (final (french, slow: _) in audio.played) french,
  ];

  Future<void> open(WidgetTester tester) async {
    await _show(tester, _merci, audio);
    await tapOn(tester, find.byType(BreakDownButton));
  }

  testWidgets('each part is heard, then the whole word', (tester) async {
    await open(tester);
    expect(played(), ['mer']);
    expect(_lit(tester), [true, false]);
    expect(find.textContaining('back of your throat'), findsOneWidget);

    await _ends(tester, audio);
    expect(played(), ['mer', 'si']);
    expect(_lit(tester), [false, true]);

    await _ends(tester, audio);
    expect(played(), ['mer', 'si', 'Merci']);
    expect(_lit(tester), [true, true]);
    expect(find.text('All together'), findsOneWidget);

    await _ends(tester, audio);
    expect(played(), hasLength(3));
    expect(find.text('Play it all'), findsOneWidget);
  });

  testWidgets('tapping a part plays only that one', (tester) async {
    await open(tester);
    await tester.tap(find.byType(PartTile).last);
    await tester.pumpAndSettle();
    await _ends(tester, audio);
    expect(played(), ['mer', 'si']);
    expect(audio.playing.value, isNull);
    expect(_lit(tester), [false, true]);
  });

  testWidgets('stopping a part stops the rest too', (tester) async {
    await open(tester);
    await tester.tap(find.byType(PartTile).first);
    await _ends(tester, audio);
    expect(played(), ['mer']);
  });

  testWidgets('slower plays the whole word', (tester) async {
    await open(tester);
    await tapOn(tester, find.text('Slower').last);
    expect(audio.played.last, ('Merci', slow: true));
    expect(_lit(tester), [true, true]);
  });

  testWidgets('leaving goes back to the word, and it is quiet', (tester) async {
    await open(tester);
    await tapOn(tester, find.byTooltip('Back to the word'));
    expect(audio.playing.value, isNull);
    expect(find.text('Got it'), findsOneWidget);
    await tester.pump(AppMotion.betweenParts);
    expect(played(), ['mer']);
  });

  testWidgets('the learner says it, then is back at the word', (tester) async {
    await open(tester);
    await tap(tester, 'Now you say it');
    expect(audio.playing.value, isNull);
    await tapMic(tester, 'Start recording');
    await tapMic(tester, 'Stop recording');
    await tap(tester, 'Sounds good');
    expect(find.text('Got it'), findsOneWidget);
  });

  testWidgets('a word with one part has no button', (tester) async {
    await _show(tester, _merci.copyWith(syllables: []), audio);
    expect(find.byType(BreakDownButton), findsNothing);
  });

  for (final width in [320.0, 390.0, 820.0, 1280.0]) {
    testWidgets('five parts fit, $width wide', (tester) async {
      tester.view.physicalSize = Size(width, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final item = _merci.copyWith(
        french: 'Je suis fatigué',
        syllables: [
          for (final s in ['je', 'sui(s)', 'fa', 'ti', 'gué']) _part(s, s),
        ],
      );
      await _show(tester, item, audio);
      await tapOn(tester, find.byType(BreakDownButton));
      expect(tester.takeException(), isNull);
      // The button is in sight without scrolling.
      final say = tester.getRect(find.text('Now you say it'));
      expect(say.bottom, lessThan(844));
      for (final tile in find.byType(PartTile).evaluate()) {
        expect(tile.size!.width, greaterThanOrEqualTo(AppSpace.minTouch));
      }
    });
  }

  test('silent letters are kept apart from the ones that are heard', () {
    final part = _part('(h)eur(e)');
    expect(part.text, 'heure');
    expect(part.heard, 'eur');
    expect(part.runs, [
      (text: 'h', silent: true),
      (text: 'eur', silent: false),
      (text: 'e', silent: true),
    ]);
  });

  test('the word is cut where its parts meet', () {
    expect(
      cutInParts('Comment allez-vous ?', [
        for (final s in ['co(m)', 'men', 't a(l)', 'le(z)', 'vou(s)']) _part(s),
      ]),
      ['Com', 'men', 't al', 'lez-', 'vous ?'],
    );
    expect(cutInParts("J'ai", [_part("j'ai")]), ["J'ai"]);
  });

  test('a tip says what is new about a part', () {
    for (final (letters, tip) in [
      ('mer', 'back of your throat'),
      ('tu', 'French u'),
      ('un(e)', 'French u'),
      ('bon', 'round, and let the sound come through your nose'),
      ('bien', 'spread, and let the sound come through your nose'),
      (
        'men(t)',
        "open, and let the sound come through your nose. Don't say the n",
      ),
      ('faim', "Don't say the m"),
      ('s a', 'wakes up'),
      ('vou(s)', '“ou”'),
      ('pa(s)', 'pale letters'),
      ('va', 'Listen'),
      ('co(m)', 'pale letters'),
    ]) {
      expect(syllableTip(_part(letters)), contains(tip), reason: letters);
    }
    // An n before a silent e is an ordinary n.
    for (final letters in [
      'phon(e)',
      'aim(e)',
      'bonn(e)',
      'femm(e)',
      'main(e)',
    ]) {
      expect(syllableTip(_part(letters)), isNot(contains('nose')));
    }
  });
}
