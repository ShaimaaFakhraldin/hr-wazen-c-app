import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/route_paths.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/splash/splash.dart';
import 'package:injectable/injectable.dart';

@injectable
class SplashCubit extends Cubit<SplashState> {
  SplashCubit(this.fetchAppVersionUseCase, this.localStorage)
    : super(const SplashState.initial());
  FetchAppVersionUseCase fetchAppVersionUseCase;
  LocalStorage localStorage;

  Future<void> getAppVersion() async {
    emit(const SplashState.loading());
    // ToDo add when check version
    /*   final os = Platform.operatingSystem;
    final response = await fetchAppVersionUseCase.execute(os);

    await response.fold((failure) async => emit(SplashState.error(failure)), (
      appVersionModel,
    ) async {
      final nextRoute = await _getNextRoute();
      emit(SplashState.getAppVersionSuccess(appVersionModel, nextRoute));
    });*/
    await Future<void>.delayed(const Duration(seconds: 3)).then((_) async {
      final nextRoute = await _getNextRoute();
      emit(
        SplashState.getAppVersionSuccess(
          AppVersionModel.fromJson({}),
          nextRoute,
        ),
      );
    });
  }

  Future<String> _getNextRoute() async {
    final viewOnboarding = await localStorage.get(StorageKeys.viewOnboarding);
    final isViewOnboarding =
        viewOnboarding != null && viewOnboarding.isNotEmpty;
    final isLogged = await localStorage.get(StorageKeys.isLogged);
    final role = await localStorage.get(StorageKeys.userRole);
    final loginType = await localStorage.get(StorageKeys.loginType);
    final isLogged0 = isLogged != null;
    if (!isViewOnboarding) {
      await localStorage.save(StorageKeys.viewOnboarding, 'viewOnboarding');
      return RoutePaths.onBoardingRoute;
    } else if (!isLogged0) {
      return RoutePaths.loginRoute;
    } else {
      if(loginType=='owner') {
        return RoutePaths.ownerHome;
      } else {
        return RoutePaths.homeEmployee;
      }

    }
  }

  @override
  void emit(SplashState state) {
    if (isClosed) return;
    super.emit(state);
  }
}
