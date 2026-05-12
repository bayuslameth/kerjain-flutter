import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectivityHelper {
  static Stream<bool> watchConnectivity() {
    return Connectivity().onConnectivityChanged.map((event) {
      if (event is List<ConnectivityResult>) {
        return !event.contains(ConnectivityResult.none);
      }
      return event != ConnectivityResult.none;
    });
  }
}
