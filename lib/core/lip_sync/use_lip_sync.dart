import 'package:flutter/foundation.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../widgets/pompon/pompon_controller.dart';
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
    var now = Duration.zero;
    // How far the voice is ahead of our clock.
    var ahead = Duration.zero;

    final ticker = tickers.createTicker((elapsed) {
      now = elapsed;
      if (pompon.state != PomponState.speaking) return;
      final shape = track!.shapeAt(elapsed + ahead);
      pompon
        ..viseme = shape
        ..loudness = _openness(shape);
    });

    void follow() {
      final line = speaking.value;
      if (line == null) {
        ticker.stop();
        track = null;
        // He may be listening to the learner by now.
        if (pompon.state == PomponState.speaking) {
          pompon
            ..state = PomponState.idle
            ..loudness = 0;
        }
      } else if (track case final track?) {
        ahead = track.startOf(line.letter) - now;
      } else {
        track = MouthTrack(line.french, line.length);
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
double _openness(String viseme) => switch (viseme) {
  Visemes.idle => 0,
  Visemes.aei || Visemes.o => 0.8,
  _ => 0.4,
};
