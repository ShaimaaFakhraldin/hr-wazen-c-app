import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';

class ConnectivityInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!await _isConnectionOn()) {
      handler.reject(
        DioException(
          requestOptions: options,
          error: NoNetworkException(),
          type: DioExceptionType.connectionError,
        ),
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
}

class NoNetworkException implements Exception {
  final String message = 'No network available';

  @override
  String toString() => message;
}
