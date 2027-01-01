import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/lip_sync/french_mouth.dart';
import 'package:tutee/core/lip_sync/mouth_sound.dart';
import 'package:tutee/core/lip_sync/mouth_timings.dart';
import 'package:tutee/core/services/clip_version.dart';

import '../tool/pompon/quick_mouth.dart';
import '../tool/pompon/rive_format.dart';
import '../tool/pompon/rive_keys.dart';
import '../tool/voice/hear_line.dart';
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
Int16List _assa() {
  const rate = 16000;
  final random = Random(1);
  double sample(int i) {
    final t = i / rate;
    if (t < 0.5 || t >= 1.1) return 0;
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
  test('finds the sounds of a line in a recording', () {
    final heard = matchSounds('assa', listen(_assa()));
    expect(heard.map((h) => h.sound), [
      MouthSound.pause, MouthSound.a, MouthSound.hiss, MouthSound.a, //
      MouthSound.pause,
    ]);
    for (final (i, ms) in [0, 500, 700, 900, 1100].indexed) {
      expect(heard[i].start * momentMs, closeTo(ms, 30), reason: 'sound $i');
    }
  });

  test('says so when a recording is too short for its line', () {
    expect(
      () => matchSounds('Bonjour madame', listen(Int16List(1600))),
      throwsFormatException,
    );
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
      final sounds = [
        for (final [name as String, _] in timed['sounds'] as List)
          if (name != MouthSound.pause.name) name,
      ];
      expect(sounds, [
        for (final shape in mouthShapesFor(line.french))
          if (shape.sound != MouthSound.pause) shape.sound.name,
      ], reason: line.french);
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
