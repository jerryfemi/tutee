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
