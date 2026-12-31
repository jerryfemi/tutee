import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Names that Windows keeps for itself, whatever comes after the dot.
final _reserved = RegExp(
  r'^(con|prn|aux|nul|com[0-9]|lpt[0-9])(\..*)?$',
  caseSensitive: false,
);

/// Characters that Windows allows in no name, and endings it drops.
final _refused = RegExp(r'[<>:"|?*\\\x00-\x1f]|[. ]$');

bool _worksOnWindows(String path) => path
    .split('/')
    .every((name) => !_reserved.hasMatch(name) && !_refused.hasMatch(name));

void main() {
  // One such name, "nul.mp3", kept the whole iPhone app from being installed
  // from a Windows computer. "aux" is a French word too.
  test('every asset has a name that Windows accepts', () {
    final files = [
      for (final file in Directory('assets').listSync(recursive: true))
        if (file is File) file.path.replaceAll(r'\', '/'),
    ];
    expect(files, isNotEmpty);
    expect(files.where((path) => !_worksOnWindows(path)), isEmpty);
  });

  test('no lesson asks for a recording that Windows refuses', () {
    final audio = RegExp('"(assets/audio/[^"]+)"');
    final paths = {
      for (final file in Directory('assets/content').listSync(recursive: true))
        if (file is File)
          for (final match in audio.allMatches(file.readAsStringSync()))
            match[1]!,
    };
    expect(paths, isNotEmpty);
    expect(paths.where((path) => !_worksOnWindows(path)), isEmpty);
  });

  test('knows which names Windows refuses', () {
    for (final name in ['nul.mp3', 'AUX.mp3', 'con', 'com1.png', 'a?.mp3']) {
      expect(_worksOnWindows('assets/$name'), isFalse, reason: name);
    }
    for (final name in ['nul_.mp3', 'nulle.mp3', 'conte.mp3', 'com.mp3']) {
      expect(_worksOnWindows('assets/$name'), isTrue, reason: name);
    }
  });
}
