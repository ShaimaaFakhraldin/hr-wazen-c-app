import 'package:freezed_annotation/freezed_annotation.dart';

part 'security_state.freezed.dart';

@freezed
class SecurityState with _$SecurityState {
  const factory SecurityState({
    @Default(true) bool isPasswordHidden,
    @Default(true) bool isNewPasswordHidden,
    @Default(true) bool isConfirmPasswordHidden,
    // inputs
    @Default('') String currentPassword,
    @Default('') String newPassword,
    @Default('') String confirmPassword,

    // validation flags
    @Default(false) bool hasMinLength,
    @Default(false) bool hasUppercase,
    @Default(false) bool hasLowerCase,
    @Default(false) bool hasNumber,
    @Default(false) bool passwordsMatch,
    @Default(false) bool hasSpecialChar
  }) = _SecurityState;
}
