import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:record/record.dart';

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
