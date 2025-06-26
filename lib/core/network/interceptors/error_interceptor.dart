import 'dart:async';

import 'package:hr_wazen/config/routes/app_router.dart';
import 'package:hr_wazen/core/di/dependencies.dart';
import 'package:hr_wazen/core/local/local_storage.dart';
import 'package:dio/dio.dart';

class ErrorInterceptor extends Interceptor {
  final _localStorage = getIt<LocalStorage>();
  final _appRouter = getIt<AppRouter>();

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final statusCode = err.response?.statusCode;
    final data = err.response?.data;
    final hasValidData = data != null && data is Map<String, dynamic>;
    final shouldReLogin = hasValidData && data['message'] == 'ReLogin';
    if (statusCode == 401 || (statusCode == 400 && shouldReLogin)) {
      _handleAuthError(err, handler);
      return;
    }
    handler.next(err);
  }

  void _handleAuthError(DioException err, ErrorInterceptorHandler handler) {
    _logout();
    handler.reject(err);
  }

  Future<void> _logout() async {
    await _localStorage.logout();
    unawaited(
      _appRouter.pushAndPopUntil(
        const SplashRoute(),
        predicate: (route) => false,
      ),
    );
  }
}
