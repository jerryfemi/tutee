import 'package:flutter/foundation.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../widgets/pompon/pompon_controller.dart';
import 'mouth_sound.dart';
import 'mouth_track.dart';
import 'spoken_line.dart';

/// Moves Pompon's mouth while a line is said, and rests it afterwards.
///
/// [speaking] is AudioService.speaking. It never holds the learner's own
/// recording, so he doesn't mouth along to that.
void useLipSync(
  PomponController pompon,
  ValueListenable<SpokenLine?> speaking,
) {
  final tickers = useSingleTickerProvider();

  useEffect(() {
    MouthTrack? track;
    Duration Function()? position;
    var now = Duration.zero;
    // How far a device voice is ahead of our clock.
    var ahead = Duration.zero;

    final ticker = tickers.createTicker((elapsed) {
      now = elapsed;
      if (pompon.state != PomponState.speaking) return;
      // A recording starts late on some devices, so his mouth follows what is
      // heard, not the time since it was asked for.
      final time = position?.call() ?? elapsed + ahead;
      final sound = track!.soundAt(time + AppMotion.mouthLead);
      pompon
        ..viseme = sound.viseme
        ..loudness = _openness(sound);
    });

    void follow() {
      final line = speaking.value;
      if (line == null) {
        ticker.stop();
        track = position = null;
        // He may be listening to the learner by now.
        if (pompon.state == PomponState.speaking) {
          pompon
            ..state = PomponState.idle
            ..loudness = 0;
        }
      } else if (track case final track?) {
        ahead = track.startOf(line.letter) - now;
      } else {
        track = switch (line.mouth) {
          final cues? => MouthTrack.heard(cues),
          null => MouthTrack.guessed(line.french, line.length),
        };
        position = line.position;
        now = ahead = Duration.zero;
        pompon.state = PomponState.speaking;
        ticker.start();
      }
    }

    speaking.addListener(follow);
    return () {
      speaking.removeListener(follow);
      ticker.dispose();
    };
  }, [pompon, speaking]);
}

/// The rings of his orb swell with the open sounds.
double _openness(MouthSound sound) => switch (sound) {
  MouthSound.pause => 0,
  MouthSound.a || MouthSound.o || MouthSound.e => 0.8,
  _ => 0.4,
};
