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

String _$unitAudioHash() => r'2179b577830dbf87f1741f6b20ec17b86683e03e';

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
