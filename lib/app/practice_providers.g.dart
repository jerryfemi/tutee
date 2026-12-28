// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'practice_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What the learner can choose to practise.

@ProviderFor(practiceBook)
final practiceBookProvider = PracticeBookProvider._();

/// What the learner can choose to practise.

final class PracticeBookProvider
    extends
        $FunctionalProvider<
          AsyncValue<PracticeBook>,
          PracticeBook,
          FutureOr<PracticeBook>
        >
    with $FutureModifier<PracticeBook>, $FutureProvider<PracticeBook> {
  /// What the learner can choose to practise.
  PracticeBookProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'practiceBookProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$practiceBookHash();

  @$internal
  @override
  $FutureProviderElement<PracticeBook> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PracticeBook> create(Ref ref) {
    return practiceBook(ref);
  }
}

String _$practiceBookHash() => r'0b55218fc3b88ffadf15be6742ee2a06a9e694b9';
