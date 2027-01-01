import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../core/services/audio_downloads.dart';
import '../core/services/connection_service.dart';
import '../domain/audio/audio_place.dart';
import '../domain/audio/unit_audio.dart';
import '../features/lesson/lines_played.dart';
import 'audio_files_providers.dart';
import 'course_providers.dart';
import 'providers.dart';

part 'unit_audio_providers.g.dart';

/// How long to wait before trying again without internet. The phone often says
/// when it is back, but not when a weak signal starts to work.
const _tryAgainAfter = Duration(seconds: 10);

/// How many units are kept ready after the one the learner is in.
const _unitsAhead = 2;

/// Units the learner downloads on mobile data although they chose Wi-Fi only.
/// Forgotten when the app closes.
@Riverpod(keepAlive: true)
class MobileDataOnce extends _$MobileDataOnce {
  @override
  bool build(String unitId) => false;

  void allow() => state = true;
}

/// Whether downloads wait for Wi-Fi.
@riverpod
Future<bool> wifiOnly(Ref ref) =>
    ref.watch(progressProvider.selectAsync((p) => p.settings.wifiOnly));

/// The folders of every recording a unit plays that doesn't come with the app.
/// Its own, and those of earlier units, whose lines aren't recorded twice.
@riverpod
Future<Set<String>> audioFolders(Ref ref, String unitId) async {
  final loading = ref.watch(unitProvider(unitId).future);
  final recordings = await ref.watch(recordingsProvider.future);
  final unit = await loading;
  return {
    AudioPlace.folderOf(unitId),
    for (final (french, audio) in linesPlayedIn(unit))
      if (audio ?? recordings[french] case final path?)
        AudioPlace.of(path).folder,
  }.where((folder) => !AudioPlace.isInApp(folder)).toSet();
}

/// Brings a unit's recordings to the phone if they aren't there, and says how
/// that goes. It starts again by itself when the connection or the setting
/// changes, and carries on where it was.
///
/// An error means that something is wrong on our side, or the phone is full.
@Riverpod(keepAlive: true)
Stream<UnitAudio> unitAudio(Ref ref, String unitId) async* {
  if (kIsWeb || AudioPlace.isInApp(AudioPlace.folderOf(unitId))) {
    yield const UnitAudio.ready();
    return;
  }

  // All watched before waiting, so none is let go of in between.
  final connecting = ref.watch(connectionProvider.future);
  final choosing = ref.watch(wifiOnlyProvider.future);
  final once = ref.watch(mobileDataOnceProvider(unitId));
  final finding = ref.watch(audioFoldersProvider(unitId).future);
  final downloads = await ref.watch(audioDownloadsProvider.future);
  final missing = [
    for (final folder in await finding)
      if (!await downloads.isReady(folder)) folder,
  ];
  if (missing.isEmpty) {
    yield const UnitAudio.ready();
    return;
  }

  final onMobileData = await connecting == Connection.mobileData;
  final waits = onMobileData && await choosing && !once;
  try {
    if (waits) {
      var bytes = 0;
      for (final folder in missing) {
        bytes += await downloads.missingBytes(folder);
      }
      yield UnitAudio.waitingForWifi(bytes);
      return;
    }
    for (final (done, folder) in missing.indexed) {
      await for (final progress in downloads.download(folder)) {
        final all = (done + progress) / missing.length;
        if (all < 1) yield UnitAudio.preparing(all);
      }
    }
    yield const UnitAudio.ready();
  } on DownloadStopped catch (e) {
    debugPrint('$unitId: $e');
    if (!e.isOffline) rethrow;
    if (!ref.mounted) return;
    final again = Timer(_tryAgainAfter, ref.invalidateSelf);
    ref.onDispose(again.cancel);
    yield const UnitAudio.offline();
  }
}

/// Gets the next units ready while the learner is still in an earlier one, one
/// after the other.
@Riverpod(keepAlive: true)
Future<void> audioAhead(Ref ref) async {
  final writing = ref.watch(writtenUnitsProvider.future);
  final next = await ref.watch(nextLessonProvider.future);
  if (next == null) return;

  final units = await writing;
  final here = units.indexWhere((unit) => unit.id == next.unit.id);
  for (final unit in units.skip(here).take(_unitsAhead + 1)) {
    final audio = ref.watch(unitAudioProvider(unit.id)).value;
    if (audio != const UnitAudio.ready()) return; // comes back here when it is
  }
}

/// Brings the recordings that were corrected or added since a unit was
/// downloaded. Each unit is looked at once each time the app runs. The learner
/// sees nothing of it: whatever goes wrong, the old recordings still play.
@Riverpod(keepAlive: true)
Future<void> audioUpdates(Ref ref) async {
  if (kIsWeb) return;
  try {
    final downloads = await ref.watch(audioDownloadsProvider.future);
    final units = await downloads.downloadedUnits();
    if (units.isEmpty) return;

    final connection = await ref.watch(connectionProvider.future);
    if (connection == Connection.none) return;
    if (connection == Connection.mobileData &&
        await ref.watch(wifiOnlyProvider.future)) {
      return;
    }
    for (final unit in units) {
      try {
        await downloads.update(unit);
      } on DownloadStopped catch (e) {
        debugPrint('$unit: $e');
        if (e.isOffline) return;
      }
    }
  } catch (e) {
    debugPrint('Recordings not updated: $e');
  }
}

/// Whether the learner has anything to download, now or later. Until a level
/// after A1 is recorded there is nothing, and Settings leaves the switch out.
@riverpod
Future<bool> hasDownloads(Ref ref) async {
  if (kIsWeb) return false;
  final syllabus = await ref.watch(syllabusProvider.future);
  return syllabus.levels
      .expand((level) => level.units)
      .where((unit) => unit.isAvailable)
      .any((unit) => !AudioPlace.isInApp(AudioPlace.folderOf(unit.id)));
}
