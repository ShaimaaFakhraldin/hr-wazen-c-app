import 'package:hr_wazen/core/core.dart';
import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await getIt<LocalStorage>().get(StorageKeys.token);
    final refreshToken =
        await getIt<LocalStorage>().get(StorageKeys.refreshToken);
    options.headers.addAll({
      'Authorization': 'Bearer $token',
      //'RefreshToken': refreshToken,
    });
    handler.next(options);
  }
}
