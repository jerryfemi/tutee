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

String _$audioServiceHash() => r'd173518eb5d29c7e35caeed2257fbc7bac399e3d';

/// Lives only while a speaking drill is open, so the mic is let go after.

@ProviderFor(recordingService)
final recordingServiceProvider = RecordingServiceProvider._();

/// Lives only while a speaking drill is open, so the mic is let go after.

final class RecordingServiceProvider
    extends
        $FunctionalProvider<
          RecordingService,
          RecordingService,
          RecordingService
        >
    with $Provider<RecordingService> {
  /// Lives only while a speaking drill is open, so the mic is let go after.
  RecordingServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recordingServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recordingServiceHash();

  @$internal
  @override
  $ProviderElement<RecordingService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RecordingService create(Ref ref) {
    return recordingService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RecordingService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RecordingService>(value),
    );
  }
}

String _$recordingServiceHash() => r'4c4a33d38ae73d75d0876ac384d0d87bd0f7ed71';

/// Null until the backend can check speech (step 5.4). Speaking drills then let
/// the learner judge by ear.

@ProviderFor(speechChecker)
final speechCheckerProvider = SpeechCheckerProvider._();

/// Null until the backend can check speech (step 5.4). Speaking drills then let
/// the learner judge by ear.

final class SpeechCheckerProvider
    extends $FunctionalProvider<SpeechChecker?, SpeechChecker?, SpeechChecker?>
    with $Provider<SpeechChecker?> {
  /// Null until the backend can check speech (step 5.4). Speaking drills then let
  /// the learner judge by ear.
  SpeechCheckerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'speechCheckerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$speechCheckerHash();

  @$internal
  @override
  $ProviderElement<SpeechChecker?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SpeechChecker? create(Ref ref) {
    return speechChecker(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SpeechChecker? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SpeechChecker?>(value),
    );
  }
}

String _$speechCheckerHash() => r'a417fcce583a0c37dace26efe877b3f2ec56d126';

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

String _$progressNotifierHash() => r'7d5c21ca95a691a509e32baeb04487f72fcc3400';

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

/// Whether Pompon's French lines have English under them.

@ProviderFor(showEnglish)
final showEnglishProvider = ShowEnglishProvider._();

/// Whether Pompon's French lines have English under them.

final class ShowEnglishProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether Pompon's French lines have English under them.
  ShowEnglishProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'showEnglishProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$showEnglishHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return showEnglish(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$showEnglishHash() => r'21624d2ed0388f24fcd3e3bf20f2e231cc8d5165';

/// Every review card the learner has.

@ProviderFor(CardsNotifier)
final cardsProvider = CardsNotifierProvider._();

/// Every review card the learner has.
final class CardsNotifierProvider
    extends $AsyncNotifierProvider<CardsNotifier, List<VocabCard>> {
  /// Every review card the learner has.
  CardsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cardsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cardsNotifierHash();

  @$internal
  @override
  CardsNotifier create() => CardsNotifier();
}

String _$cardsNotifierHash() => r'59e4fc7d1b49668d4ce88649aa5c1795ad137754';

/// Every review card the learner has.

abstract class _$CardsNotifier extends $AsyncNotifier<List<VocabCard>> {
  FutureOr<List<VocabCard>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<VocabCard>>, List<VocabCard>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<VocabCard>>, List<VocabCard>>,
              AsyncValue<List<VocabCard>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
