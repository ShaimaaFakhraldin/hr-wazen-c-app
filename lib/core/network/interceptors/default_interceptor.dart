import 'package:dio/dio.dart';

class DefaultInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers.addAll({
      'Client': 'app',
      'Accept-Language': '1',
    });
    options.contentType = Headers.jsonContentType;

    handler.next(options);
  }
}
