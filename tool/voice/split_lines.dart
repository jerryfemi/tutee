import 'dart:math';
import 'dart:typed_data';

/// Written between lines that share a recording. Gemini doesn't read it out.
const longPause = '<long pause>';

/// Quieter than this counts as silence, out of 32768.
const _quiet = 180;

/// A pause at least this long separates two lines.
const _gapSeconds = 0.7;
const _windowSeconds = 0.02;

/// Room kept around each line, so soft sounds aren't cut off.
const _edgeSeconds = 0.15;

/// Cuts [wav] (16-bit, one channel) at its long pauses, into one WAV a line.
List<Uint8List> splitAtPauses(Uint8List wav) {
  final (rate, samples) = _read(wav);
  final window = (rate * _windowSeconds).round();
  final edge = (rate * _edgeSeconds).round();
  final gap = (_gapSeconds / _windowSeconds).round();

  final lines = <(int, int)>[];
  int? start;
  var end = 0, silent = 0;
  for (var at = 0; at < samples.length; at += window) {
    final next = min(at + window, samples.length);
    if (_isSilent(samples, at, next)) {
      silent++;
      if (start != null && silent >= gap) {
        lines.add((start, end));
        start = null;
      }
    } else {
      silent = 0;
      start ??= at;
      end = next;
    }
  }
  if (start != null) lines.add((start, end));

  return [
    for (final (from, to) in lines)
      _write(
        rate,
        samples.sublist(max(0, from - edge), min(samples.length, to + edge)),
      ),
  ];
}

bool _isSilent(Int16List samples, int from, int to) {
  for (var i = from; i < to; i++) {
    if (samples[i].abs() > _quiet) return false;
  }
  return true;
}

/// The sample rate and the samples. Skips the parts of the file in between.
(int, Int16List) _read(Uint8List wav) {
  final data = ByteData.sublistView(wav);
  var rate = 0;
  var at = 12; // after "RIFF", the size and "WAVE"
  while (at + 8 <= wav.length) {
    final name = String.fromCharCodes(wav, at, at + 4);
    final size = data.getUint32(at + 4, Endian.little);
    final body = at + 8;
    if (name == 'fmt ') rate = data.getUint32(body + 4, Endian.little);
    if (name == 'data') {
      final count = min(size, wav.length - body) ~/ 2;
      return (
        rate,
        Int16List.fromList([
          for (var i = 0; i < count; i++)
            data.getInt16(body + i * 2, Endian.little),
        ]),
      );
    }
    at = body + size + (size.isOdd ? 1 : 0);
  }
  throw const FormatException('Not a WAV file');
}

Uint8List _write(int rate, Int16List samples) {
  const header = 44;
  final bytes = samples.length * 2;
  final wav = ByteData(header + bytes);
  void text(int at, String value) {
    for (var i = 0; i < value.length; i++) {
      wav.setUint8(at + i, value.codeUnitAt(i));
    }
  }

  text(0, 'RIFF');
  wav.setUint32(4, header - 8 + bytes, Endian.little);
  text(8, 'WAVEfmt ');
  wav
    ..setUint32(16, 16, Endian.little) // size of this part
    ..setUint16(20, 1, Endian.little) // plain samples
    ..setUint16(22, 1, Endian.little) // one channel
    ..setUint32(24, rate, Endian.little)
    ..setUint32(28, rate * 2, Endian.little)
    ..setUint16(32, 2, Endian.little)
    ..setUint16(34, 16, Endian.little);
  text(36, 'data');
  wav.setUint32(40, bytes, Endian.little);
  for (var i = 0; i < samples.length; i++) {
    wav.setInt16(header + i * 2, samples[i], Endian.little);
  }
  return wav.buffer.asUint8List();
}
