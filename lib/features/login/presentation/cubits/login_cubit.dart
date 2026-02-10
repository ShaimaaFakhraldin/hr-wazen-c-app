import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart' show BuildContext;
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/login/login.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._loginUseCase, this.localStorage,
      this._signInUseCase,
      this._forgetPasswordUseCase
      ,this._ownerLoginUseCase)
    : super(const LoginState.initial());
  final LoginUseCase _loginUseCase;
  final ForgetPasswordUseCase _forgetPasswordUseCase;
  final SignInUseCase _signInUseCase;
  final OwnerLoginUseCase _ownerLoginUseCase;
  final LocalStorage localStorage;
  UserRole currentRole = UserRole.owner;


  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordHidden: !state.isPasswordHidden));
  }

  void toggleRememberMe() {
    emit(state.copyWith(isChecked: !state.isChecked));
  }

  Future<void> login(LoginFormModel loginForm, BuildContext context) async {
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
        (success) async {
          emit(
            LoginState.success(
              data: success,
              isPasswordHidden: state.isPasswordHidden,
              isChecked: state.isChecked,
            ),
          );
        // await saveToken(success);
        },
      );
    } catch (e) {
      emit(
        LoginState.error(
          message: AppExceptions(message: e.toString()),
          isPasswordHidden: state.isPasswordHidden,
          isChecked: state.isChecked,
        ),
      );
    }
  }
  Future<void> signIn(LoginFormModel loginForm ) async {
    emit(
      LoginState.loading(
        isPasswordHidden: state.isPasswordHidden,
        isChecked: state.isChecked,
      ),
    );

    try {
      final response = await _signInUseCase.execute(loginForm: loginForm);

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

         (success) async {
                await saveToken(success, loginForm);
          emit(
            LoginState.success(
              data: success,
              isPasswordHidden: state.isPasswordHidden,
              isChecked: state.isChecked,
            ),
          );
          // await saveToken(success,loginForm);
        },
      );
    } catch (e) {
      emit(
        LoginState.error(
          message: AppExceptions(message: e.toString()),
          isPasswordHidden: state.isPasswordHidden,
          isChecked: state.isChecked,
        ),
      );
    }
  }

  Future<void> saveToken(LoginModel loginModel,LoginFormModel loginForm) async {
    await localStorage.save(StorageKeys.token, loginModel.accessToken);
    await localStorage.save(StorageKeys.userRole, loginModel.data?.role);
    await localStorage.save(StorageKeys.loginType, loginModel.loginType);
    await localStorage.save(StorageKeys.allowToggle,
        loginModel.data?.allow_toggle);
    await localStorage.save(StorageKeys.email, loginForm.username);
    await localStorage.save(StorageKeys.password, loginForm.password);
    await localStorage.save(
      StorageKeys.currentUser,
      jsonEncode(loginModel.data?.toJson()),
    );
    if (state.isChecked) {
      await localStorage.save(StorageKeys.isLogged, 'Logged');
    }
  }

  Future<void> forgetPassword(ForgetPasswordFormModel form) async {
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
          print("Error Message: ${failure.message}");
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
              message: success.message
            ),
          );
        },
      );
    } catch (e) {
      emit(
        LoginState.forgetPasswordError(
          message:AppExceptions(message: e.toString()),
          isPasswordHidden: state.isPasswordHidden,
          isChecked: state.isChecked,
        ),
      );
    }
  }

  Future<void> loginOwner(LoginFormModel loginForm)
  async {
    emit(
      LoginState.loading(
        isPasswordHidden: state.isPasswordHidden,
        isChecked: state.isChecked,
      ),
    );

    try {
      final response = await _ownerLoginUseCase.execute(loginForm: loginForm);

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
            (success) async {
          emit(
            LoginState.successOwner(
              data: success,
              isPasswordHidden: state.isPasswordHidden,
              isChecked: state.isChecked,
            ),
          );
        // await saveToken(success);
        },
      );
    } catch (e) {
      emit(
        LoginState.error(
          message: AppExceptions(message: e.toString()),
          isPasswordHidden: state.isPasswordHidden,
          isChecked: state.isChecked,
        ),
      );
    }
  }

  Future<void> switchRole(UserRole targetRole) async {
    if (targetRole == currentRole) return;

    emit(const LoginState.loading());

    try {
      final loginForm=LoginFormModel(
          username:await localStorage.get(StorageKeys.email)
          ,password: await localStorage.get(StorageKeys.password),
           login_type: targetRole.name);
      final result = await _signInUseCase.execute(loginForm: loginForm);

      result.fold(
            (failure) =>
            emit(LoginState.error(message: failure)),
            (data) async {
          // await localStorage.save(
          //   StorageKeys.token,
          //   data.token,
          // );
          // await localStorage.save(
          //   StorageKeys.userRole,
          //   targetRole.name,
          // );
              await saveToken(data,loginForm);

            currentRole = targetRole;

          emit(LoginState.success(
            data: data,
            isPasswordHidden: state.isPasswordHidden,
            isChecked: state.isChecked,
          ),);
        },
      );
    } catch (e) {
      emit(
        LoginState.error(
         message: AppExceptions(message: e.toString()),
        ),
      );
    }
  }


  // ================= LOAD ROLE =================

  Future<void> loadCurrentRole() async {
    final role = await localStorage.get(StorageKeys.loginType);
    currentRole =
    role == 'employee' ? UserRole.employee : UserRole.owner;

    emit(LoginState.roleLoaded(role: currentRole));
  }

}
