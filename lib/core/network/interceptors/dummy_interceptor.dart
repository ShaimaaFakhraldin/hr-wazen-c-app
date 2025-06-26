import 'dart:async';

import 'package:hr_wazen/config/routes/app_router.dart';
import 'package:hr_wazen/core/di/dependencies.dart';
import 'package:hr_wazen/core/local/local_storage.dart';
import 'package:dio/dio.dart';

class DummyInterceptor extends Interceptor {
  final _localStorage = getIt<LocalStorage>();
  final _appRouter = getIt<AppRouter>();

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final statusCode = err.response?.statusCode;
    final data = err.response?.data;
    final hasValidData = data != null && data is Map<String, dynamic>;
    final message = hasValidData &&
        data['message'] == 'The requested device not registered for this user.';
    if (statusCode == 400 && message) {
      _handleAuthError(err, handler);
      return;
    }
    handler.next(err);
  }

  void _handleAuthError(DioException err, ErrorInterceptorHandler handler) {
    _unRegisterUser();
    handler.reject(err);
  }

  Future<void> _unRegisterUser() async {
    await _localStorage.unRegisterUser();
    unawaited(
      _appRouter.pushAndPopUntil(
        const SplashRoute(),
        predicate: (route) => false,
      ),
    );
  }
}
