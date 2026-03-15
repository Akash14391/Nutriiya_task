import 'package:flutter/foundation.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

class ConnectivityProvider with ChangeNotifier {
  List<ConnectivityResult> _connectionStatus = [];
  final Connectivity _connectivity = Connectivity();

  List<ConnectivityResult> get connectionStatus => _connectionStatus;

  ConnectivityProvider() {
    _connectivity.onConnectivityChanged.listen((
      List<ConnectivityResult> resultList,
    ) {
      _connectionStatus = resultList;
      notifyListeners();
    });

    initConnectivity();
  }

  Future<void> initConnectivity() async {
    try {
      final resultList = await _connectivity.checkConnectivity();
      _connectionStatus = resultList;
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print("Error checking connectivity: $e");
      }
    }
  }

  bool get isOnline {
    return !_connectionStatus.contains(ConnectivityResult.none);
  }
}

void showNoInternetDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("No Internet"),
      content: const Text(
        "You are offline and no cached data is available. Please check your internet connection.",
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text("OK"),
        ),
      ],
    ),
  );
}
