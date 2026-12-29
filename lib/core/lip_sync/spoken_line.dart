import 'package:freezed_annotation/freezed_annotation.dart';

import 'mouth_timings.dart';

part 'spoken_line.freezed.dart';

/// A French line that is being said out loud right now.
@freezed
abstract class SpokenLine with _$SpokenLine {
  const factory SpokenLine({
    required String french,

    /// How long it takes: known for a recording, a guess for a device voice.
    required Duration length,

    /// Where the word being said begins in [french]. Some voices tell us.
    @Default(0) int letter,

    /// When each sound is heard. Only for a recording that has been timed.
    List<MouthCue>? mouth,

    /// How far the recording has played. Null for a device voice.
    Duration Function()? position,
  }) = _SpokenLine;
}
