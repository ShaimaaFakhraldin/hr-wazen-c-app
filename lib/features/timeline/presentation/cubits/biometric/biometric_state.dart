import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/core/core.dart';

part 'biometric_state.freezed.dart';

@freezed
abstract class BiometricState with _$BiometricState {
  const factory BiometricState.initial() = _Initial;

  const factory BiometricState.changeEnabledBiometrics(
    bool isEnabledBiometrics,
  ) = _ChangeEnabledBiometrics;

  const factory BiometricState.showBiometricAuth(bool isEnabledBiometrics) =
      _ShowBiometricAuth;

  const factory BiometricState.authenticateSuccess(
    bool isSuccess,
    Future<void> Function() function,
  ) = _AuthenticateSuccess;

  const factory BiometricState.errorNotEnabled() = _ErrorNotEnabled;

  const factory BiometricState.errorNotEnableFromDevice() =
      _ErrorNotEnableFromDevice;

  const factory BiometricState.errorInvalid() = _ErrorInvalid;

  const factory BiometricState.errorNotEnableFromSetting() =
      _ErrorNotEnableFromSetting;

  const factory BiometricState.errorBiometricAuth(AppExceptions error) =
      _ErrorBiometricAuth;

  const factory BiometricState.loadingCheckPassword() = _LoadingCheckPassword;
  const factory BiometricState.successCheckPassword(
      String m,
      Future<void> Function() function,) = _SucessCheckPassword;
  const factory BiometricState.errorCheckPassword(AppExceptions error) = _ErrorCheckPassword;


}
