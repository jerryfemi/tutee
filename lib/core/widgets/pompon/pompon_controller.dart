import 'package:flutter/foundation.dart';

/// What Pompon is doing. The orb around him shows this, so the app never
/// needs "Pompon is speaking" text pills.
enum PomponState { idle, listening, thinking, speaking }

/// What Pompon feels about what just happened. Named exactly as in the Rive
/// file's `reactionsEnum`; tool/pompon/ makes them.
enum PomponReaction {
  none,

  /// Hello, or the start of a call.
  wave,

  /// The learner is about to leave. Never for a wrong answer.
  sad,

  /// The learner chose something good, or did well.
  happy,

  /// Looking around for a signal.
  offline,

  /// Something went wrong on our side.
  oops,

  /// Pops up from below and waves, once.
  splash,
}

/// Pompon's 13 mouth shapes, exactly as named in the Rive file's
/// `visemes` enum. `idle` is a closed, resting mouth.
abstract final class Visemes {
  static const idle = 'idle';
  static const aei = 'A, E, I';
  static const ee = 'Ee';
  static const o = 'O';
  static const u = 'U';
  static const bmp = 'B, M, P';
  static const fv = 'F, V';
  static const l = 'L';
  static const r = 'R';
  static const th = 'Th';
  static const chjsh = 'Ch, J, Sh';
  static const qwoo = 'Q, W, Oo';
  static const consonants = 'C, D, G, K, N, S, T, X, Y, Z';

  static const all = [
    idle,
    aei,
    ee,
    o,
    u,
    bmp,
    fv,
    l,
    r,
    th,
    chjsh,
    qwoo,
    consonants,
  ];
}

/// Drives Pompon from anywhere in the app: the lesson player, the live
/// session, or a lip-sync engine that turns audio into mouth shapes.
class PomponController extends ChangeNotifier {
  PomponState _state = PomponState.idle;
  PomponReaction _reaction = PomponReaction.none;
  bool _talking = false;
  String _viseme = Visemes.idle;
  double _loudness = 0;

  PomponState get state => _state;
  PomponReaction get reaction => _reaction;
  bool get talking => _talking;
  String get viseme => _viseme;

  /// Voice loudness 0–1 while speaking. The orb rings pulse with it.
  double get loudness => _loudness;

  set state(PomponState value) {
    if (_state == value) return;
    _state = value;
    _talking = value == PomponState.speaking;
    if (!_talking) _viseme = Visemes.idle;
    notifyListeners();
  }

  /// Stays until it is set back to [PomponReaction.none]. It waits while he
  /// speaks, because a reaction holds his mouth still.
  set reaction(PomponReaction value) {
    if (_reaction == value) return;
    _reaction = value;
    notifyListeners();
  }

  set viseme(String value) {
    if (_viseme == value) return;
    _viseme = value;
    notifyListeners();
  }

  set loudness(double value) {
    final v = value.clamp(0.0, 1.0);
    if ((_loudness - v).abs() < 0.01) return;
    _loudness = v;
    notifyListeners();
  }
}
