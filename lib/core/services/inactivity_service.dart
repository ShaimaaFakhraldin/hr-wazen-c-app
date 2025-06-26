import 'dart:async';

import 'package:hr_wazen/config/routes/app_router.dart';
import 'package:hr_wazen/core/local/local_storage.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class InactivityService {
  InactivityService(this._localStorage, this._appRouter);

  final LocalStorage _localStorage;
  final AppRouter _appRouter;
  void Function()? onInactivityTimeout;

  Timer? _inactivityTimer;
  static const Duration _timeout = Duration(minutes: 10);

  bool get _isPublicRoute => _publicRoutes.contains(_appRouter.current.name);

  static const Set<String> _publicRoutes = {
    SplashRoute.name,
    LanguageRoute.name,
    '#Root',
  };

  void resetTimer() {
    _inactivityTimer?.cancel();
    if (_isPublicRoute) return;
    _inactivityTimer = Timer(_timeout, () => onInactivityTimeout?.call());
  }

  Future<void> logout() async {
    if (_isPublicRoute) return;
    await _localStorage.logout();
    unawaited(
      _appRouter.pushAndPopUntil(
        const LanguageRoute(),
        predicate: (route) => false,
      ),
    );
  }

  void dispose() {
    _inactivityTimer?.cancel();
    _inactivityTimer = null;
    onInactivityTimeout = null;
  }
}
