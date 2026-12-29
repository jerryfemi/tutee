import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

const _rate = 16000;

/// One moment of a recording is 10 ms.
const momentMs = 10;
const _hop = _rate * momentMs ~/ 1000;
const _window = _hop * 5 ~/ 2;

/// Where the bands of [Moment.bands] start and end, in Hz.
const _edges = [100, 300, 600, 1000, 1600, 2400, 3500, 5000, 7600];
const _firstHissBand = 6;

/// Quieter than this, in dB below the loudest moment, sounds like nothing.
const _floor = -50.0;

/// What is heard in 10 ms of a recording.
class Moment {
  const Moment(this.bands, {required this.voice, required this.hiss});

  /// How loud each band is, in dB below the loudest moment of the line.
  final List<double> bands;

  /// How loud the voice is, without low hum and hiss, in the same dB.
  final double voice;

  /// How much of the sound is hiss, as in s and ch: 0 to 1.
  final double hiss;
}

/// Listens to the recording at [path], moment by moment. Needs ffmpeg.
Future<List<Moment>> hearLine(String path) async {
  final result = await Process.run('ffmpeg', [
    '-v', 'error', '-i', path, //
    '-ac', '1', '-ar', '$_rate', '-f', 's16le', '-',
  ], stdoutEncoding: null);
  if (result.exitCode != 0) {
    throw ProcessException('ffmpeg', [path], '${result.stderr}');
  }
  final bytes = Uint8List.fromList(result.stdout as List<int>);
  return listen(bytes.buffer.asInt16List());
}

/// The moments of [samples], at 16,000 a second.
List<Moment> listen(Int16List samples) {
  final powers = [
    for (var at = 0; at < samples.length; at += _hop) _bandPowers(samples, at),
  ];
  double voiceOf(List<double> p) => p[1] + p[2] + p[3] + p[4] + p[5];
  final loudest = powers.map(voiceOf).fold(1e-9, max);
  double dB(double power) =>
      max(_floor, 10 * log(max(power, 1e-9) / loudest) / ln10);

  return [
    for (final p in powers)
      Moment(
        [for (final power in p) dB(power)],
        voice: dB(voiceOf(p)),
        hiss: p.skip(_firstHissBand).fold(0.0, (a, b) => a + b) /
            p.fold(1e-9, (a, b) => a + b),
      ),
  ];
}

/// The power in each band around the sample [at].
List<double> _bandPowers(Int16List samples, int at) {
  const step = _rate / _window;
  final from = at + _hop ~/ 2 - _window ~/ 2;
  final powers = List.filled(_edges.length - 1, 0.0);
  for (var band = 0; band < powers.length; band++) {
    for (var bin = (_edges[band] / step).ceil();
        bin * step < _edges[band + 1];
        bin++) {
      var real = 0.0, imaginary = 0.0;
      for (var i = max(0, -from); i < _window; i++) {
        if (from + i >= samples.length) break;
        final faded = samples[from + i] * _fade[i];
        real += faded * _cos[bin * i % _window];
        imaginary += faded * _cos[(bin * i + _window ~/ 4) % _window];
      }
      powers[band] += real * real + imaginary * imaginary;
    }
  }
  return powers;
}

final _cos = [
  for (var i = 0; i < _window; i++) cos(2 * pi * i / _window),
];
final _fade = [for (final c in _cos) 0.5 - 0.5 * c];
