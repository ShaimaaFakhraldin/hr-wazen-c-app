import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart' show BuildContext;
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/login/domain/use_cases/forget_password_use_case.dart';
import 'package:hr_wazen/features/login/login.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._loginUseCase, this.localStorage,this._forgetPasswordUseCase)
    : super(const LoginState.initial());
  final LoginUseCase _loginUseCase;
  final ForgetPasswordUseCase _forgetPasswordUseCase;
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
              message: failure,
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
          message: AppExceptions(message:e.toString()),
          isPasswordHidden: state.isPasswordHidden,
          isChecked: state.isChecked,
        ),
      );
    }
  }

  Future<void> saveToken(LoginModel loginModel) async {
    await localStorage.save(StorageKeys.token, loginModel.accessToken);
    final token = await getIt<LocalStorage>().get(StorageKeys.token);
    //await localStorage.save(StorageKeys.currentUser, loginModel.data?.toJson());
    if (state.isChecked) {
      await localStorage.save(StorageKeys.isLogged, 'Logged');
    }
  }

  Future<void> forgetPassword(ForgetPasswordFormModel form)
  async {
    emit(
      LoginState.forgetPasswordLoading(
        isPasswordHidden: state.isPasswordHidden,
        isChecked: state.isChecked,
      ),
    );

    try {
      final response = await _forgetPasswordUseCase.execute(form: form);

      response.fold(
            (failure) {
          emit(
            LoginState.forgetPasswordError(
              message: failure,
              isPasswordHidden: state.isPasswordHidden,
              isChecked: state.isChecked,
            ),
          );
        },
            (success) {
          emit(
            LoginState.forgetPasswordSuccess(
              isPasswordHidden: state.isPasswordHidden,
              isChecked: state.isChecked,
            ),
          );
        },
      );
    } catch (e) {
      emit(
        LoginState.error(
          message: AppExceptions(message:e.toString()),
          isPasswordHidden: state.isPasswordHidden,
          isChecked: state.isChecked,
        ),
      );
    }
  }
}
