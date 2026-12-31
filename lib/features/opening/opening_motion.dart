import 'dart:math' as math;

import 'package:flutter/animation.dart';

import '../../app/theme.dart';

/// Where Pompon is, at one moment of the opening.
typedef PomponPose = ({
  /// His feet, measured from where he stands on the name.
  Offset feet,
  double size,

  /// Stretched or squashed, with his feet in place.
  double wide,
  double tall,
  double turn,
});

/// How one letter of the name is drawn, at one moment of the opening.
typedef LetterPose = ({double down, double wide, double tall});

/// The opening, moment by moment: Pompon runs in and the name pops up behind
/// him, he leaps back and lands on it, the letters ripple, and he hops off to
/// his place on the page.
///
/// Moments run from 0 to [end], whatever [AppMotion.opening] makes that last, so
/// a longer opening is the same movement, slower.
class OpeningMotion {
  const OpeningMotion({
    required this.unit,
    required this.start,
    required this.ground,
  });

  static const _run = 520.0;
  static const _land = 840.0;
  static const _leave = 1360.0;
  static const end = 1800.0;

  static const _small = 0.62;
  static const _turnBack = 150.0;
  static const _letterStep = 33.0;
  static const _out = Cubic(0.22, 1, 0.36, 1);

  /// 1 on a phone of 390 wide.
  final double unit;

  /// How far left of the middle he starts, and how far below the name he runs.
  final double start;
  final double ground;

  /// Whether he shows how happy he is: from the landing until he is nearly home.
  static bool isHappy(double at) => at >= _land && at < end - 160;

  /// Where he is. From the moment he leaves he heads for [home], measured like
  /// his feet, and becomes [homeSize].
  PomponPose pompon(double at, {Offset? home, double homeSize = 1}) {
    final (feet, size) = switch (at) {
      <= _run => _running(at / _run),
      <= _land => _leaping((at - _run) / (_land - _run)),
      _ => (Offset(0, _bounce((at - _land) / 320) * unit), 1.0),
    };
    final trip = home == null || at <= _leave
        ? 0.0
        : const Cubic(
            0.3,
            0,
            0.2,
            1,
          ).transform(math.min(1, (at - _leave) / (end - _leave)));

    return (
      feet: Offset.lerp(feet, home ?? feet, trip)!,
      size: size + (homeSize - size) * trip,
      wide: _along(at, _wide),
      tall: _along(at, _tall),
      turn: _along(at, _turn),
    );
  }

  /// Four small jumps, because his legs can't run.
  (Offset, double) _running(double t) => (
    Offset(
      -start + (start + _turnBack * unit) * t,
      ground - 34 * unit * math.sin(4 * math.pi * t).abs(),
    ),
    _small,
  );

  (Offset, double) _leaping(double t) => (
    Offset(
      _turnBack * unit * (1 - t),
      ground * (1 - t) - 1240 * unit * t * (1 - t),
    ),
    _small + (1 - _small) * t,
  );

  /// He goes down and up with the letters he landed on.
  static double _bounce(double t) {
    if (t >= 1) return 0;
    if (t < 0.16) return t / 0.16 * 13;
    final up = (t - 0.16) / 0.84;
    return 13 - 13 * up - 40 * math.sin(math.pi * up);
  }

  /// The letter at [place], counted from the middle one of the name.
  LetterPose letter(double at, int place) {
    final x = place * _letterStep * unit;
    final passed = _run * (start + x) / (start + _turnBack * unit) + 30;
    final popped = Interval(
      0,
      1,
      curve: AppMotion.spring,
    ).transform(((at - passed) / 220).clamp(0, 1));

    // The ripple starts under his feet and runs to both ends.
    final hit = at - _land - place.abs() * 28;
    return (
      down: unit * _along(hit, _ripple),
      wide: popped * _along(hit, _rippleWide),
      tall: popped * _along(hit, _rippleTall),
    );
  }

  /// The line under the name.
  double line(double at) =>
      const Interval(0, 1).transform(((at - _land - 60) / 180).clamp(0, 1)) *
      name(at);

  /// The name and its line fade as he leaves.
  double name(double at) => 1 - ((at - _leave) / 150).clamp(0.0, 1.0);

  /// How much of the blue is left, from the top.
  double blue(double at) =>
      1 -
      _out.transform(((at - _leave - 40) / (end - _leave - 40)).clamp(0, 1));

  static const _wide = [
    (_run - 60, 1.0, Curves.linear),
    (_run, 1.08, _out),
    (_run + 90, 0.94, Curves.linear),
    (_land - 5, 0.94, _out),
    (_land + 60, 1.18, _out),
    (_land + 190, 0.96, Curves.easeInOut),
    (_land + 330, 1.0, Curves.linear),
    (_leave - 120, 1.0, _out),
    (_leave, 1.12, _out),
    (_leave + 110, 0.92, Curves.easeInOut),
    (_leave + 440, 1.0, Curves.linear),
  ];
  static const _tall = [
    (_run - 60, 1.0, Curves.linear),
    (_run, 0.9, _out),
    (_run + 90, 1.08, Curves.linear),
    (_land - 5, 1.1, _out),
    (_land + 60, 0.78, _out),
    (_land + 190, 1.06, Curves.easeInOut),
    (_land + 330, 1.0, Curves.linear),
    (_leave - 120, 1.0, _out),
    (_leave, 0.84, _out),
    (_leave + 110, 1.1, Curves.easeInOut),
    (_leave + 440, 1.0, Curves.linear),
  ];
  static const _turn = [
    (_run, 0.12, Curves.easeInOut),
    (_run + 120, -0.16, Curves.easeInOut),
    (_land, 0.0, Curves.linear),
  ];
  static const _ripple = [
    (0.0, 0.0, _out),
    (50.0, 13.0, _out),
    (200.0, -20.0, Curves.easeIn),
    (320.0, 0.0, Curves.linear),
  ];
  static const _rippleWide = [
    (0.0, 1.0, _out),
    (50.0, 1.1, AppMotion.spring),
    (230.0, 1.0, Curves.linear),
  ];
  static const _rippleTall = [
    (0.0, 1.0, _out),
    (50.0, 0.76, AppMotion.spring),
    (230.0, 1.0, Curves.linear),
  ];

  /// The value at [at] on a path of (moment, value, how it goes to the next).
  static double _along(double at, List<(double, double, Curve)> path) {
    if (at <= path.first.$1) return path.first.$2;
    for (var i = 1; i < path.length; i++) {
      final (from, a, curve) = path[i - 1];
      final (to, b, _) = path[i];
      if (at < to) {
        return a + (b - a) * curve.transform((at - from) / (to - from));
      }
    }
    return path.last.$2;
  }
}
