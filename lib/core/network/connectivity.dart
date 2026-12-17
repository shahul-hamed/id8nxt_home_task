import 'package:connectivity_plus/connectivity_plus.dart';

bool connected(List<ConnectivityResult> results) =>
    results.any((r) => r != ConnectivityResult.none);
