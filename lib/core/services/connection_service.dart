import 'package:connectivity_plus/connectivity_plus.dart';

/// How the phone reaches the internet. That it has a way doesn't mean that the
/// way works: only a download can tell.
enum Connection { none, mobileData, wifi }

class ConnectionService {
  ConnectionService([Connectivity? connectivity])
    : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;

  /// The connection now, and each time it changes.
  Stream<Connection> watch() async* {
    yield connectionOf(await _connectivity.checkConnectivity());
    yield* _connectivity.onConnectivityChanged.map(connectionOf);
  }

  /// Anything that may cost the learner money counts as mobile data, also
  /// behind a VPN. The phone sends everything over Wi-Fi when it has both.
  static Connection connectionOf(List<ConnectivityResult> ways) {
    if (ways.contains(ConnectivityResult.wifi) ||
        ways.contains(ConnectivityResult.ethernet)) {
      return Connection.wifi;
    }
    if (ways.every((way) => way == ConnectivityResult.none)) {
      return Connection.none;
    }
    return Connection.mobileData;
  }
}
