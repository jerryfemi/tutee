import 'dart:math';

import 'package:tutee/core/lip_sync/mouth_sound.dart';

import 'hear_line.dart';
import 'hear_phones.dart';

/// A sound of a line and the millisecond it starts at.
typedef HeardSound = ({MouthSound sound, int ms});

/// Quieter than this in every band, in dB below the loudest moment, is silence.
const _quiet = -35.0;

/// A shorter silence is part of speaking, such as before a p or a t.
const _shortestPause = 120;

/// The longest a mouth stays closed before a p or a b is heard.
const _longestClosing = 100;

/// Turns what the speech model heard into mouth sounds, and adds the silences,
/// which are measured in the recording itself.
List<HeardSound> matchSounds(List<Phone> phones, List<Moment> moments) {
  final silent = [for (final m in moments) m.bands.every((b) => b < _quiet)];
  final silences = <({int from, int to})>[];
  var from = 0;
  for (var i = 0; i <= silent.length; i++) {
    if (i < silent.length && silent[i]) continue;
    final atAnEnd = from == 0 || i == silent.length;
    if (i > from && (atAnEnd || (i - from) * momentMs >= _shortestPause)) {
      silences.add((from: from * momentMs, to: i * momentMs));
    }
    from = i + 1;
  }

  final heard = <HeardSound>[(sound: MouthSound.pause, ms: 0)];
  void add(MouthSound sound, int ms) {
    final last = heard.last;
    if (ms > last.ms) {
      heard.add((sound: sound, ms: ms));
    } else {
      // Two sounds at one moment: the later one is what is seen.
      heard.last = (sound: sound, ms: last.ms);
    }
  }

  var next = 0; // the next silence
  var isAfterSilence = true;
  for (final phone in phones) {
    final sound = _soundOf(phone.sign);
    if (sound == null) continue;
    var at = phone.ms;
    while (next < silences.length && silences[next].to <= at) {
      final silence = silences[next++];
      if (silence.from > 0) add(MouthSound.pause, silence.from);
      isAfterSilence = true;
    }
    // The model hears the first sound after a silence late.
    if (isAfterSilence) {
      at = next > 0 ? min(at, silences[next - 1].to) : at;
    } else if (sound == MouthSound.lips) {
      at = _closingBefore(at, moments);
    }
    isAfterSilence = false;
    add(sound, max(at, heard.last.ms + momentMs));
  }
  final end =
      silences.isNotEmpty && silences.last.to >= moments.length * momentMs
      ? silences.last.from
      : moments.length * momentMs;
  add(MouthSound.pause, max(end, heard.last.ms + momentMs));
  // The first entry is only needed when he doesn't start at once.
  if (heard[1].ms == momentMs || heard[1].ms == 0) heard.removeAt(0);
  return heard;
}

/// The lips close before a p or a b can be heard: back over the hush.
int _closingBefore(int ms, List<Moment> moments) {
  final heard = min(ms ~/ momentMs, moments.length);
  bool isHush(int i) => i > 0 && moments[i - 1].voice < -25;
  var at = heard;
  // The first moments back may still hold the burst itself.
  while (at > 1 && heard - at < 3 && !isHush(at)) {
    at--;
  }
  if (!isHush(at)) return ms;
  while (heard - at < _longestClosing ~/ momentMs && isHush(at)) {
    at--;
  }
  return at * momentMs;
}

/// Null for a sign that changes nothing, such as the mark for a nasal vowel.
MouthSound? _soundOf(String sign) {
  for (final (signs, sound) in const [
    ('aɑ', MouthSound.a),
    ('ie', MouthSound.i),
    ('ɛ', MouthSound.e),
    ('oɔøœə', MouthSound.o),
    ('uyw', MouthSound.u),
    ('j', MouthSound.i),
    ('bmp', MouthSound.lips),
    ('fv', MouthSound.teeth),
    ('ʃʒ', MouthSound.hush),
    ('sz', MouthSound.hiss),
    ('tdnkɡɲŋ', MouthSound.tongue),
    ('l', MouthSound.l),
    ('ʁr', MouthSound.r),
  ]) {
    if (signs.contains(sign)) return sound;
  }
  return null;
}
