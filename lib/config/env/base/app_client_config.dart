import 'package:dio/dio.dart';

abstract class AppClientConfig {
  /// main base url that getting passed to [baseOptions] by default
  /// usually [baseUrl] implemented from base url
  /// from .env file or any environment variable
  String get baseUrl;

  /// default [BaseOptions] for client config
  /// [baseOptions] can be overridden or modified
  ///
  /// [baseOptions] could be added to any [Dio] instance when initialize
  BaseOptions get baseOptions => BaseOptions(
        baseUrl: baseUrl,
        sendTimeout: const Duration(minutes: 2),
        receiveTimeout: const Duration(minutes: 2),
        connectTimeout: const Duration(minutes: 2),
      );

  /// Dio instance may have one or more interceptors by which you can intercept
  /// so you can add one interceptor or more
  ///
  /// [interceptors] could be added to [Dio.interceptors]
  ///
  /// any type of interceptors can be added AppInterceptor,
  /// QueuedInterceptor..etc
  List<Interceptor> get interceptors;
}
