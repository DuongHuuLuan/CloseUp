import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

Future<bool> checkNetworkActive() async {
  final results = await Connectivity().checkConnectivity();
  if (results.contains(ConnectivityResult.mobile) ||
      results.contains(ConnectivityResult.wifi)) {
    return true;
  } else {
    return false;
  }
}

Future<bool> checkNetworkAvailable() async {
  return InternetConnectionChecker.createInstance().hasConnection;
}
