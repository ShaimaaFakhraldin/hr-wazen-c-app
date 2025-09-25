import 'package:hr_wazen/core/core.dart';
import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await getIt<LocalStorage>().get(StorageKeys.token);
    options.headers.addAll({
      'Authorization':
          'Bearer 196189|m3F5QwjUsP6qYIo0vELRnwYgzcqe7x5CVX9gkbMcfd36fa6e',
      // 'Authorization': 'Bearer $token',
    });
    handler.next(options);
  }
}
