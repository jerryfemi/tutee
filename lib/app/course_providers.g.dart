// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether a learner can open a unit: it is written, and Pompon recorded it.

@ProviderFor(unitIsOpen)
final unitIsOpenProvider = UnitIsOpenFamily._();

/// Whether a learner can open a unit: it is written, and Pompon recorded it.

final class UnitIsOpenProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, FutureOr<bool>>
    with $FutureModifier<bool>, $FutureProvider<bool> {
  /// Whether a learner can open a unit: it is written, and Pompon recorded it.
  UnitIsOpenProvider._({
    required UnitIsOpenFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'unitIsOpenProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$unitIsOpenHash();

  @override
  String toString() {
    return r'unitIsOpenProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<bool> create(Ref ref) {
    final argument = this.argument as String;
    return unitIsOpen(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is UnitIsOpenProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$unitIsOpenHash() => r'19c9fd9225481d63f487155bc1e8fe71a8e8b91e';

/// Whether a learner can open a unit: it is written, and Pompon recorded it.

final class UnitIsOpenFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<bool>, String> {
  UnitIsOpenFamily._()
    : super(
        retry: null,
        name: r'unitIsOpenProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Whether a learner can open a unit: it is written, and Pompon recorded it.

  UnitIsOpenProvider call(String unitId) =>
      UnitIsOpenProvider._(argument: unitId, from: this);

  @override
  String toString() => r'unitIsOpenProvider';
}

/// Whether every recorded unit and lesson is open from the start. Only in a
/// test build, made with `--dart-define=UNLOCK_ALL=true`, so that later levels
/// can be tried on a phone without finishing the ones before them.

@ProviderFor(unlockAll)
final unlockAllProvider = UnlockAllProvider._();

/// Whether every recorded unit and lesson is open from the start. Only in a
/// test build, made with `--dart-define=UNLOCK_ALL=true`, so that later levels
/// can be tried on a phone without finishing the ones before them.

final class UnlockAllProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether every recorded unit and lesson is open from the start. Only in a
  /// test build, made with `--dart-define=UNLOCK_ALL=true`, so that later levels
  /// can be tried on a phone without finishing the ones before them.
  UnlockAllProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'unlockAllProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$unlockAllHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return unlockAll(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$unlockAllHash() => r'6c96b05e5d230b35d60d3c67be32468ea67867fe';

/// Every unit that is written and recorded, in course order.

@ProviderFor(writtenUnits)
final writtenUnitsProvider = WrittenUnitsProvider._();

/// Every unit that is written and recorded, in course order.

final class WrittenUnitsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Unit>>,
          List<Unit>,
          FutureOr<List<Unit>>
        >
    with $FutureModifier<List<Unit>>, $FutureProvider<List<Unit>> {
  /// Every unit that is written and recorded, in course order.
  WrittenUnitsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'writtenUnitsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$writtenUnitsHash();

  @$internal
  @override
  $FutureProviderElement<List<Unit>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Unit>> create(Ref ref) {
    return writtenUnits(ref);
  }
}

String _$writtenUnitsHash() => r'37cc912871c60014a18755bd24cb0e8173c7ec35';

/// Every written word and phrase by id, for what a review card doesn't hold:
/// how it sounds, and an example.

@ProviderFor(lessonItems)
final lessonItemsProvider = LessonItemsProvider._();

/// Every written word and phrase by id, for what a review card doesn't hold:
/// how it sounds, and an example.

final class LessonItemsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, LessonItem>>,
          Map<String, LessonItem>,
          FutureOr<Map<String, LessonItem>>
        >
    with
        $FutureModifier<Map<String, LessonItem>>,
        $FutureProvider<Map<String, LessonItem>> {
  /// Every written word and phrase by id, for what a review card doesn't hold:
  /// how it sounds, and an example.
  LessonItemsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'lessonItemsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$lessonItemsHash();

  @$internal
  @override
  $FutureProviderElement<Map<String, LessonItem>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Map<String, LessonItem>> create(Ref ref) {
    return lessonItems(ref);
  }
}

String _$lessonItemsHash() => r'176cdfabb34c18245fda1d275a6a40b1adf133f9';

/// Pompon's recordings of words, examples and right answers, by the French.

@ProviderFor(recordings)
final recordingsProvider = RecordingsProvider._();

/// Pompon's recordings of words, examples and right answers, by the French.

final class RecordingsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Recordings>,
          Recordings,
          FutureOr<Recordings>
        >
    with $FutureModifier<Recordings>, $FutureProvider<Recordings> {
  /// Pompon's recordings of words, examples and right answers, by the French.
  RecordingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recordingsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recordingsHash();

  @$internal
  @override
  $FutureProviderElement<Recordings> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Recordings> create(Ref ref) {
    return recordings(ref);
  }
}

String _$recordingsHash() => r'14159e88fdf7d18367f1b991c0cfb0b88158100c';

/// Null when every written lesson is done.

@ProviderFor(nextLesson)
final nextLessonProvider = NextLessonProvider._();

/// Null when every written lesson is done.

final class NextLessonProvider
    extends
        $FunctionalProvider<
          AsyncValue<NextLesson?>,
          NextLesson?,
          FutureOr<NextLesson?>
        >
    with $FutureModifier<NextLesson?>, $FutureProvider<NextLesson?> {
  /// Null when every written lesson is done.
  NextLessonProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nextLessonProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nextLessonHash();

  @$internal
  @override
  $FutureProviderElement<NextLesson?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<NextLesson?> create(Ref ref) {
    return nextLesson(ref);
  }
}

String _$nextLessonHash() => r'e9f87a185b004f68565540de9b4d4f6620872488';

@ProviderFor(courseMap)
final courseMapProvider = CourseMapProvider._();

final class CourseMapProvider
    extends
        $FunctionalProvider<
          AsyncValue<CourseMap>,
          CourseMap,
          FutureOr<CourseMap>
        >
    with $FutureModifier<CourseMap>, $FutureProvider<CourseMap> {
  CourseMapProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'courseMapProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$courseMapHash();

  @$internal
  @override
  $FutureProviderElement<CourseMap> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<CourseMap> create(Ref ref) {
    return courseMap(ref);
  }
}

String _$courseMapHash() => r'456c8d7042bd389f5a7853c978df15f7cb84e76f';
