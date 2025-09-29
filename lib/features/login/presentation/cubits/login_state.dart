import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/login/data/models/login_model.dart';

part 'login_state.freezed.dart';

@freezed
class LoginState with _$LoginState {
  const factory LoginState.initial({
    @Default(true) bool isPasswordHidden,
    @Default(false) bool isChecked,
  }) = _Initial;

  const factory LoginState.loading({
    @Default(true) bool isPasswordHidden,
    @Default(false) bool isChecked,
  }) = _Loading;

  const factory LoginState.success({
    @Default(true) bool isPasswordHidden,
    @Default(false) bool isChecked,
    required LoginModel data,
  }) = _Success;

  const factory LoginState.error({
    @Default(true) bool isPasswordHidden,
    @Default(false) bool isChecked,
    required String message,
  }) = _Error;
}
