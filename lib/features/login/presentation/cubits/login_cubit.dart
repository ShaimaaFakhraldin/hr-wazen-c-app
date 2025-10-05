import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart' show BuildContext;
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/login/login.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._loginUseCase, this.localStorage)
    : super(const LoginState.initial());
  final LoginUseCase _loginUseCase;
  LocalStorage localStorage;

  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordHidden: !state.isPasswordHidden));
  }

  void toggleRememberMe() {
    emit(state.copyWith(isChecked: !state.isChecked));
  }

  Future<void> login(LoginFormModel loginForm,BuildContext context) async {
    emit(
      LoginState.loading(
        isPasswordHidden: state.isPasswordHidden,
        isChecked: state.isChecked,
      ),
    );

    try {
      final response = await _loginUseCase.execute(loginForm: loginForm);

      response.fold(
        (failure) {
          emit(
            LoginState.error(
              message: failure.message ?? context.l10n.unexpectedError,
              isPasswordHidden: state.isPasswordHidden,
              isChecked: state.isChecked,
            ),
          );
        },
        (success) {
          emit(
            LoginState.success(
              data: success,
              isPasswordHidden: state.isPasswordHidden,
              isChecked: state.isChecked,
            ),
          );
          saveToken(success);
        },
      );
    } catch (e) {
      emit(
        LoginState.error(
          message: e.toString(),
          isPasswordHidden: state.isPasswordHidden,
          isChecked: state.isChecked,
        ),
      );
    }
  }

  Future<void> saveToken(LoginModel data) async {
    if (state.isChecked) {
      await localStorage.save(StorageKeys.token, data.accessToken);
    }
  }
}
