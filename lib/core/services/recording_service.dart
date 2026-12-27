import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:record/record.dart';

import '../../app/theme.dart';

/// Records the learner so they can hear themselves back. Play the result with
/// AudioService.playRecording.
///
/// Nothing leaves the device, and each recording replaces the last one.
class RecordingService {
  RecordingService([AudioRecorder? recorder])
      : _recorder = recorder ?? AudioRecorder();

  final AudioRecorder _recorder;

  /// WAV is the one format that works on phones and in every browser.
  static const _config = RecordConfig(
    encoder: AudioEncoder.wav,
    sampleRate: 16000, // plenty for speech
    numChannels: 1,
  );

  /// Asks to use the mic, or says what the learner answered before. False when
  /// there is no mic.
  Future<bool> askForMic() async {
    try {
      return await _recorder.hasPermission();
    } catch (e) {
      debugPrint('Could not ask for the mic: $e');
      return false;
    }
  }

  /// Starts recording, asking for the mic the first time. False when there is
  /// no mic or the learner said no: offer to skip the drill.
  Future<bool> start() async {
    try {
      if (!await _recorder.hasPermission()) return false;
      // Browsers keep it in memory and ignore the path.
      final path =
          kIsWeb ? '' : '${Directory.systemTemp.path}/tutee_recording.wav';
      await _recorder.start(_config, path: path);
      return true;
    } catch (e) {
      debugPrint('Could not record: $e');
      return false;
    }
  }

  /// How loud the learner is while recording, from 0 to 1.
  Stream<double> get loudness => _recorder
      .onAmplitudeChanged(AppMotion.soundLevel)
      .map((a) => loudnessOf(a.current));

  /// Quieter than [_silence] decibels is room noise; 0 is as loud as it gets.
  @visibleForTesting
  static double loudnessOf(double decibels) => decibels.isNaN
      ? 0
      : (1 - decibels / _silence).clamp(0.0, 1.0);
  static const _silence = -50.0;

  /// Stops, and says where the recording is. Null when there isn't one.
  Future<String?> stop() async {
    try {
      return await _recorder.stop();
    } catch (e) {
      debugPrint('Could not finish the recording: $e');
      return null;
    }
  }

  Future<void> dispose() => _recorder.dispose();
}
