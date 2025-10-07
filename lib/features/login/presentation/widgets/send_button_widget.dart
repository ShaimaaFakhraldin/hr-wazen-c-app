import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_udid/flutter_udid.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/login/login.dart';
import 'package:hr_wazen/shared/buttons/primary_button.dart';
class SendButtonWidget extends StatelessWidget {
  const SendButtonWidget({
    required this.emailController,
    required this.formKey,
    required this.isLoading,super.key});
  final TextEditingController emailController ;
  final GlobalKey<FormState> formKey ;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
            builder: (context, state) {
            return  Center(
               child:PrimaryButton(
               onPressed: () =>_onPressed(context),
               text: context.l10n.send,
               isLoading: isLoading
               ),);
        });
  }

  Future<void> _onPressed(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      final email = emailController.text.trim();
      await context.read<LoginCubit>().forgetPassword(
          ForgetPasswordFormModel(email: email,
           deviceIp:"d072d3502e687a5f20c9080c4296842a60b5bf9f697a0e902d4bb9b539351e56"
            //deviceIp:await FlutterUdid.consistentUdid
          ));
    }
  }
}
