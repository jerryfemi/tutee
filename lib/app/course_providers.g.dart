// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Every unit that is written, in course order.

@ProviderFor(writtenUnits)
final writtenUnitsProvider = WrittenUnitsProvider._();

/// Every unit that is written, in course order.

final class WrittenUnitsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Unit>>,
          List<Unit>,
          FutureOr<List<Unit>>
        >
    with $FutureModifier<List<Unit>>, $FutureProvider<List<Unit>> {
  /// Every unit that is written, in course order.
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

String _$writtenUnitsHash() => r'4b651d9e4514ef81ff9fbaad5c0fbb911982e333';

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
