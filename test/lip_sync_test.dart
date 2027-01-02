import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/lip_sync/french_mouth.dart';
import 'package:tutee/core/lip_sync/mouth_sound.dart';
import 'package:tutee/core/lip_sync/mouth_track.dart';
import 'package:tutee/core/lip_sync/spoken_line.dart';
import 'package:tutee/core/lip_sync/use_lip_sync.dart';
import 'package:tutee/core/widgets/pompon/pompon_controller.dart';

String sounds(String french) =>
    mouthShapesFor(french).map((shape) => shape.sound.name).join(' ');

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
      ('Bonjour', 'lips o hush u r'),
      ('Bonsoir', 'lips o hiss u a r'),
      ('Salut', 'hiss a l u'),
      ('bonne nuit', 'lips o tongue tongue u i'),
      ('vous', 'teeth u'),
      ('tu', 'tongue u'),
      ('je', 'hush o'),
      ('quatre', 'tongue a tongue r'),
      ('au revoir', 'o r o teeth u a r'),
      ('bientôt', 'lips i e tongue o'),
      ('enchanté', 'a hush a tongue i'),
      ('merci', 'lips e r hiss i'),
      ("c'est", 'hiss i'),
      ('avec', 'a teeth e tongue'),
      ('secret', 'hiss o tongue r e'),
      ('monsieur', 'lips o hiss i o'),
    ]) {
      test(french, () => expect(sounds(french), expected));
    }

    test('"tu" and "ou" are small and round, not open like an English u', () {
      expect(mouthShapesFor('tu').last.sound.viseme, Visemes.qwoo);
      expect(mouthShapesFor('où').last.sound.viseme, Visemes.qwoo);
    });

    test('closes at a comma, but adds no pause at the end', () {
      expect(sounds('Oui, oui !'), 'u i pause u i');
    });

    test('a line without letters has no shapes', () {
      expect(sounds(''), isEmpty);
      expect(sounds('… 12 !'), isEmpty);
    });
  });

  group('Timing', () {
    test('fills the line, then rests', () {
      final track = MouthTrack.guessed('Bonjour', const Duration(seconds: 1));
      expect(track.soundAt(Duration.zero), MouthSound.lips);
      expect(track.soundAt(const Duration(milliseconds: 990)), MouthSound.r);
      expect(track.soundAt(const Duration(seconds: 1)), MouthSound.pause);
    });

    test('an empty line is over at once', () {
      final track = MouthTrack.guessed('', Duration.zero);
      expect(track.soundAt(Duration.zero), MouthSound.pause);
    });
  });

  group('Consonants made inside the mouth', () {
    String shapes(List<MouthSound> sounds) {
      final track = MouthTrack.heard([
        for (final (i, sound) in sounds.indexed)
          (sound: sound, at: Duration(milliseconds: 100 * i)),
      ]);
      return [
        for (var i = 0; i < sounds.length; i++)
          track.visemeAt(Duration(milliseconds: 100 * i)),
      ].join(' | ');
    }

    test('are already round before a round vowel, as in "tu"', () {
      expect(
        shapes([MouthSound.tongue, MouthSound.u]),
        '${Visemes.qwoo} | ${Visemes.qwoo}',
      );
    });

    test('stay round after one at the end of a word, as in "bonjour"', () {
      expect(
        shapes([MouthSound.u, MouthSound.r, MouthSound.pause, MouthSound.a]),
        '${Visemes.qwoo} | ${Visemes.qwoo} | ${Visemes.idle} | ${Visemes.aei}',
      );
    });

    test('only narrow the mouth beside an open or spread vowel', () {
      expect(
        shapes([MouthSound.a, MouthSound.tongue, MouthSound.i]),
        '${Visemes.aei} | ${Visemes.u} | ${Visemes.ee}',
      );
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
      expect(seen, containsAll([
          Visemes.bmp, Visemes.o, Visemes.qwoo, //
        ]));

      speaking.value = null;
      expect(pompon.state, PomponState.idle);
      expect(pompon.viseme, Visemes.idle);
      await tester.pumpAndSettle();
    });

    testWidgets('follows a recording, not the clock', (tester) async {
      var position = Duration.zero;
      await tester.pumpWidget(_Mouth(pompon, speaking));
      speaking.value = SpokenLine(
        french: 'Papa',
        length: const Duration(seconds: 1),
        mouth: const [
          (sound: MouthSound.pause, at: Duration.zero),
          (sound: MouthSound.lips, at: Duration(milliseconds: 300)),
          (sound: MouthSound.a, at: Duration(milliseconds: 500)),
        ],
        position: () => position,
      );
      await tester.pump();
      // The sound hasn't started yet.
      await tester.pump(const Duration(milliseconds: 700));
      expect(pompon.viseme, Visemes.idle);

      // A little early, because the shape needs time to change.
      position = const Duration(milliseconds: 300) - AppMotion.mouthLead;
      await tester.pump(const Duration(milliseconds: 10));
      expect(pompon.viseme, Visemes.bmp);
      position = const Duration(milliseconds: 600);
      await tester.pump(const Duration(milliseconds: 10));
      expect(pompon.viseme, Visemes.aei);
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
