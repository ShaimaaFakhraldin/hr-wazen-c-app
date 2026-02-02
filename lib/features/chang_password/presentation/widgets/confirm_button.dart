import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendance_cubit.dart';
import 'package:hr_wazen/features/chang_password/chang_password.dart';
import 'package:hr_wazen/features/chang_password/data/models/change_password_form.dart';
import 'package:hr_wazen/shared/buttons/primary_button.dart';



class ConfirmButton extends StatelessWidget {
  const ConfirmButton({required this.formKey,
    required this.passwordCurrentController,
    required this.passwordConfirmController,
    required this.passwordNewController,
    required this.isLoading,
    super.key});

  final GlobalKey<FormState> formKey;
  final TextEditingController passwordCurrentController ;
  final TextEditingController passwordNewController ;
  final TextEditingController passwordConfirmController ;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChangePasswordCubit, ChangePasswordState>(
        builder: (context, state) {
          return   Container(
      width: double.infinity,
            margin: const EdgeInsets.only(bottom: AppDimens.x2s),

            padding: const EdgeInsets.symmetric(
              horizontal: AppDimens.x3s, vertical: AppDimens.x3s,),
            child: PrimaryButton(
                key: UniqueKey(),
                onPressed: () => _onPressed(context),
                text: context.l10n.confirm,
                isLoading: isLoading
      ),
      );
        }
        );
  }

  Future<void> _onPressed(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      final current = passwordCurrentController.text.trim();
      final newPass = passwordNewController.text.trim();
      final confirm = passwordConfirmController.text.trim();


    final user=context.read<AttendanceCubit>().userModel;
    user.role=='employee' ?
      await context.read<ChangePasswordCubit>().setNewPassword(
       NewPasswordModel(currentPassword: current,password: newPass
                        , passwordConfirmation: confirm)
          ,context
      ):
    await context.read<ChangePasswordCubit>().setOwnerNewPassword(
        ChangePasswordForm(currentPassword: current,newPassword: newPass
            , newPasswordConfirmation: confirm)
        ,context
    );
    }
  }
}
