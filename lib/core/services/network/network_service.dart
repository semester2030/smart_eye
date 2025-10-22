import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkService {
  static NetworkService? _instance;
  static NetworkService get instance => _instance ??= NetworkService._();

  final Connectivity _connectivity;
  final StreamController<ConnectivityResult> _controller;
  StreamSubscription<ConnectivityResult>? _subscription;

  NetworkService._() : _connectivity = Connectivity(), _controller = StreamController<ConnectivityResult>.broadcast() {
    _initConnectivity();
  }

  Future<void> _initConnectivity() async {
    try {
      final result = await _connectivity.checkConnectivity();
      _controller.add(result);
      _subscription = _connectivity.onConnectivityChanged.listen((result) {
        _controller.add(result);
      });
    } catch (e) {
      _controller.addError(e);
    }
  }

  Future<bool> get isConnected async {
    final result = await _connectivity.checkConnectivity();
    return result != ConnectivityResult.none;
  }

  Future<ConnectivityResult> getConnectionType() async {
    final results = await _connectivity.checkConnectivity();
    return results;
  }

  Stream<ConnectivityResult> get onConnectivityChanged => _controller.stream;

  bool isWifi(ConnectivityResult result) => result == ConnectivityResult.wifi;
  
  bool isMobile(ConnectivityResult result) => result == ConnectivityResult.mobile;
  
  bool isEthernet(ConnectivityResult result) => result == ConnectivityResult.ethernet;
  
  bool isDisconnected(ConnectivityResult result) => result == ConnectivityResult.none;

  void dispose() {
    _subscription?.cancel();
    _controller.close();
  }
} 
