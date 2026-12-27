import 'package:flutter_test/flutter_test.dart';
import 'package:record/record.dart';
import 'package:tutee/core/services/recording_service.dart';

/// Only what RecordingService calls. No mic is touched.
class _FakeRecorder extends Fake implements AudioRecorder {
  _FakeRecorder({this.allowed = true, this.broken = false});

  final bool allowed;
  final bool broken;
  String? path;

  @override
  Future<bool> hasPermission({bool request = true}) async => allowed;

  @override
  Future<void> start(RecordConfig config, {required String path}) async {
    if (broken) throw Exception('no mic');
    this.path = path;
  }

  @override
  Future<String?> stop() async => path;
}

void main() {
  test('records and says where the recording is', () async {
    final service = RecordingService(_FakeRecorder());
    expect(await service.start(), isTrue);
    expect(await service.stop(), endsWith('.wav'));
  });

  test('loudness goes from room noise to as loud as it gets', () {
    expect(RecordingService.loudnessOf(-160), 0);
    expect(RecordingService.loudnessOf(-25), 0.5);
    expect(RecordingService.loudnessOf(0), 1);
    expect(RecordingService.loudnessOf(double.nan), 0);
  });

  test('no permission or no mic means false, never a crash', () async {
    expect(await RecordingService(_FakeRecorder(allowed: false)).start(),
        isFalse);
    expect(
        await RecordingService(_FakeRecorder(broken: true)).start(), isFalse);
  });
}
