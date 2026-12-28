import 'dart:math';
import 'dart:typed_data';

/// Written between lines that share a recording. Gemini doesn't read it out.
const longPause = '<long pause>';

/// Quieter than this counts as silence, out of 32768.
const _quiet = 180;

/// Shorter silences are part of speaking, such as before a p or a t.
const _shortestGap = 0.35;

/// A pause between lines is at least this many times longer than any inside
/// them. Otherwise it is a guess which is which.
const _clearlyLonger = 1.5;
const _windowSeconds = 0.02;

/// Room kept around each line, so soft sounds aren't cut off.
const _edgeSeconds = 0.15;

/// Cuts [wav] (16-bit, one channel) into [count] lines, one WAV each, at its
/// longest pauses. How long the voice waits differs per recording.
///
/// Null when it isn't clear where, so no file gets the wrong words.
List<Uint8List>? splitAtPauses(Uint8List wav, int count) {
  final (rate, samples) = _read(wav);
  final sounds = _sounds(samples, (rate * _windowSeconds).round());
  final shortest = (rate * _shortestGap).round();

  int gapAfter(int i) => sounds[i + 1].$1 - sounds[i].$2;
  final gaps = [
    for (var i = 0; i < sounds.length - 1; i++)
      if (gapAfter(i) >= shortest) i,
  ]..sort((a, b) => gapAfter(b).compareTo(gapAfter(a)));
  if (sounds.isEmpty || gaps.length < count - 1) return null;
  if (count > 1 && gaps.length >= count) {
    final between = gapAfter(gaps[count - 2]);
    final inside = gapAfter(gaps[count - 1]);
    if (between < inside * _clearlyLonger) return null;
  }
  final cuts = gaps.take(count - 1).toList()..sort();

  final edge = (rate * _edgeSeconds).round();
  final firsts = [0, for (final cut in cuts) cut + 1];
  final lasts = [...cuts, sounds.length - 1];
  return [
    for (var i = 0; i < count; i++)
      _write(
        rate,
        samples.sublist(
          max(0, sounds[firsts[i]].$1 - edge),
          min(samples.length, sounds[lasts[i]].$2 + edge),
        ),
      ),
  ];
}

/// Where each stretch of sound starts and ends.
List<(int, int)> _sounds(Int16List samples, int window) {
  final sounds = <(int, int)>[];
  int? start;
  for (var at = 0; at < samples.length; at += window) {
    final silent = _isSilent(samples, at, min(at + window, samples.length));
    if (!silent) start ??= at;
    if (silent && start != null) {
      sounds.add((start, at));
      start = null;
    }
  }
  if (start != null) sounds.add((start, samples.length));
  return sounds;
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
