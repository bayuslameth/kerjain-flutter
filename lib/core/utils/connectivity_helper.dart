import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectivityHelper {
  static Stream<bool> watchConnectivity() {
    return Connectivity().onConnectivityChanged.map((event) {
      return !event.contains(ConnectivityResult.none);
      return event != ConnectivityResult.none;
    });
  }
}
