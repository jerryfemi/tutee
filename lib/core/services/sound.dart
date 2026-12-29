import 'package:freezed_annotation/freezed_annotation.dart';

part 'sound.freezed.dart';

/// Something a play button plays. Two equal ones are the same sound, so every
/// button for it can show that it is playing.
@freezed
sealed class Sound with _$Sound {
  /// Pompon saying [french]: his recording in [asset], or else the device's
  /// French voice. [slow] is for hearing each sound.
  const factory Sound.french(
    String french, {
    String? asset,
    @Default(false) bool slow,
  }) = FrenchSound;

  /// The learner, from what RecordingService.stop returned: a file, or a blob
  /// URL in a browser.
  const factory Sound.recording(String path) = RecordedSound;
}
