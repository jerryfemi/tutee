import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../core/services/audio_downloads.dart';
import '../core/services/connection_service.dart';
import '../domain/audio/audio_place.dart';

part 'audio_files_providers.g.dart';

/// Where the recordings are online, and the only place that says so. For now
/// that is the web version on GitHub, which is free. They must move before the
/// app charges money (step 6.6 in docs/PLAN.md).
const _audioSource = String.fromEnvironment(
  'AUDIO_SOURCE',
  defaultValue: 'https://jerryfemi.github.io/tutee/assets/assets/audio/',
);

/// The recordings that were downloaded. In a folder that the phone keeps until
/// the app is deleted.
@Riverpod(keepAlive: true)
Future<AudioDownloads> audioDownloads(Ref ref) async {
  final folder = await getApplicationSupportDirectory();
  final downloads = AudioDownloads(
    from: Uri.parse(_audioSource),
    to: Directory('${folder.path}/audio'),
  );
  ref.onDispose(downloads.dispose);
  return downloads;
}

@Riverpod(keepAlive: true)
ConnectionService connectionService(Ref ref) => ConnectionService();

@Riverpod(keepAlive: true)
Stream<Connection> connection(Ref ref) =>
    ref.watch(connectionServiceProvider).watch();

/// The file of a recording that didn't come with the app. Null when it did,
/// and in a browser, which gets everything from the website.
typedef FindDownloaded = Future<File?> Function(String asset);

@Riverpod(keepAlive: true)
FindDownloaded findDownloaded(Ref ref) => (asset) async {
  final (:folder, :name) = AudioPlace.of(asset);
  if (kIsWeb || AudioPlace.isInApp(folder)) return null;
  final downloads = await ref.read(audioDownloadsProvider.future);
  return downloads.fileOf(folder, name);
};
