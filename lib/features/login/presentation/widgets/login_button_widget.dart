import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/routes/app_router.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/login/login.dart';
import 'package:hr_wazen/shared/buttons/primary_button.dart';
class LoginButtonWidget extends StatelessWidget {
  const LoginButtonWidget({
    required this.emailController,
    required this.passwordController,
    required this.formKey,
    required this.isLoading,super.key});
  final TextEditingController emailController ;
  final TextEditingController passwordController;
  final GlobalKey<FormState> formKey ;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
            builder: (context, state) {
            return  Center(
               child:PrimaryButton(
               onPressed: () =>_onLoginPressed(context),
               text: context.l10n.loginTitle,
               isLoading: isLoading
               ),);
        });
  }

  Future<void> _onLoginPressed(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      final email = emailController.text.trim();
      final password = passwordController.text.trim();

      await context.read<LoginCubit>().login(
        LoginFormModel(username: email, password: password),context
      );
    }
  }
}
