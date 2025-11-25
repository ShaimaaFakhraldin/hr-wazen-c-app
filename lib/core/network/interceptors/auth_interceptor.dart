import 'package:hr_wazen/core/core.dart';
import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = '198920|sWZXM5VQB6TN2DduKqGwJB0h8N30yNH40bx5mK2D2d879dd1';
    options.headers.addAll({
      'Authorization': 'Bearer $token',
    });
    handler.next(options);
  }
}
