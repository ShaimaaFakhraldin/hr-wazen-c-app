import 'package:hr_wazen/core/core.dart';
import 'package:dio/dio.dart';

//  https://erp.wazen.sa/api/v2/hr/my-wazen/owner-sales/sales
class AuthInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await getIt<LocalStorage>().get(StorageKeys.token);
    options.headers.addAll({
     // 'Authorization':
         // 'Bearer 199035|9CB5Kn1QRMTaj8tYoUHiNAwbqqxFZkYBBBVzqFgH60b16c0b',
       'Authorization': 'Bearer $token',
    });
    handler.next(options);
  }
}
