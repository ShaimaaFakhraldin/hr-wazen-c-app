import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/login/data/local/services/biometric/biometric_storage.dart';
import 'package:hr_wazen/features/timeline/presentation/cubits/biometric/biometric_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class BiometricCubit extends Cubit<BiometricState> {
  BiometricCubit(this.biometricStorage, this.localStorage)
    : super(const BiometricState.initial());

  final BiometricStorage biometricStorage;
  final LocalStorage localStorage;

  bool isEnabledBiometrics = false;

  Future<void> checkBiometricEnabled() async {
    isEnabledBiometrics = await biometricStorage.isEnabledBiometrics();
    emit(BiometricState.showBiometricAuth(isEnabledBiometrics));
  }

  Future<void> changeEnabledBiometrics(bool change) async {
    isEnabledBiometrics = await biometricStorage.isEnabledBiometrics();
    isEnabledBiometrics = change;
    await biometricStorage.save(change);
    emit(BiometricState.changeEnabledBiometrics(change));
  }

  Future<void> loginWithBiometrics({
    required String cancelTitle,
    required String title,
    required String useYourBiometricCredentials,
    required Future<void> Function() function,
  }) async {
    final canUseBiometrics = await biometricStorage.canUseBiometrics();
    if (canUseBiometrics) {
      print("shaimaaaaaaa " + canUseBiometrics.toString());

      if (isEnabledBiometrics) {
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
      } else {
        print("shaimaaaaaaa " + "else");
        emit(const BiometricState.errorNotEnableFromSetting());
      }
    } else {
      emit(const BiometricState.errorNotEnableFromDevice());
    }
  }

  // @override
  // void emit(BiometricState state) {
  //   if (isClosed) return;
  //   super.emit(state);
  // }
}
