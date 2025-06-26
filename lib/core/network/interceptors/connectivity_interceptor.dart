import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';

class ConnectivityInterceptor extends Interceptor {
  static const String _host = '8.8.8.8';
  static const int _port = 53;
  static const Duration _timeout = Duration(milliseconds: 1500);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!await _isConnectionOn()) {
      handler.reject(
        DioException(requestOptions: options, error: NoNetworkException()),
      );
    } else if (!await _isInternetAvailable()) {
      handler.reject(
        DioException(requestOptions: options, error: NoNetworkException()),
      );
    } else {
      handler.next(options);
    }
  }

  Future<bool> _isConnectionOn() async {
    final connectivityResult = await Connectivity().checkConnectivity();
    return connectivityResult.contains(ConnectivityResult.mobile) ||
        connectivityResult.contains(ConnectivityResult.wifi);
  }

  Future<bool> _isInternetAvailable() async {
    try {
      final socket = await Socket.connect(_host, _port, timeout: _timeout);
      socket.destroy();
      return true;
    } on SocketException catch (_) {
      return false;
    }
  }
}

class NoNetworkException implements Exception {
  final String message = 'No network available';

  @override
  String toString() => message;
}
