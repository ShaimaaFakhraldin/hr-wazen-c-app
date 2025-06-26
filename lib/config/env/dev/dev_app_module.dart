import 'package:hr_wazen/config/config.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@Environment(Environment.dev)
@module
abstract class DevAppModule {
  @lazySingleton
  @Environment(Environment.dev)
  Dio dio(@Named('devClientConfig') AppClientConfig appClientConfig) {
    final dio = Dio(appClientConfig.baseOptions);
    dio.interceptors.addAll(appClientConfig.interceptors);
    return dio;
  }
}
