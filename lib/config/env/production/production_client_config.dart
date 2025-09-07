import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

@Environment(Environment.prod)
@LazySingleton(as: AppClientConfig)
@Named('productionClientConfig')
class ProductionClientConfig extends AppClientConfig {
  ProductionClientConfig(this.appEnvironment);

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
      ConnectivityInterceptor(),
      DefaultInterceptor(),
      AuthInterceptor(),
      ErrorInterceptor(),
      DummyInterceptor(),
    ];
  }
}
