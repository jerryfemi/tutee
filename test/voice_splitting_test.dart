import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';

import '../tool/voice/line_groups.dart';
import '../tool/voice/split_lines.dart';
import '../tool/voice/spoken_line.dart';

const _rate = 1000;

/// A WAV file of sounds and silences, given in milliseconds: a positive number
/// is sound, a negative one is silence.
Uint8List _wav(List<int> parts) {
  final samples = [
    for (final ms in parts)
      for (var i = 0; i < ms.abs(); i++) ms > 0 ? 5000 : 0,
  ];
  final wav = ByteData(44 + samples.length * 2);
  void text(int at, String value) {
    for (final (i, unit) in value.codeUnits.indexed) {
      wav.setUint8(at + i, unit);
    }
  }

  text(0, 'RIFF');
  text(8, 'WAVEfmt ');
  wav.setUint32(16, 16, Endian.little);
  wav.setUint32(24, _rate, Endian.little);
  text(36, 'data');
  wav.setUint32(40, samples.length * 2, Endian.little);
  for (final (i, sample) in samples.indexed) {
    wav.setInt16(44 + i * 2, sample, Endian.little);
  }
  return wav.buffer.asUint8List();
}

int _milliseconds(Uint8List wav) => (wav.length - 44) ~/ 2;

List<List<String>> _grouped(List<String> french) => [
  for (final group in groupLines([
    for (final line in french) SpokenLine(french: line, path: line),
  ]))
    [for (final line in group) line.french],
];

void main() {
  test('a recording is cut at its pauses, with room at the edges', () {
    final wav = _wav([-300, 600, -1000, 400, -1200, 500]);
    expect(splitAtPauses(wav, 3)!.map(_milliseconds), [900, 700, 650]);
  });

  test('the longest pauses count, so a line can have a short one', () {
    final wav = _wav([400, -500, 400, -800, 500]);
    expect(splitAtPauses(wav, 2)!.map(_milliseconds), [1450, 650]);
  });

  test('without enough pauses nothing is cut', () {
    expect(splitAtPauses(_wav([400, -200, 400]), 2), isNull);
  });

  test('pauses of about the same length are not guessed at', () {
    expect(splitAtPauses(_wav([400, -900, 400, -1000, 400]), 2), isNull);
  });

  test('a cut line can be read again', () {
    final line = splitAtPauses(_wav([600, -1000, 400]), 2)!.first;
    expect(splitAtPauses(line, 1), hasLength(1));
  });

  test('lines with a pause inside get their own recording', () {
    expect(_grouped(['Salut', 'Bonjour, madame.', 'Ça va ?', 'Merci']), [
      ['Salut', 'Ça va ?', 'Merci'],
      ['Bonjour, madame.'],
    ]);
  });

  test('at most ten lines share a recording', () {
    final groups = _grouped([for (var i = 0; i < 12; i++) 'Mot $i']);
    expect(groups.map((group) => group.length), [10, 2]);
  });
}
