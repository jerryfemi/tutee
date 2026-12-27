import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../../core/services/recording_service.dart';

enum RecorderStatus {
  ready,

  /// Waiting for the mic, or for the learner to allow it.
  starting,
  recording,

  /// No mic, or the learner said no. They can try again.
  failed,
}

/// One recording of the learner.
typedef Take = ({String path, int seconds});

/// What [useRecorder] gives. [toggle] starts and stops, [clear] forgets the
/// take to record a new one.
typedef Recorder = ({
  RecorderStatus status,
  Take? take,
  VoidCallback toggle,
  VoidCallback clear,
});

/// Stops by itself after this long, in case the learner forgets.
const longestTake = Duration(seconds: 20);

/// Records one take at a time. Also stops when the learner leaves the app, so
/// the mic is never on behind their back.
Recorder useRecorder(RecordingService service) {
  final context = useContext();
  final status = useState(RecorderStatus.ready);
  final take = useState<Take?>(null);
  final timer = useMemoized(Stopwatch.new);

  Future<void> start() async {
    status.value = RecorderStatus.starting;
    final started = await service.start();
    if (!context.mounted) return;
    timer
      ..reset()
      ..start();
    status.value = started ? RecorderStatus.recording : RecorderStatus.failed;
  }

  Future<void> stop() async {
    if (status.value != RecorderStatus.recording) return;
    status.value = RecorderStatus.starting; // no second tap meanwhile
    final path = await service.stop();
    if (!context.mounted) return;
    final seconds = (timer.elapsedMilliseconds / 1000).round();
    take.value = path == null
        ? null
        : (path: path, seconds: seconds < 1 ? 1 : seconds);
    status.value = path == null ? RecorderStatus.failed : RecorderStatus.ready;
  }

  useEffect(() {
    if (status.value != RecorderStatus.recording) return null;
    return Timer(longestTake, stop).cancel;
  }, [status.value]);

  useOnAppLifecycleStateChange((_, now) {
    if (now == AppLifecycleState.hidden) stop();
  });

  return (
    status: status.value,
    take: take.value,
    toggle: status.value == RecorderStatus.recording ? stop : start,
    clear: () => take.value = null,
  );
}
