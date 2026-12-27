// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'now_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// When the learner last opened or came back to the app. Tabs stay open in
/// the background, so without this a new day would still show yesterday's
/// streak and plan.

@ProviderFor(now)
final nowProvider = NowProvider._();

/// When the learner last opened or came back to the app. Tabs stay open in
/// the background, so without this a new day would still show yesterday's
/// streak and plan.

final class NowProvider
    extends $FunctionalProvider<DateTime, DateTime, DateTime>
    with $Provider<DateTime> {
  /// When the learner last opened or came back to the app. Tabs stay open in
  /// the background, so without this a new day would still show yesterday's
  /// streak and plan.
  NowProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nowProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nowHash();

  @$internal
  @override
  $ProviderElement<DateTime> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DateTime create(Ref ref) {
    return now(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime>(value),
    );
  }
}

String _$nowHash() => r'4f621a5a8af4d762f0615e52e5997414f3368560';
