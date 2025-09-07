import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/network/interceptors/auth_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

@Environment(Environment.test)
@LazySingleton(as: AppClientConfig)
@Named('mockClientConfig')
class MockClientConfig extends AppClientConfig {
  MockClientConfig(this.appEnvironment);

  final AppEnvironment appEnvironment;

  @override
  String get baseUrl => appEnvironment.baseUrl;

  @override
  List<Interceptor> get interceptors {
    return [
      if (kDebugMode)
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseHeader: true,
        ),
      AuthInterceptor(),
    ];
  }
}
