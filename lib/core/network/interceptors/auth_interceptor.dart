import 'package:hr_wazen/core/core.dart';
import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // final token = await getIt<LocalStorage>().get(StorageKeys.token);
    final refreshToken =
        await getIt<LocalStorage>().get(StorageKeys.refreshToken);
    options.headers.addAll({
      'Authorization': 'Bearer 194980|YgCb8CH0CDwisI8kz97Oa8NsHcFG0dKrj1Akbz1Wcaacb3b3',
      'RefreshToken': refreshToken,
    });
    handler.next(options);
  }
}
