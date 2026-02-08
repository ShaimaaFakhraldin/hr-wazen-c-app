import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/login/data/local/services/biometric/biometric_storage.dart';
import 'package:hr_wazen/features/timeline/data/models/check_password_request.dart';
import 'package:hr_wazen/features/timeline/domain/use_cases/check_password_use_case.dart';
import 'package:hr_wazen/features/timeline/presentation/cubits/biometric/biometric_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class BiometricCubit extends Cubit<BiometricState> {
  BiometricCubit(
      this.biometricStorage,
      this._checkPasswordUseCase,
      this.localStorage,
      ) : super(const BiometricState.initial());

  final BiometricStorage biometricStorage;
  final CheckPasswordUseCase _checkPasswordUseCase;
  final LocalStorage localStorage;

  bool isEnabledBiometrics = false;

  // =========================
  // Check biometric enabled
  // =========================
  Future<void> checkBiometricEnabled() async {
    isEnabledBiometrics = await biometricStorage.isEnabledBiometrics();
    emit(BiometricState.showBiometricAuth(isEnabledBiometrics));
  }

  Future<void> changeEnabledBiometrics(bool change) async {
    isEnabledBiometrics = change;
    await biometricStorage.save(change);
    emit(BiometricState.changeEnabledBiometrics(change));
  }

  // =========================
  // Login with biometrics
  // =========================
  Future<void> loginWithBiometrics({
    required String cancelTitle,
    required String title,
    required String useYourBiometricCredentials,
    required Future<void> Function() function,
  }) async {
    final canUseBiometrics = await biometricStorage.canUseBiometrics();

    if (!canUseBiometrics) {
      emit(const BiometricState.errorNotEnableFromDevice());
      return;
    }

    if (!isEnabledBiometrics) {
      emit(const BiometricState.errorNotEnableFromSetting());
      return;
    }

    final authenticate = await biometricStorage.authenticate(
      cancelTitle: cancelTitle,
      title: title,
      useYourBiometricCredentials: useYourBiometricCredentials,
    );

    authenticate.fold(
          (failure) => emit(BiometricState.errorBiometricAuth(failure)),
          (success) {
        if (success) {
          emit(BiometricState.authenticateSuccess(success, function));
        } else {
          emit(const BiometricState.errorInvalid());
        }
      },
    );
  }

  // =========================
  // Login with password
  // =========================
  Future<void> loginWithPassword({
    required CheckPasswordRequest password,
    required Future<void> Function() function,
  }) async {
    try {
      emit(const BiometricState.loadingCheckPassword());

      final result = await _checkPasswordUseCase.execute(
        checkPasswordRequest: password,
      );

      result.fold(
            (failure) => emit(BiometricState.errorCheckPassword(failure)),
            (response) => emit(
          BiometricState.successCheckPassword(
            response.message ?? 'تم التأكد من كلمة المرور 🎉',
            function,
          ),
        ),
      );
    } catch (e) {
      emit(
        BiometricState.errorCheckPassword(
          AppExceptions(message: e.toString()),
        ),
      );
    }
  }
}
