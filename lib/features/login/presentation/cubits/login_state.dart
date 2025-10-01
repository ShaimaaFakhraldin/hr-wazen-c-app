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
    required LoginModel data, @Default(true) bool isPasswordHidden,
    @Default(false) bool isChecked,
  }) = _Success;

  const factory LoginState.error({
    required String message, @Default(true) bool isPasswordHidden,
    @Default(false) bool isChecked,
  }) = _Error;
}
