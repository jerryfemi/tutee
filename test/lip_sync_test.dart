import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/core/lip_sync/french_mouth.dart';
import 'package:tutee/core/lip_sync/mouth_track.dart';
import 'package:tutee/core/lip_sync/spoken_line.dart';
import 'package:tutee/core/lip_sync/use_lip_sync.dart';
import 'package:tutee/core/lip_sync/voice_pace.dart';
import 'package:tutee/core/widgets/pompon/pompon_controller.dart';

const _c = Visemes.consonants;
const _a = Visemes.aei;
const _w = Visemes.qwoo;

List<String> shapes(String french) => [
  for (final shape in mouthShapesFor(french)) shape.viseme,
];

class _Mouth extends HookWidget {
  const _Mouth(this.pompon, this.speaking);

  final PomponController pompon;
  final ValueNotifier<SpokenLine?> speaking;

  @override
  Widget build(BuildContext context) {
    useLipSync(pompon, speaking);
    return const SizedBox();
  }
}

void main() {
  group('Mouth shapes from French spelling', () {
    for (final (french, expected) in [
      ('Bonjour', [Visemes.bmp, Visemes.o, Visemes.chjsh, _w, Visemes.r]),
      ('Bonsoir', [Visemes.bmp, Visemes.o, _c, _w, _a, Visemes.r]),
      ('Salut', [_c, _a, Visemes.l, Visemes.u]),
      ('bonne nuit', [
        Visemes.bmp, Visemes.o, _c, _c, //
        _c, Visemes.u, Visemes.ee,
      ]),
      ('vous', [Visemes.fv, _w]),
      ('je', [Visemes.chjsh, _a]),
      ('quatre', [_c, _a, _c, Visemes.r]),
      ('au revoir', [Visemes.o, Visemes.r, _a, Visemes.fv, _w, _a, Visemes.r]),
      ('bientôt', [Visemes.bmp, Visemes.ee, _a, _c, Visemes.o]),
      ('enchanté', [_a, Visemes.chjsh, _a, _c, _a]),
    ]) {
      test(french, () => expect(shapes(french), expected));
    }

    test('closes at a comma, but adds no pause at the end', () {
      expect(shapes('Oui, oui !').where((v) => v == Visemes.idle), hasLength(1));
      expect(shapes('Oui, oui !').last, isNot(Visemes.idle));
    });

    test('a line without letters has no shapes', () {
      expect(shapes(''), isEmpty);
      expect(shapes('… 12 !'), isEmpty);
    });
  });

  group('Timing', () {
    test('fills the line, then rests', () {
      final track = MouthTrack('Bonjour', const Duration(seconds: 1));
      expect(track.shapeAt(Duration.zero), Visemes.bmp);
      expect(track.shapeAt(const Duration(milliseconds: 990)), Visemes.r);
      expect(track.shapeAt(const Duration(seconds: 1)), Visemes.idle);
    });

    test('finds where a word begins', () {
      final track = MouthTrack('oui oui', const Duration(seconds: 1));
      expect(track.startOf(0), Duration.zero);
      expect(track.startOf(4).inMilliseconds, closeTo(500, 1));
    });

    test('an empty line is over at once', () {
      final track = MouthTrack('', Duration.zero);
      expect(track.shapeAt(Duration.zero), Visemes.idle);
      expect(track.startOf(3), Duration.zero);
    });

    test('learns how fast the voice is, for each speed', () {
      final pace = VoicePace();
      final slowGuess = pace.lengthOf('Bonjour', speed: 0.5);
      pace.learn('Bonjour', speed: 1, took: const Duration(seconds: 2));
      expect(pace.lengthOf('Bonjour', speed: 1).inMilliseconds, 2000);
      expect(pace.lengthOf('Bonjour', speed: 0.5), slowGuess);
    });
  });

  group("Pompon's mouth", () {
    late PomponController pompon;
    late ValueNotifier<SpokenLine?> speaking;

    setUp(() {
      pompon = PomponController();
      speaking = ValueNotifier(null);
    });

    Future<void> say(WidgetTester tester, String french) async {
      await tester.pumpWidget(_Mouth(pompon, speaking));
      speaking.value = SpokenLine(
        french: french,
        length: const Duration(seconds: 1),
      );
      await tester.pump(); // the clock starts
    }

    testWidgets('moves while he speaks and rests after', (tester) async {
      await say(tester, 'Bonjour');
      expect(pompon.state, PomponState.speaking);
      final seen = <String>{};
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 50));
        seen.add(pompon.viseme);
      }
      expect(seen, containsAll([Visemes.bmp, Visemes.o, _w, Visemes.r]));

      speaking.value = null;
      expect(pompon.state, PomponState.idle);
      expect(pompon.viseme, Visemes.idle);
      await tester.pumpAndSettle();
    });

    testWidgets('jumps to the word the voice has reached', (tester) async {
      await say(tester, 'papa vous');
      speaking.value = speaking.value!.copyWith(letter: 5);
      await tester.pump(const Duration(milliseconds: 10));
      expect(pompon.viseme, Visemes.fv);
    });

    testWidgets('leaves him alone when he is already listening', (
      tester,
    ) async {
      await say(tester, 'Bonjour');
      pompon.state = PomponState.listening;
      await tester.pump(const Duration(milliseconds: 100));
      expect(pompon.viseme, Visemes.idle);
      speaking.value = null;
      expect(pompon.state, PomponState.listening);
    });

    testWidgets('stops when his screen closes halfway', (tester) async {
      await say(tester, 'Bonjour');
      await tester.pumpWidget(const SizedBox());
      speaking.value = null;
      expect(tester.takeException(), isNull);
    });
  });
}
