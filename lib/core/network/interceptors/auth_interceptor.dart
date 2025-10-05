import 'package:hr_wazen/core/core.dart';
import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
   // final token = await getIt<LocalStorage>().get(StorageKeys.token);
    final token = '194945|KOtgjXnTzgYgW8gPwAuhSwKt3wzTKxUMYrlCGg7R1251e15c';
    final refreshToken =
        await getIt<LocalStorage>().get(StorageKeys.refreshToken);
    options.headers.addAll({
      'Authorization': 'Bearer $token',
      'RefreshToken': refreshToken,
    });
    handler.next(options);
  }
}
