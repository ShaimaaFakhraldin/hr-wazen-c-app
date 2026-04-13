import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/login/login.dart';

part 'login_state.freezed.dart';

@freezed
sealed class LoginState with _$LoginState {
  const factory LoginState.initial({
    @Default(true) bool isPasswordHidden,
    @Default(false) bool isChecked,
  }) = _Initial;

  const factory LoginState.loading({
    @Default(true) bool isPasswordHidden,
    @Default(false) bool isChecked,
  }) = _Loading;

  const factory LoginState.success({
    required LoginModel data, @Default(true) bool isPasswordHidden,
    @Default(false) bool isChecked,
  }) = _Success;

  const factory LoginState.error({
    required AppExceptions message, @Default(true) bool isPasswordHidden,
    @Default(false) bool isChecked,
  }) = _Error;

  const factory LoginState.forgetPasswordLoading({
    @Default(true) bool isPasswordHidden,
    @Default(false) bool isChecked,
  }) = _ForgetPasswordLoading;

  const factory LoginState.forgetPasswordSuccess({
    @Default(true) bool isPasswordHidden,
    @Default(false) bool isChecked,
     String? message,
  }) = _ForgetPasswordSuccess;

  const factory LoginState.forgetPasswordError({
    AppExceptions? message,
    @Default(true) bool isPasswordHidden,
    @Default(false) bool isChecked,
  }) = _ForgetPasswordError;

  const factory LoginState.successOwner({
    required LoginModel data, @Default(true) bool isPasswordHidden,
    @Default(false) bool isChecked,
  }) = _SuccessOwner;
  const factory LoginState.roleLoaded({
    required UserRole role,
  @Default(true) bool isPasswordHidden,
  @Default(false) bool isChecked,
}) = _RoleLoaded;

}
