import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/repositories/content_repository.dart';

/// Fails the first time, then has an empty course.
class _FlakyBundle extends CachingAssetBundle {
  int loads = 0;

  @override
  Future<ByteData> load(String key) async {
    loads++;
    if (loads == 1) throw PlatformException(code: 'broken');
    return ByteData.sublistView(Uint8List.fromList('{"levels":[]}'.codeUnits));
  }
}

void main() {
  test('a failed load can be tried again, and a good one is kept', () async {
    final bundle = _FlakyBundle();
    final content = ContentRepository(bundle: bundle);
    await expectLater(content.loadSyllabus(), throwsA(isA<PlatformException>()));
    expect((await content.loadSyllabus()).levels, isEmpty);
    await content.loadSyllabus();
    expect(bundle.loads, 2);
  });
}
