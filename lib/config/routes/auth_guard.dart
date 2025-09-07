import 'package:auto_route/auto_route.dart';
import 'package:hr_wazen/config/routes/app_router.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:injectable/injectable.dart';

@Singleton()
class AuthGuard extends AutoRouteGuard {
  AuthGuard(this._localStorage);

  final LocalStorage _localStorage;

  static const Set<String> _publicRoutes = {
    SplashRoute.name,
    LanguageRoute.name,
    LoginRoute.name,
    OnBoardingRoute.name,
  };

  @override
  Future<void> onNavigation(
    NavigationResolver resolver,
    StackRouter router,
  ) async {
    final hasValidTokens = await _hasValidTokens();
    final isPublicRoute = _publicRoutes.contains(resolver.routeName);
    if (hasValidTokens || isPublicRoute) {
      resolver.next();
    } else {
      await resolver.redirect(const LanguageRoute());
    }
  }

  Future<bool> _hasValidTokens() async {
    final token = await _localStorage.get(StorageKeys.token);
    final refreshToken = await _localStorage.get(StorageKeys.refreshToken);
    return token != null && refreshToken != null;
  }
}
