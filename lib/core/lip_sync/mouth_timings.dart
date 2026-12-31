import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart' show AssetBundle, rootBundle;

import 'mouth_sound.dart';

/// A sound, and when it starts in a recording.
typedef MouthCue = ({MouthSound sound, Duration at});

/// When each sound is heard in Pompon's recordings. Every folder of recordings
/// has a [fileName], made by tool/voice/time_mouths.dart.
class MouthTimings {
  MouthTimings({AssetBundle? bundle, this.downloaded})
    : _bundle = bundle ?? rootBundle;

  static const fileName = 'mouths.json';

  final AssetBundle _bundle;

  /// Finds a file that was downloaded. Null for one that came with the app.
  final Future<File?> Function(String asset)? downloaded;
  final Map<String, Future<Map<String, dynamic>>> _folders = {};

  /// Null when the recording at [asset] hasn't been timed.
  Future<List<MouthCue>?> of(String asset) async {
    final slash = asset.lastIndexOf('/') + 1;
    final folder = asset.substring(0, slash);
    final lines = await (_folders[folder] ??= _load('$folder$fileName'));
    return switch (lines[asset.substring(slash)]) {
      {'sounds': final List<dynamic> sounds} => [
        for (final [name as String, ms as int] in sounds)
          (
            sound: MouthSound.values.byName(name),
            at: Duration(milliseconds: ms),
          ),
      ],
      _ => null,
    };
  }

  /// His mouth can do without: then the spelling is used.
  Future<Map<String, dynamic>> _load(String path) async {
    try {
      final file = await downloaded?.call(path);
      final json = file == null
          ? await _bundle.loadString(path, cache: false)
          : await file.readAsString();
      return jsonDecode(json) as Map<String, dynamic>;
    } catch (_) {
      return const {};
    }
  }
}
