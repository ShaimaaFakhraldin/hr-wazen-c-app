import 'package:hr_wazen/config/config.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@Environment(Environment.prod)
@module
abstract class ProductionAppModule {
  @LazySingleton(env: [Environment.prod])
  Dio dio(@Named('productionClientConfig') AppClientConfig appClientConfig) {
    final dio = Dio(appClientConfig.baseOptions);
    dio.interceptors.addAll(appClientConfig.interceptors);
    return dio;
  }
}
