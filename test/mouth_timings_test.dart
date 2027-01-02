import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/lip_sync/mouth_sound.dart';
import 'package:tutee/core/lip_sync/mouth_timings.dart';
import 'package:tutee/core/services/clip_version.dart';

import '../tool/pompon/quick_mouth.dart';
import '../tool/pompon/rive_format.dart';
import '../tool/pompon/rive_keys.dart';
import '../tool/voice/hear_line.dart';
import '../tool/voice/hear_phones.dart';
import '../tool/voice/match_sounds.dart';
import '../tool/voice/mouth_file.dart';
import '../tool/voice/time_mouths.dart';

class _Bundle extends CachingAssetBundle {
  _Bundle(this.files);
  final Map<String, String> files;
  int loads = 0;

  @override
  Future<ByteData> load(String key) async {
    loads++;
    final file = files[key];
    if (file == null) throw StateError('No $key');
    return ByteData.sublistView(utf8.encode(file));
  }
}

/// Half a second of silence, a hum, a hiss, a hum and silence again: "assa".
/// The [gap], in seconds, is silent too.
Int16List _assa({(double, double) gap = (0, 0)}) {
  const rate = 16000;
  final random = Random(1);
  double sample(int i) {
    final t = i / rate;
    if (t < 0.5 || t >= 1.1 || (t >= gap.$1 && t < gap.$2)) return 0;
    if (t >= 0.7 && t < 0.9) return (random.nextDouble() - 0.5) * 6000;
    return [500, 900, 1500].fold(0, (sum, hz) => sum + 5000 * sin(2 * pi * hz * t));
  }

  final samples = [for (var i = 0; i < rate * 1.5; i++) sample(i)];
  // The hiss has no low sounds.
  return Int16List.fromList([
    for (var i = 0; i < samples.length; i++)
      (i > 0 && i / rate >= 0.7 && i / rate < 0.9
              ? samples[i] - samples[i - 1]
              : samples[i])
          .round(),
  ]);
}

void main() {
  group('what the speech model heard', () {
    // The model hears the first sound late, and knows nothing of silence.
    const phones = <Phone>[
      (sign: 'a', ms: 580),
      (sign: 's', ms: 700),
      (sign: '\u0303', ms: 800), // changes nothing
      (sign: 'a', ms: 900),
    ];

    test('starts and rests with the voice in the recording', () {
      final heard = matchSounds(phones, listen(_assa()));
      expect(heard.map((h) => h.sound), [
        MouthSound.pause, MouthSound.a, MouthSound.hiss, MouthSound.a, //
        MouthSound.pause,
      ]);
      for (final (i, ms) in [0, 500, 700, 900, 1100].indexed) {
        expect(heard[i].ms, closeTo(ms, 30), reason: 'sound $i');
      }
    });

    test('closes the lips before a p can be heard', () {
      final heard = matchSounds(const [
        (sign: 'a', ms: 500),
        (sign: 'p', ms: 1000),
      ], listen(_assa(gap: (0.92, 1.0))));
      final lips = heard.singleWhere((h) => h.sound == MouthSound.lips);
      expect(lips.ms, closeTo(920, 30));
    });
  });

  // When this fails: dart run tool/voice/time_mouths.dart
  test('every recording in the app has been timed', () {
    for (final line in everyLine()) {
      final recording = File(line.path);
      if (!recording.existsSync()) continue;
      final file = File('${recording.parent.path}/$mouthFileName');
      final all = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
      final timed = all[line.path.split('/').last] as Map<String, dynamic>?;
      expect(timed, isNotNull, reason: '${line.path} is not timed');
      expect(
        timed!['bytes'],
        recording.lengthSync(),
        reason: '${line.path} was replaced',
      );
      expect(
        timed['version'],
        clipVersion(recording.readAsBytesSync()),
        reason: '${line.path} was replaced',
      );
      final sounds = timed['sounds'] as List;
      expect(sounds, isNotEmpty, reason: line.french);
      var before = -1;
      for (final [name as String, ms as int] in sounds) {
        expect(MouthSound.values.asNameMap(), contains(name));
        expect(ms, greaterThan(before), reason: line.french);
        before = ms;
      }
      expect((sounds.last as List).first, MouthSound.pause.name);
    }
  });

  test('reads the times of a recording, one file for a whole folder', () async {
    expect(mouthFileName, MouthTimings.fileName);
    final bundle = _Bundle({
      'audio/mouths.json':
          '{"tu.mp3": {"bytes": 1, "sounds": [["tongue", 80], ["u", 170]]}}',
    });
    final timings = MouthTimings(bundle: bundle);
    expect(await timings.of('audio/tu.mp3'), const [
      (sound: MouthSound.tongue, at: Duration(milliseconds: 80)),
      (sound: MouthSound.u, at: Duration(milliseconds: 170)),
    ]);
    expect(await timings.of('audio/new.mp3'), isNull);
    expect(bundle.loads, 1);
    expect(await timings.of('elsewhere/tu.mp3'), isNull);
  });

  group("Pompon's file", () {
    final objects = readObjects(File('assets/rive/pompon.riv').readAsBytesSync());

    test('changes his mouth fast enough for speech', () {
      final layers = [
        for (final o in objects)
          if (o.type == RiveType.layer) o.start,
      ];
      final changes = [
        for (final o in objects)
          if (o.type == RiveType.transition &&
              o.start > layers[1] &&
              o.start < layers[2])
            o.numbers[RiveKey.transitionMs],
      ];
      expect(changes, hasLength(13));
      expect(changes, everyElement(mouthChangeMs));
      expect(AppMotion.mouthLead.inMilliseconds, lessThan(mouthChangeMs));
    });

    test('never closes his mouth by itself', () {
      final own = objects.where(
        (o) => o.type == RiveType.listener && o.numbers[RiveKey.listenerKind] == 5,
      );
      expect(own, isEmpty);
    });
  });
}
