import 'package:bloc/bloc.dart';
import 'package:hr_wazen/core/local/local_storage.dart';
import 'package:hr_wazen/core/local/storage_keys.dart';
import 'package:hr_wazen/features/login/data/models/login_entity.dart';
import 'package:hr_wazen/features/login/data/models/login_form_entity.dart';
import 'package:hr_wazen/features/login/domain/use_cases/login_use_case.dart';
import 'package:hr_wazen/features/login/presentation/cubits/login_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._loginUseCase,this.localStorage) : super(const LoginState.initial());
  final LoginUseCase _loginUseCase;
   LocalStorage localStorage;

  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordHidden: !state.isPasswordHidden));
  }

  void toggleRememberMe() {
    emit(state.copyWith(isChecked: !state.isChecked));
  }

  Future<void> login(LoginFormEntity loginForm) async {
    emit(LoginState.loading(
      isPasswordHidden: state.isPasswordHidden,
      isChecked: state.isChecked,
    ));

    try {
      final response = await _loginUseCase.execute(loginForm: loginForm);

      response.fold(
            (failure) {
          emit(LoginState.error(
            message: failure.message ?? 'Unexpected error',
            isPasswordHidden: state.isPasswordHidden,
            isChecked: state.isChecked,
          ));
        },
            (data) {
          emit(LoginState.success(
            data: data,
            isPasswordHidden: state.isPasswordHidden,
            isChecked: state.isChecked,
          ));
           saveToken(data);
            },
      );
    } catch (e) {
      emit(LoginState.error(
        message: e.toString(),
        isPasswordHidden: state.isPasswordHidden,
        isChecked: state.isChecked,
      ));
    }
  }

  Future<void> saveToken(LoginEntity data) async {
    await localStorage.save(StorageKeys.token, data.accessToken);

  }}
