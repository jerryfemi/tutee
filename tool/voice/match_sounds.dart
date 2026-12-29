import 'dart:math';

import 'package:tutee/core/lip_sync/french_mouth.dart';
import 'package:tutee/core/lip_sync/mouth_sound.dart';

import 'hear_line.dart';

/// A sound of a line, and the moments it is heard: from [start] up to [end].
typedef HeardSound = ({MouthSound sound, int start, int end});

/// Finds when each sound of [french] is heard in [moments].
///
/// The order is known, so only the borders are searched: every way to cut the
/// recording is scored, and the best one wins. A cut is good when each piece
/// sounds the same from start to end, sounds like its kind (a vowel is loud, an
/// s hisses, a p is nearly silent), and lasts about as long as such a sound
/// does. Silence is allowed at both ends and between words.
List<HeardSound> matchSounds(String french, List<Moment> moments) {
  final parts = _parts(french);
  final count = moments.length;
  final piece = _Pieces(moments);

  // best[p][t]: the lowest cost of the first p parts filling t moments.
  final best = [
    for (var p = 0; p <= parts.length; p++)
      List.filled(count + 1, double.infinity),
  ];
  final from = [
    for (var p = 0; p <= parts.length; p++) List.filled(count + 1, 0),
  ];
  best[0][0] = 0;
  for (var p = 1; p <= parts.length; p++) {
    final sound = parts[p - 1];
    final (shortest, longest) = _limits(sound.kind);
    // A silence can be left out.
    if (sound == MouthSound.pause) {
      for (var t = 0; t <= count; t++) {
        best[p][t] = best[p - 1][t];
        from[p][t] = t;
      }
    }
    for (var end = shortest; end <= count; end++) {
      for (var start = max(0, end - longest); start <= end - shortest; start++) {
        final before = best[p - 1][start];
        if (before == double.infinity) continue;
        final isLast = p == parts.length - 1;
        final cost = before + piece.cost(sound.kind, start, end, isLast: isLast);
        if (cost < best[p][end]) {
          best[p][end] = cost;
          from[p][end] = start;
        }
      }
    }
  }
  if (best.last[count] == double.infinity) {
    throw const FormatException('The recording is too short for its line');
  }

  final heard = <HeardSound>[];
  var end = count;
  for (var p = parts.length; p > 0; p--) {
    final start = from[p][end];
    if (end > start) heard.add((sound: parts[p - 1], start: start, end: end));
    end = start;
  }
  return heard.reversed.toList();
}

/// The sounds of [french], with room for silence around every word.
List<MouthSound> _parts(String french) {
  final shapes = mouthShapesFor(french);
  final parts = [MouthSound.pause];
  void addPause() {
    if (parts.last != MouthSound.pause) parts.add(MouthSound.pause);
  }

  for (final (i, shape) in shapes.indexed) {
    final isNewWord = i > 0 && shape.wordStart != shapes[i - 1].wordStart;
    // The m of "m'appelle" isn't a word of its own.
    final isApart = isNewWord && french[shape.wordStart - 1].trim().isEmpty;
    if (isApart || shape.sound == MouthSound.pause) addPause();
    if (shape.sound != MouthSound.pause) parts.add(shape.sound);
  }
  addPause();
  return parts;
}

/// The shortest and longest a sound can be, in moments. Shorter silences are
/// part of speaking, such as before a p or a t.
(int, int) _limits(SoundKind kind) => switch (kind) {
  SoundKind.silence => (8, 200),
  SoundKind.vowel => (4, 50),
  _ => (3, 30),
};

/// Scores a piece of the recording.
class _Pieces {
  _Pieces(List<Moment> moments)
    : _bands = [
        for (var b = 0; b < moments.first.bands.length; b++)
          _sums(moments.map((m) => m.bands[b])),
      ],
      _squares = [
        for (var b = 0; b < moments.first.bands.length; b++)
          _sums(moments.map((m) => m.bands[b] * m.bands[b])),
      ],
      _unlike = {
        for (final kind in SoundKind.values)
          kind: _sums(moments.map((m) => _unlikeness(kind, m))),
      };

  final List<List<double>> _bands;
  final List<List<double>> _squares;
  final Map<SoundKind, List<double>> _unlike;

  static List<double> _sums(Iterable<double> values) {
    final sums = [0.0];
    for (final value in values) {
      sums.add(sums.last + value);
    }
    return sums;
  }

  double cost(SoundKind kind, int start, int end, {required bool isLast}) {
    if (start == end) return 0;
    final sums = _unlike[kind]!;
    return sums[end] -
        sums[start] +
        _unevenness(start, end) +
        _oddLength(kind, end - start, isLast: isLast);
  }

  /// How much the sound changes inside the piece.
  double _unevenness(int start, int end) {
    var total = 0.0;
    for (var b = 0; b < _bands.length; b++) {
      final sum = _bands[b][end] - _bands[b][start];
      total +=
          _squares[b][end] - _squares[b][start] - sum * sum / (end - start);
    }
    return total / _bands.length * _unevennessCounts;
  }
}

// How much each part of a score counts. Chosen by comparing the borders in
// 29 recordings with those of a speech recogniser: 97% were within 30 ms.
const _unevennessCounts = 0.16;
const _oddLengthCounts = 64;

/// How little a moment sounds like [kind].
double _unlikeness(SoundKind kind, Moment m) {
  double off(double value, double usual, double spread) =>
      pow((value - usual) / spread, 2).toDouble();
  return switch (kind) {
    SoundKind.vowel => off(min(m.voice, -5), -5, 7) + off(m.hiss, 0, 0.35),
    SoundKind.soft => off(m.voice, -14, 9) + off(m.hiss, 0.1, 0.5),
    SoundKind.stop => off(max(m.voice, -22), -22, 9),
    SoundKind.hiss => off(m.hiss, 0.9, 0.3) + off(m.voice, -24, 14),
    SoundKind.silence => off(max(m.voice, -45), -45, 6),
  };
}

/// How unusual the length is. The last vowel of a French line is drawn out.
double _oddLength(SoundKind kind, int moments, {required bool isLast}) {
  final usual = switch (kind) {
    SoundKind.vowel => isLast ? 20 : 10,
    SoundKind.soft => 6,
    SoundKind.stop => 8,
    SoundKind.hiss => 10,
    SoundKind.silence => moments,
  };
  return _oddLengthCounts * pow(log(moments / usual), 2).toDouble();
}
