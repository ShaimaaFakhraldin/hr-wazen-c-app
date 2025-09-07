import 'package:hr_wazen/config/config.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@Environment(Environment.test)
@module
abstract class MockAppModule {
  @lazySingleton
  @Environment(Environment.test)
  Dio dio(@Named('mockClientConfig') AppClientConfig appClientConfig) {
    final dio = Dio(appClientConfig.baseOptions);
    dio.interceptors.addAll(appClientConfig.interceptors);
    return dio;
  }
}
