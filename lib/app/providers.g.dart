// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(contentRepository)
final contentRepositoryProvider = ContentRepositoryProvider._();

final class ContentRepositoryProvider
    extends
        $FunctionalProvider<
          ContentRepository,
          ContentRepository,
          ContentRepository
        >
    with $Provider<ContentRepository> {
  ContentRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'contentRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$contentRepositoryHash();

  @$internal
  @override
  $ProviderElement<ContentRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ContentRepository create(Ref ref) {
    return contentRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ContentRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ContentRepository>(value),
    );
  }
}

String _$contentRepositoryHash() => r'c1e429e7b0073614e39e2192ec1a9ad52147461e';

@ProviderFor(progressRepository)
final progressRepositoryProvider = ProgressRepositoryProvider._();

final class ProgressRepositoryProvider
    extends
        $FunctionalProvider<
          ProgressRepository,
          ProgressRepository,
          ProgressRepository
        >
    with $Provider<ProgressRepository> {
  ProgressRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'progressRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$progressRepositoryHash();

  @$internal
  @override
  $ProviderElement<ProgressRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ProgressRepository create(Ref ref) {
    return progressRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProgressRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProgressRepository>(value),
    );
  }
}

String _$progressRepositoryHash() =>
    r'7dc38f88d45bc160f5cd5fa1f95c6b66628e981c';

@ProviderFor(audioService)
final audioServiceProvider = AudioServiceProvider._();

final class AudioServiceProvider
    extends $FunctionalProvider<AudioService, AudioService, AudioService>
    with $Provider<AudioService> {
  AudioServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'audioServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$audioServiceHash();

  @$internal
  @override
  $ProviderElement<AudioService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AudioService create(Ref ref) {
    return audioService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AudioService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AudioService>(value),
    );
  }
}

String _$audioServiceHash() => r'48c52200e719db9f6005ed57002eac9787b41d91';

@ProviderFor(syllabus)
final syllabusProvider = SyllabusProvider._();

final class SyllabusProvider
    extends
        $FunctionalProvider<AsyncValue<Syllabus>, Syllabus, FutureOr<Syllabus>>
    with $FutureModifier<Syllabus>, $FutureProvider<Syllabus> {
  SyllabusProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syllabusProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syllabusHash();

  @$internal
  @override
  $FutureProviderElement<Syllabus> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Syllabus> create(Ref ref) {
    return syllabus(ref);
  }
}

String _$syllabusHash() => r'b71ed8927400a0209e64f424e8b078c8d316a4b5';

@ProviderFor(unit)
final unitProvider = UnitFamily._();

final class UnitProvider
    extends $FunctionalProvider<AsyncValue<Unit>, Unit, FutureOr<Unit>>
    with $FutureModifier<Unit>, $FutureProvider<Unit> {
  UnitProvider._({
    required UnitFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'unitProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$unitHash();

  @override
  String toString() {
    return r'unitProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Unit> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Unit> create(Ref ref) {
    final argument = this.argument as String;
    return unit(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is UnitProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$unitHash() => r'f6bce5786fee7d9157808c830ce3607bd42a0ea7';

final class UnitFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Unit>, String> {
  UnitFamily._()
    : super(
        retry: null,
        name: r'unitProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  UnitProvider call(String unitId) =>
      UnitProvider._(argument: unitId, from: this);

  @override
  String toString() => r'unitProvider';
}

@ProviderFor(ProgressNotifier)
final progressProvider = ProgressNotifierProvider._();

final class ProgressNotifierProvider
    extends $AsyncNotifierProvider<ProgressNotifier, UserProgress> {
  ProgressNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'progressProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$progressNotifierHash();

  @$internal
  @override
  ProgressNotifier create() => ProgressNotifier();
}

String _$progressNotifierHash() => r'66b36fc1d60280dcca3d494cd4de7fbd835f9be4';

abstract class _$ProgressNotifier extends $AsyncNotifier<UserProgress> {
  FutureOr<UserProgress> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<UserProgress>, UserProgress>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<UserProgress>, UserProgress>,
              AsyncValue<UserProgress>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
