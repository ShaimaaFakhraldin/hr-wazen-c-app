import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';

part 'change_password_state.freezed.dart';

@freezed
sealed class ChangePasswordState with _$ChangePasswordState {
  const factory ChangePasswordState.initial({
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
  }) = _Initial;

  const factory ChangePasswordState.loading({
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
  }) = _Loading;

  const factory ChangePasswordState.success({
    @Default('') String message,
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
  }) = _Success;

  const factory ChangePasswordState.error({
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
    @Default(false) bool hasSpecialChar,
    required AppExceptions  message,
  }) = _Error;

}
