// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audio_files_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The recordings that were downloaded. In a folder that the phone keeps until
/// the app is deleted.

@ProviderFor(audioDownloads)
final audioDownloadsProvider = AudioDownloadsProvider._();

/// The recordings that were downloaded. In a folder that the phone keeps until
/// the app is deleted.

final class AudioDownloadsProvider
    extends
        $FunctionalProvider<
          AsyncValue<AudioDownloads>,
          AudioDownloads,
          FutureOr<AudioDownloads>
        >
    with $FutureModifier<AudioDownloads>, $FutureProvider<AudioDownloads> {
  /// The recordings that were downloaded. In a folder that the phone keeps until
  /// the app is deleted.
  AudioDownloadsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'audioDownloadsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$audioDownloadsHash();

  @$internal
  @override
  $FutureProviderElement<AudioDownloads> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AudioDownloads> create(Ref ref) {
    return audioDownloads(ref);
  }
}

String _$audioDownloadsHash() => r'c1883b315757710248c55dfa8a0381615ef6641d';

@ProviderFor(connectionService)
final connectionServiceProvider = ConnectionServiceProvider._();

final class ConnectionServiceProvider
    extends
        $FunctionalProvider<
          ConnectionService,
          ConnectionService,
          ConnectionService
        >
    with $Provider<ConnectionService> {
  ConnectionServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'connectionServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$connectionServiceHash();

  @$internal
  @override
  $ProviderElement<ConnectionService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ConnectionService create(Ref ref) {
    return connectionService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConnectionService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConnectionService>(value),
    );
  }
}

String _$connectionServiceHash() => r'f64de2b92f47bfdcd79f6d65625cda22fa160836';

@ProviderFor(connection)
final connectionProvider = ConnectionProvider._();

final class ConnectionProvider
    extends
        $FunctionalProvider<
          AsyncValue<Connection>,
          Connection,
          Stream<Connection>
        >
    with $FutureModifier<Connection>, $StreamProvider<Connection> {
  ConnectionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'connectionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$connectionHash();

  @$internal
  @override
  $StreamProviderElement<Connection> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Connection> create(Ref ref) {
    return connection(ref);
  }
}

String _$connectionHash() => r'45fc47e48f45c9b947e699710d0e59d706b26911';

@ProviderFor(findDownloaded)
final findDownloadedProvider = FindDownloadedProvider._();

final class FindDownloadedProvider
    extends $FunctionalProvider<FindDownloaded, FindDownloaded, FindDownloaded>
    with $Provider<FindDownloaded> {
  FindDownloadedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'findDownloadedProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$findDownloadedHash();

  @$internal
  @override
  $ProviderElement<FindDownloaded> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FindDownloaded create(Ref ref) {
    return findDownloaded(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FindDownloaded value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FindDownloaded>(value),
    );
  }
}

String _$findDownloadedHash() => r'e6168d90ce4471a5f85395e33ba787cb55acd6a7';
