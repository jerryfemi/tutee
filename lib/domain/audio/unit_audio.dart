import 'package:freezed_annotation/freezed_annotation.dart';

part 'unit_audio.freezed.dart';

/// Whether a unit's recordings are on the phone, and if not, why.
@freezed
sealed class UnitAudio with _$UnitAudio {
  const factory UnitAudio.ready() = AudioReady;

  /// On its way. [progress] goes from 0 to 1.
  const factory UnitAudio.preparing(double progress) = AudioPreparing;

  /// No internet. It tries again by itself.
  const factory UnitAudio.offline() = AudioOffline;

  /// The learner downloads only on Wi-Fi. The unit still needs [bytes].
  const factory UnitAudio.waitingForWifi(int bytes) = AudioWaitingForWifi;
}
