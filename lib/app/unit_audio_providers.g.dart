// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unit_audio_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Units the learner downloads on mobile data although they chose Wi-Fi only.
/// Forgotten when the app closes.

@ProviderFor(MobileDataOnce)
final mobileDataOnceProvider = MobileDataOnceFamily._();

/// Units the learner downloads on mobile data although they chose Wi-Fi only.
/// Forgotten when the app closes.
final class MobileDataOnceProvider
    extends $NotifierProvider<MobileDataOnce, bool> {
  /// Units the learner downloads on mobile data although they chose Wi-Fi only.
  /// Forgotten when the app closes.
  MobileDataOnceProvider._({
    required MobileDataOnceFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'mobileDataOnceProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$mobileDataOnceHash();

  @override
  String toString() {
    return r'mobileDataOnceProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  MobileDataOnce create() => MobileDataOnce();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is MobileDataOnceProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$mobileDataOnceHash() => r'a0a05254126822fff971df3768a501f81aff2904';

/// Units the learner downloads on mobile data although they chose Wi-Fi only.
/// Forgotten when the app closes.

final class MobileDataOnceFamily extends $Family
    with $ClassFamilyOverride<MobileDataOnce, bool, bool, bool, String> {
  MobileDataOnceFamily._()
    : super(
        retry: null,
        name: r'mobileDataOnceProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Units the learner downloads on mobile data although they chose Wi-Fi only.
  /// Forgotten when the app closes.

  MobileDataOnceProvider call(String unitId) =>
      MobileDataOnceProvider._(argument: unitId, from: this);

  @override
  String toString() => r'mobileDataOnceProvider';
}

/// Units the learner downloads on mobile data although they chose Wi-Fi only.
/// Forgotten when the app closes.

abstract class _$MobileDataOnce extends $Notifier<bool> {
  late final _$args = ref.$arg as String;
  String get unitId => _$args;

  bool build(String unitId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// Whether downloads wait for Wi-Fi.

@ProviderFor(wifiOnly)
final wifiOnlyProvider = WifiOnlyProvider._();

/// Whether downloads wait for Wi-Fi.

final class WifiOnlyProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, FutureOr<bool>>
    with $FutureModifier<bool>, $FutureProvider<bool> {
  /// Whether downloads wait for Wi-Fi.
  WifiOnlyProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'wifiOnlyProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$wifiOnlyHash();

  @$internal
  @override
  $FutureProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<bool> create(Ref ref) {
    return wifiOnly(ref);
  }
}

String _$wifiOnlyHash() => r'3b746599899a4415e6922ce851d3ed1eedfe9b47';

/// The folders of every recording a unit plays that doesn't come with the app.
/// Its own, and those of earlier units, whose lines aren't recorded twice.

@ProviderFor(audioFolders)
final audioFoldersProvider = AudioFoldersFamily._();

/// The folders of every recording a unit plays that doesn't come with the app.
/// Its own, and those of earlier units, whose lines aren't recorded twice.

final class AudioFoldersProvider
    extends
        $FunctionalProvider<
          AsyncValue<Set<String>>,
          Set<String>,
          FutureOr<Set<String>>
        >
    with $FutureModifier<Set<String>>, $FutureProvider<Set<String>> {
  /// The folders of every recording a unit plays that doesn't come with the app.
  /// Its own, and those of earlier units, whose lines aren't recorded twice.
  AudioFoldersProvider._({
    required AudioFoldersFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'audioFoldersProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$audioFoldersHash();

  @override
  String toString() {
    return r'audioFoldersProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Set<String>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Set<String>> create(Ref ref) {
    final argument = this.argument as String;
    return audioFolders(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AudioFoldersProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$audioFoldersHash() => r'26028fd71dde0ff7c24aa10c3e327495770cce45';

/// The folders of every recording a unit plays that doesn't come with the app.
/// Its own, and those of earlier units, whose lines aren't recorded twice.

final class AudioFoldersFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Set<String>>, String> {
  AudioFoldersFamily._()
    : super(
        retry: null,
        name: r'audioFoldersProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The folders of every recording a unit plays that doesn't come with the app.
  /// Its own, and those of earlier units, whose lines aren't recorded twice.

  AudioFoldersProvider call(String unitId) =>
      AudioFoldersProvider._(argument: unitId, from: this);

  @override
  String toString() => r'audioFoldersProvider';
}

/// Brings a unit's recordings to the phone if they aren't there, and says how
/// that goes. It starts again by itself when the connection or the setting
/// changes, and carries on where it was.
///
/// An error means that something is wrong on our side, or the phone is full.

@ProviderFor(unitAudio)
final unitAudioProvider = UnitAudioFamily._();

/// Brings a unit's recordings to the phone if they aren't there, and says how
/// that goes. It starts again by itself when the connection or the setting
/// changes, and carries on where it was.
///
/// An error means that something is wrong on our side, or the phone is full.

final class UnitAudioProvider
    extends
        $FunctionalProvider<AsyncValue<UnitAudio>, UnitAudio, Stream<UnitAudio>>
    with $FutureModifier<UnitAudio>, $StreamProvider<UnitAudio> {
  /// Brings a unit's recordings to the phone if they aren't there, and says how
  /// that goes. It starts again by itself when the connection or the setting
  /// changes, and carries on where it was.
  ///
  /// An error means that something is wrong on our side, or the phone is full.
  UnitAudioProvider._({
    required UnitAudioFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'unitAudioProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$unitAudioHash();

  @override
  String toString() {
    return r'unitAudioProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<UnitAudio> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<UnitAudio> create(Ref ref) {
    final argument = this.argument as String;
    return unitAudio(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is UnitAudioProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$unitAudioHash() => r'86ca0a4c16ba1a30853beb50693725ba7009301d';

/// Brings a unit's recordings to the phone if they aren't there, and says how
/// that goes. It starts again by itself when the connection or the setting
/// changes, and carries on where it was.
///
/// An error means that something is wrong on our side, or the phone is full.

final class UnitAudioFamily extends $Family
    with $FunctionalFamilyOverride<Stream<UnitAudio>, String> {
  UnitAudioFamily._()
    : super(
        retry: null,
        name: r'unitAudioProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Brings a unit's recordings to the phone if they aren't there, and says how
  /// that goes. It starts again by itself when the connection or the setting
  /// changes, and carries on where it was.
  ///
  /// An error means that something is wrong on our side, or the phone is full.

  UnitAudioProvider call(String unitId) =>
      UnitAudioProvider._(argument: unitId, from: this);

  @override
  String toString() => r'unitAudioProvider';
}

/// Gets the next units ready while the learner is still in an earlier one, one
/// after the other.

@ProviderFor(audioAhead)
final audioAheadProvider = AudioAheadProvider._();

/// Gets the next units ready while the learner is still in an earlier one, one
/// after the other.

final class AudioAheadProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  /// Gets the next units ready while the learner is still in an earlier one, one
  /// after the other.
  AudioAheadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'audioAheadProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$audioAheadHash();

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    return audioAhead(ref);
  }
}

String _$audioAheadHash() => r'daaf150724ea52c414856efc4d7cbab92f52b76c';

/// Brings the recordings that were corrected or added since a unit was
/// downloaded. Each unit is looked at once each time the app runs. The learner
/// sees nothing of it: whatever goes wrong, the old recordings still play.

@ProviderFor(audioUpdates)
final audioUpdatesProvider = AudioUpdatesProvider._();

/// Brings the recordings that were corrected or added since a unit was
/// downloaded. Each unit is looked at once each time the app runs. The learner
/// sees nothing of it: whatever goes wrong, the old recordings still play.

final class AudioUpdatesProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  /// Brings the recordings that were corrected or added since a unit was
  /// downloaded. Each unit is looked at once each time the app runs. The learner
  /// sees nothing of it: whatever goes wrong, the old recordings still play.
  AudioUpdatesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'audioUpdatesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$audioUpdatesHash();

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    return audioUpdates(ref);
  }
}

String _$audioUpdatesHash() => r'1d76b651aa62a75a4487450c3d290260b568824c';

/// Whether the learner has anything to download, now or later. Until a level
/// after A1 is recorded there is nothing, and Settings leaves the switch out.

@ProviderFor(hasDownloads)
final hasDownloadsProvider = HasDownloadsProvider._();

/// Whether the learner has anything to download, now or later. Until a level
/// after A1 is recorded there is nothing, and Settings leaves the switch out.

final class HasDownloadsProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, FutureOr<bool>>
    with $FutureModifier<bool>, $FutureProvider<bool> {
  /// Whether the learner has anything to download, now or later. Until a level
  /// after A1 is recorded there is nothing, and Settings leaves the switch out.
  HasDownloadsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hasDownloadsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hasDownloadsHash();

  @$internal
  @override
  $FutureProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<bool> create(Ref ref) {
    return hasDownloads(ref);
  }
}

String _$hasDownloadsHash() => r'ed492bca62111fa88ac07e46320ddce0cc5e5aaa';
