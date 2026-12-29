/// Reads where things are in a .riv file, and writes new ones.
library;

import 'dart:convert';
import 'dart:typed_data';

class RiveObject {
  const RiveObject(this.type, this.start, this.end, this.numbers);
  final int type;
  final int start;
  final int end;

  /// Its whole numbers, by key.
  final Map<int, int> numbers;
}

/// Where every object starts and ends. Of the values, only whole numbers are
/// decoded.
List<RiveObject> readObjects(Uint8List riv) {
  if (ascii.decode(riv.sublist(0, 4)) != 'RIVE') {
    throw const FormatException('Not a Rive file');
  }
  var at = 4;
  int uint() {
    var value = 0, shift = 0;
    while (true) {
      final byte = riv[at++];
      value |= (byte & 127) << shift;
      if (byte < 128) return value;
      shift += 7;
    }
  }

  uint(); // major version
  uint(); // minor version
  uint(); // file id
  var listed = 0;
  while (uint() != 0) {
    listed++;
  }
  at += (listed / 4).ceil() * 4; // four keys to each block of four bytes

  final objects = <RiveObject>[];
  while (at < riv.length) {
    final start = at;
    final type = uint();
    final numbers = <int, int>{};
    for (var key = uint(); key != 0; key = uint()) {
      if (_textKeys.contains(key)) {
        final length = uint();
        at += length;
      } else if (_fourByteKeys.contains(key)) {
        at += 4;
      } else {
        numbers[key] = uint();
      }
    }
    objects.add(RiveObject(type, start, at, numbers));
  }
  return objects;
}

/// How the keys in this file are stored. All others are whole numbers.
const _textKeys = {4, 55, 138, 203, 212, 268, 557, 572, 578, 588};
const _fourByteKeys = {
  7, 8, 11, 12, 13, 14, 15, 16, 17, 18, 24, 25, 37, 47, 58, 70, 79, 80, 81, //
  82, 83, 84, 85, 86, 87, 89, 90, 91, 96, 97, 98, 99, 100, 101, 104, 105, 106,
  107, 108, 109, 207, 208, 274, 285, 286, 292, 363, 749, 750, 751,
};

List<int> riveObject(int type, Map<int, List<int>> values) => [
      ...riveUint(type),
      for (final entry in values.entries) ...[
        ...riveUint(entry.key),
        ...entry.value,
      ],
      0,
    ];

List<int> riveUint(int value) => [
      for (; value > 127; value >>= 7) (value & 127) | 128,
      value,
    ];

List<int> riveText(String text) {
  final bytes = utf8.encode(text);
  return [...riveUint(bytes.length), ...bytes];
}

List<int> riveNumber(double value) =>
    (ByteData(4)..setFloat32(0, value, Endian.little)).buffer.asUint8List();
