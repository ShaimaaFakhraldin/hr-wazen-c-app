import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/splash/splash.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'splash_state.freezed.dart';

@freezed
abstract class SplashState with _$SplashState {
  const factory SplashState.initial() = _Initial;

  const factory SplashState.loading() = _Loading;

  const factory SplashState.error(AppExceptions error) = _Error;

  const factory SplashState.getAppVersionSuccess(
    AppVersionModel appVersionModel,
    String routName,
  ) = _GetAppVersionSuccess;
}
