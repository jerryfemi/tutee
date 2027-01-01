import 'package:freezed_annotation/freezed_annotation.dart';

import 'mouth_timings.dart';

part 'spoken_line.freezed.dart';

/// A French line that is being said out loud right now.
@freezed
abstract class SpokenLine with _$SpokenLine {
  const factory SpokenLine({
    required String french,

    /// How long the recording takes.
    required Duration length,

    /// When each sound is heard. Only for a recording that has been timed.
    List<MouthCue>? mouth,

    /// How far the recording has played. Without it, his mouth goes by the
    /// clock.
    Duration Function()? position,
  }) = _SpokenLine;
}
