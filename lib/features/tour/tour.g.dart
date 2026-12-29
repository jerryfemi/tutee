// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tour.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The first look around the app, from the break in the first lesson. Null when
/// nobody is on it.

@ProviderFor(Tour)
final tourProvider = TourProvider._();

/// The first look around the app, from the break in the first lesson. Null when
/// nobody is on it.
final class TourProvider extends $NotifierProvider<Tour, TourStep?> {
  /// The first look around the app, from the break in the first lesson. Null when
  /// nobody is on it.
  TourProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tourProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tourHash();

  @$internal
  @override
  Tour create() => Tour();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TourStep? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TourStep?>(value),
    );
  }
}

String _$tourHash() => r'49f3d7a2304d3f96df3fa1bb8b1e6ccffe827e5d';

/// The first look around the app, from the break in the first lesson. Null when
/// nobody is on it.

abstract class _$Tour extends $Notifier<TourStep?> {
  TourStep? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<TourStep?, TourStep?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TourStep?, TourStep?>,
              TourStep?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
