import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/chang_password/chang_password.dart';
import 'package:hr_wazen/features/chang_password/data/models/change_password_form.dart';
import 'package:hr_wazen/features/chang_password/domain/use_cases/owner_change_password_usecase.dart';
import 'package:injectable/injectable.dart';

@injectable
class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  ChangePasswordCubit(this._changePasswordUseCase, this._ownerChangePasswordUsecase)
      : super(const ChangePasswordState.initial());
  final ChangePasswordUseCase _changePasswordUseCase;
  final OwnerChangePasswordUsecase _ownerChangePasswordUsecase;

  Future<void> setNewPassword(NewPasswordModel newPassword,BuildContext context)
  async {
    emit(
       ChangePasswordState.loading(
        isPasswordHidden: state.isPasswordHidden,
        isNewPasswordHidden:state.isNewPasswordHidden,
        isConfirmPasswordHidden:state.isConfirmPasswordHidden
      ),
    );

    try {
      final response = await _changePasswordUseCase
                      .execute(newPassword: newPassword);

      response.fold(
            (failure) {
          emit(
            ChangePasswordState.error(
              message: failure,
                isPasswordHidden: state.isPasswordHidden,
                isNewPasswordHidden:state.isNewPasswordHidden,
                isConfirmPasswordHidden:state.isConfirmPasswordHidden
            ),
          );
        },
            (success) {
          emit(
            ChangePasswordState.success(
              message: success.message,
                isPasswordHidden: state.isPasswordHidden,
                isNewPasswordHidden:state.isNewPasswordHidden,
                isConfirmPasswordHidden:state.isConfirmPasswordHidden
            ),
          );
        },
      );
    } catch (e) {
      emit(
        ChangePasswordState.error(
            message: AppExceptions(message:e.toString()),
            isPasswordHidden: state.isPasswordHidden,
            isNewPasswordHidden:state.isNewPasswordHidden,
            isConfirmPasswordHidden:state.isConfirmPasswordHidden
        ),
      );
    }
  }

  Future<void> setOwnerNewPassword(ChangePasswordForm newPassword,BuildContext context)
  async {
    emit(
      ChangePasswordState.loading(
          isPasswordHidden: state.isPasswordHidden,
          isNewPasswordHidden:state.isNewPasswordHidden,
          isConfirmPasswordHidden:state.isConfirmPasswordHidden
      ),
    );

    try {
      final response = await _ownerChangePasswordUsecase
          .execute(newPassword: newPassword);

      response.fold(
            (failure) {
          emit(
            ChangePasswordState.error(
                message: failure,
                isPasswordHidden: state.isPasswordHidden,
                isNewPasswordHidden:state.isNewPasswordHidden,
                isConfirmPasswordHidden:state.isConfirmPasswordHidden
            ),
          );
        },
            (success) {
          emit(
            ChangePasswordState.success(
                isPasswordHidden: state.isPasswordHidden,
                isNewPasswordHidden:state.isNewPasswordHidden,
                isConfirmPasswordHidden:state.isConfirmPasswordHidden
            ),
          );
        },
      );
    } catch (e) {
      emit(
        ChangePasswordState.error(
            message: AppExceptions(message:e.toString()),
            isPasswordHidden: state.isPasswordHidden,
            isNewPasswordHidden:state.isNewPasswordHidden,
            isConfirmPasswordHidden:state.isConfirmPasswordHidden
        ),
      );
    }
  }



  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordHidden: !state.isPasswordHidden));
  }
  void toggleNewPasswordVisibility() {
    emit(state.copyWith(isNewPasswordHidden: !state.isNewPasswordHidden));
  }
  void toggleConfirmPasswordVisibility() {
    emit(state.copyWith(isConfirmPasswordHidden: !state.isConfirmPasswordHidden));
  }
  void updateCurrentPassword(String value) {
    emit(state.copyWith(currentPassword: value));
  }

  void updateNewPassword(String value) {
    emit(state.copyWith(
      newPassword: value,
      hasMinLength: value.length >= 8,
      hasUppercase: value.contains(RegExp(r'[A-Z]')),
      hasLowerCase: value.contains(RegExp(r'[a-z]')),
      hasNumber: value.contains(RegExp(r'[0-9]')),
      hasSpecialChar :value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>_\-]')),
      passwordsMatch: value == state.confirmPassword,
    ));
  }

  void updateConfirmPassword(String value) {
    emit(state.copyWith(
      confirmPassword: value,
      passwordsMatch: value == state.newPassword,
    ));
  }
}

