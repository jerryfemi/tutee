import 'visemes.dart';

/// How a sound is heard, so it can be found in a recording.
enum SoundKind { vowel, soft, hiss, stop, silence }

/// The French sounds that look different on Pompon's mouth.
///
/// His shapes were drawn for English letters, so each sound uses the shape
/// that looks right, whatever its name: the U in "tu" is said with small round
/// lips, not with the open mouth of the English "uh".
///
/// Sounds made inside the mouth have no shape of their own: in French the lips
/// already take the shape of the vowel beside them (see MouthTrack).
enum MouthSound {
  /// *a* and *an*: wide open.
  a(Visemes.aei, SoundKind.vowel),

  /// *i* and *é*: a wide smile.
  i(Visemes.ee, SoundKind.vowel),

  /// *è*, *ai* and *in*: half open.
  e(Visemes.u, SoundKind.vowel),

  /// *o*, *on*, *eu* and the *e* in "je": round.
  o(Visemes.o, SoundKind.vowel),

  /// *ou* and *u*: small and round.
  u(Visemes.qwoo, SoundKind.vowel),

  /// *p*, *b* and *m*: closed.
  lips(Visemes.bmp, SoundKind.stop),

  /// *f* and *v*: teeth on the lip.
  teeth(Visemes.fv, SoundKind.soft),

  /// *ch* and *j*: lips pushed forward, more than in English.
  hush(Visemes.qwoo, SoundKind.hiss),

  /// *s* and *z*.
  hiss(null, SoundKind.hiss),

  /// *t*, *d*, *n*, *k* and *g*: made inside the mouth.
  tongue(null, SoundKind.stop),
  l(null, SoundKind.soft),

  /// Made in the throat, so the lips do nothing special.
  r(null, SoundKind.soft),
  pause(Visemes.idle, SoundKind.silence);

  const MouthSound(this.viseme, this.kind);

  /// Null when it takes the shape of a vowel beside it.
  final String? viseme;
  final SoundKind kind;
}
