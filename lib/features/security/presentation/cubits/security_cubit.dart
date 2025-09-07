import 'package:bloc/bloc.dart';
import 'package:hr_wazen/features/security/presentation/cubits/security_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class SecurityCubit extends Cubit<SecurityState> {
  SecurityCubit() : super(const SecurityState());

  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordHidden: !state.isPasswordHidden));
  }
  void toggleNewPasswordVisibility() {
    emit(state.copyWith(isNewPasswordHidden: !state.isNewPasswordHidden));
  }
  void toggleConfirmPasswordVisibility() {
    emit(state.copyWith(isConfirmPasswordHidden: !state.isConfirmPasswordHidden));
  }
  void updateCurrentPassword(String value) {
    emit(state.copyWith(currentPassword: value));
  }

  void updateNewPassword(String value) {
    emit(state.copyWith(
      newPassword: value,
      hasMinLength: value.length >= 8,
      hasUppercase: value.contains(RegExp(r'[A-Z]')),
      hasLowerCase: value.contains(RegExp(r'[a-z]')),
      hasNumber: value.contains(RegExp(r'[0-9]')),
      hasSpecialChar :value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>_\-]')),
      passwordsMatch: value == state.confirmPassword,
    ));
  }

  void updateConfirmPassword(String value) {
    emit(state.copyWith(
      confirmPassword: value,
      passwordsMatch: value == state.newPassword,
    ));
  }
}

