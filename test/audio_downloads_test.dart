import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/core/services/audio_downloads.dart';
import 'package:tutee/core/services/clip_version.dart';

/// Downloads A1 Unit 1's real recordings from a small server on this computer.
void main() {
  const unit = 'a1/u01';
  final source = Directory('assets/audio');
  final recordings = [
    for (final file in Directory('${source.path}/$unit').listSync())
      if (file.path.endsWith('.mp3')) file.uri.pathSegments.last,
  ];

  late HttpServer server;
  late Directory phone;
  late AudioDownloads downloads;
  late List<String> asked;

  /// Changes what the server answers. Null leaves it as it is.
  List<int>? Function(String name)? answer;

  setUp(() async {
    asked = [];
    answer = null;
    phone = await Directory.systemTemp.createTemp('tutee_audio');
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((request) async {
      final name = request.uri.pathSegments.last;
      asked.add(name);
      final file = File('${source.path}${request.uri.path}');
      final bytes = answer?.call(name);
      if (bytes == null && !file.existsSync()) {
        request.response.statusCode = HttpStatus.notFound;
      } else {
        request.response.add(bytes ?? file.readAsBytesSync());
      }
      await request.response.close();
    });
    downloads = AudioDownloads(
      from: Uri.parse('http://127.0.0.1:${server.port}/'),
      to: phone,
      patience: const Duration(seconds: 2),
    );
  });

  tearDown(() async {
    downloads.dispose();
    await server.close(force: true);
    await phone.delete(recursive: true);
  });

  Matcher stops({required bool offline}) => throwsA(
    isA<DownloadStopped>().having((e) => e.isOffline, 'isOffline', offline),
  );

  test('a unit arrives whole, and is not fetched again', () async {
    expect(await downloads.isReady(unit), isFalse);
    final missing = await downloads.missingBytes(unit);
    expect(missing, greaterThan(100000));

    final progress = await downloads.download(unit).toList();
    expect(progress.first, 0);
    expect(progress.last, 1);
    expect(progress, orderedEquals([...progress]..sort()));
    expect(progress.where((value) => value == 1), hasLength(1));

    expect(await downloads.isReady(unit), isTrue);
    expect(await downloads.missingBytes(unit), 0);
    for (final name in recordings) {
      expect(
        downloads.fileOf(unit, name).readAsBytesSync(),
        File('${source.path}/$unit/$name').readAsBytesSync(),
        reason: name,
      );
    }

    // Works offline from now on.
    asked.clear();
    await server.close(force: true);
    expect(await downloads.download(unit).toList(), [1]);
    expect(asked, isEmpty);
  });

  /// Puts a unit on the phone, then makes it as if [name] had since been
  /// recorded again: same size, other sound.
  Future<List<int>> recordAgain(String name) async {
    await downloads.download(unit).drain<void>();
    final bytes = File('${source.path}/$unit/$name').readAsBytesSync();
    final again = [...bytes]..last ^= 1;
    final list = File('${source.path}/$unit/mouths.json').readAsStringSync();
    final newList = utf8.encode(
      list.replaceFirst(clipVersion(bytes), clipVersion(again)),
    );
    answer = (asked) => asked == name
        ? again
        : asked == 'mouths.json'
        ? newList
        : null;
    asked.clear();
    return again;
  }

  test('only a recording that was recorded again is fetched', () async {
    final name = recordings.first;
    final again = await recordAgain(name);
    await downloads.update(unit);
    expect(asked, ['mouths.json', name]);
    expect(downloads.fileOf(unit, name).readAsBytesSync(), again);
    expect(await downloads.downloadedUnits(), [unit]);

    // Once is enough until the app starts again.
    asked.clear();
    await downloads.update(unit);
    expect(asked, isEmpty);
  });

  test('nothing new online, nothing fetched', () async {
    await downloads.download(unit).drain<void>();
    asked.clear();
    await downloads.update(unit);
    expect(asked, ['mouths.json']);
  });

  test('a list from before there were versions is no reason to fetch', () async {
    await downloads.download(unit).drain<void>();
    final list = downloads.fileOf(unit, 'mouths.json');
    list.writeAsStringSync(
      list.readAsStringSync().replaceAll(RegExp(r'"version":"[0-9a-f]+",'), ''),
    );
    asked.clear();
    await downloads.update(unit);
    expect(asked, ['mouths.json']);
    expect(list.readAsStringSync(), contains('"version"'));
  });

  test('without internet the unit keeps what it has', () async {
    await downloads.download(unit).drain<void>();
    await server.close(force: true);
    await expectLater(downloads.update(unit), stops(offline: true));
    expect(await downloads.isReady(unit), isTrue);
  });

  test('a unit that was never downloaded is left alone', () async {
    await downloads.update(unit);
    expect(asked, isEmpty);
    expect(await downloads.downloadedUnits(), isEmpty);
  });

  test('it carries on where it stopped', () async {
    final port = server.port;
    var seen = 0.0;
    await expectLater(
      downloads.download(unit).forEach((progress) async {
        seen = progress;
        if (progress > 0.3) await server.close(force: true);
      }),
      stops(offline: true),
    );
    expect(seen, inExclusiveRange(0.3, 1));
    expect(await downloads.isReady(unit), isFalse);
    final arrived = [
      for (final name in recordings)
        if (downloads.fileOf(unit, name).existsSync()) name,
    ];
    expect(arrived, isNotEmpty);

    asked.clear();
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, port);
    server.listen((request) async {
      asked.add(request.uri.pathSegments.last);
      request.response.add(
        File('${source.path}${request.uri.path}').readAsBytesSync(),
      );
      await request.response.close();
    });
    final progress = await downloads.download(unit).toList();
    expect(progress.first, greaterThan(0));
    expect(progress.last, 1);
    expect(asked.toSet().intersection(arrived.toSet()), isEmpty);
  });

  test('without internet it says so', () async {
    await server.close(force: true);
    await expectLater(
      downloads.download(unit).drain<void>(),
      stops(offline: true),
    );
    await expectLater(downloads.missingBytes(unit), stops(offline: true));
  });

  test('a unit that is not there is our mistake, not the internet', () async {
    await expectLater(
      downloads.download('c2/u01').drain<void>(),
      stops(offline: false),
    );
  });

  test('a damaged recording is never kept', () async {
    answer = (name) => name == recordings.first ? [1, 2, 3] : null;
    await expectLater(
      downloads.download(unit).drain<void>(),
      stops(offline: false),
    );
    expect(downloads.fileOf(unit, recordings.first).existsSync(), isFalse);
    expect(await downloads.isReady(unit), isFalse);
  });

  test('a list cannot write outside its folder', () async {
    answer = (_) => utf8.encode('{"../../evil.mp3": {"bytes": 1}}');
    await expectLater(
      downloads.download(unit).drain<void>(),
      stops(offline: false),
    );
    expect(phone.listSync(), isEmpty);
  });

  test("every A1 unit's list has all its recordings, with their size", () {
    for (final folder
        in Directory('${source.path}/a1').listSync().whereType<Directory>()) {
      final list = File('${folder.path}/mouths.json');
      if (!list.existsSync()) continue;
      final lines = jsonDecode(list.readAsStringSync()) as Map<String, dynamic>;
      expect(
        {for (final MapEntry(:key, :value) in lines.entries) key: value['bytes']},
        {
          for (final file in folder.listSync().whereType<File>())
            if (file.path.endsWith('.mp3'))
              file.uri.pathSegments.last: file.lengthSync(),
        },
        reason: folder.path,
      );
    }
  });
}
