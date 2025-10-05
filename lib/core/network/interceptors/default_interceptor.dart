import 'package:dio/dio.dart';
import 'package:hr_wazen/core/core.dart';

class DefaultInterceptor extends Interceptor {
  @override
  Future<void> onRequest(RequestOptions options,
      RequestInterceptorHandler handler) async {
    final currentLanguage =
    await getIt<LocalStorage>().get(StorageKeys.currentLanguage);
    options.headers.addAll({
      'lang': currentLanguage,
    });
    options.contentType = Headers.jsonContentType;

    handler.next(options);
  }
}
