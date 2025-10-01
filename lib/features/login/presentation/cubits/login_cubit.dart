import 'package:bloc/bloc.dart';
import 'package:hr_wazen/core/local/local_storage.dart';
import 'package:hr_wazen/core/local/storage_keys.dart';

// TODO  Just use import import 'package:hr_wazen/features/login/login.dart';';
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

  Future<void> login(LoginFormModel loginForm) async {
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
              /// TODO send key of translation only  to use in UI to support multi languages
              message: failure.message ?? 'Unexpected error',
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
