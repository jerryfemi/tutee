import 'package:freezed_annotation/freezed_annotation.dart';

import 'reminders.dart';

part 'learner_settings.freezed.dart';
part 'learner_settings.g.dart';

/// How fast Pompon speaks, next to his usual pace.
enum SpeakingSpeed {
  slow(0.75),
  normal(1),
  /// Saved as `natural`, its first name, so nobody loses their choice.
  @JsonValue('natural')
  fast(1.25);

  const SpeakingSpeed(this.pace);

  final double pace;
}

/// What the learner changed in Settings.
@freezed
abstract class LearnerSettings with _$LearnerSettings {
  const factory LearnerSettings({
    @Default(SpeakingSpeed.normal) SpeakingSpeed speed,

    /// The English under Pompon's French lines.
    @Default(true) bool showEnglish,
    @Default(Reminders()) Reminders reminders,

    /// New lessons download only on Wi-Fi.
    @Default(false) bool wifiOnly,
  }) = _LearnerSettings;

  factory LearnerSettings.fromJson(Map<String, dynamic> json) =>
      _$LearnerSettingsFromJson(json);
}
