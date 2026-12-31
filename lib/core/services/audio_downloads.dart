import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import '../lip_sync/mouth_timings.dart';

/// Why a download stopped. What it already has stays, so the next try carries
/// on from there.
class DownloadStopped implements Exception {
  const DownloadStopped(this.cause);

  /// For the console, never for the learner.
  final Object cause;

  /// The internet is gone or broke off, so waiting may help. Otherwise a file
  /// is wrong or the phone is full.
  bool get isOffline =>
      cause is SocketException ||
      cause is HttpException ||
      cause is TimeoutException;

  @override
  String toString() => 'DownloadStopped($cause)';
}

/// Brings a unit's recordings to the phone and keeps them there. A unit is
/// named by its folder, such as `a2/u01`.
///
/// The unit's `mouths.json` lists every recording and its size. It is saved
/// last, so a folder that has one is complete.
///
/// For phones only: the web version plays its recordings from its own address.
class AudioDownloads {
  AudioDownloads({
    required this.from,
    required this.to,
    HttpClient? client,
    this.patience = const Duration(seconds: 20),
  }) : _client = client ?? HttpClient() {
    _client.connectionTimeout = patience;
  }

  /// Where the unit folders are online. Ends with a slash.
  final Uri from;

  /// Where they go on the phone.
  final Directory to;

  /// How long the internet may be silent before the download stops.
  final Duration patience;

  final HttpClient _client;

  static const _atOnce = 4;
  int _parts = 0;
  static final _recordingName = RegExp(r'^[a-z0-9_]+\.mp3$');

  File fileOf(String unit, String name) => File('${to.path}/$unit/$name');

  Future<bool> isReady(String unit) =>
      fileOf(unit, MouthTimings.fileName).exists();

  /// How much a unit still has to download, in bytes.
  Future<int> missingBytes(String unit) async {
    if (await isReady(unit)) return 0;
    try {
      final (:sizes, list: _) = await _listOf(unit);
      var missing = 0;
      for (final MapEntry(key: name, value: size) in sizes.entries) {
        if (!await _has(unit, name, size)) missing += size;
      }
      return missing;
    } catch (e) {
      throw DownloadStopped(e);
    }
  }

  /// Gets what is missing, and says how much is there, from 0 to 1. At 1 the
  /// unit is ready. Fails with [DownloadStopped].
  Stream<double> download(String unit) async* {
    if (await isReady(unit)) {
      yield 1;
      return;
    }
    try {
      final (:sizes, :list) = await _listOf(unit);
      final total = sizes.values.fold(0, (sum, size) => sum + size);
      final missing = <String>[];
      var have = 0;
      for (final MapEntry(key: name, value: size) in sizes.entries) {
        await _has(unit, name, size) ? have += size : missing.add(name);
      }
      // Not 1 before the list is saved.
      double progress() => total == 0 ? 0 : math.min(have / total, 0.99);
      yield progress();

      for (var i = 0; i < missing.length; i += _atOnce) {
        final next = missing.skip(i).take(_atOnce);
        await Future.wait([
          for (final name in next) _bring(unit, name, sizes[name]!),
        ]);
        have += next.fold(0, (sum, name) => sum + sizes[name]!);
        yield progress();
      }
      await _save(unit, MouthTimings.fileName, list);
    } catch (e) {
      throw DownloadStopped(e);
    }
    yield 1;
  }

  /// Forgets a unit, so it can be downloaded again.
  Future<void> delete(String unit) async {
    final folder = Directory('${to.path}/$unit');
    if (await folder.exists()) await folder.delete(recursive: true);
  }

  void dispose() => _client.close(force: true);

  Future<bool> _has(String unit, String name, int size) async {
    final file = fileOf(unit, name);
    return await file.exists() && await file.length() == size;
  }

  Future<({List<int> list, Map<String, int> sizes})> _listOf(
    String unit,
  ) async {
    final list = await _get(unit, MouthTimings.fileName);
    final lines = jsonDecode(utf8.decode(list)) as Map<String, dynamic>;
    final sizes = <String, int>{};
    for (final MapEntry(key: name, value: line) in lines.entries) {
      // Becomes a file name on the phone, so nothing else may get through.
      if (!_recordingName.hasMatch(name)) throw FormatException('Name: $name');
      sizes[name] = (line as Map<String, dynamic>)['bytes'] as int;
    }
    return (list: list, sizes: sizes);
  }

  Future<void> _bring(String unit, String name, int size) async {
    final bytes = await _get(unit, name);
    if (bytes.length != size) {
      throw FormatException('$name is ${bytes.length} bytes, not $size');
    }
    await _save(unit, name, bytes);
  }

  /// Under another name first, so a half-written file never looks finished.
  Future<void> _save(String unit, String name, List<int> bytes) async {
    final file = fileOf(unit, name);
    await file.parent.create(recursive: true);
    // Its own name each time, in case an earlier try is still finishing.
    final part = File('${file.path}.${_parts++}.part');
    await part.writeAsBytes(bytes, flush: true);
    await part.rename(file.path);
  }

  Future<List<int>> _get(String unit, String name) async {
    final url = from.resolve('$unit/$name');
    final request = await _client.getUrl(url).timeout(patience);
    final response = await request.close().timeout(patience);
    if (response.statusCode != HttpStatus.ok) {
      await response.drain<void>();
      throw FormatException('Status ${response.statusCode}: $url');
    }
    final bytes = BytesBuilder(copy: false);
    await for (final part in response.timeout(patience)) {
      bytes.add(part);
    }
    return bytes.takeBytes();
  }
}
