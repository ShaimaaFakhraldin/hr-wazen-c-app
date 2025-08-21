import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/utilities/validation.dart';
import 'package:hr_wazen/features/login/presentation/cubits/login_cubit.dart';
import 'package:hr_wazen/features/login/presentation/cubits/login_state.dart';
import 'package:hr_wazen/shared/widgets/app_textfield.dart';

class PasswordField extends StatelessWidget {
  PasswordField ({super.key});
  final FocusNode passwordFocusNode = FocusNode();
  final TextEditingController passwordController = TextEditingController();



  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        return appTextField(
          hint: 'Enter your password',
          maxLines: 1,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          paddingIcon: AppDimens.x4s,
          obscureText: state.isPasswordHidden,
          controller: passwordController,
          obscuringCharacter: '*',
          validator: (value) => Validation.validateEmpty(
              passwordController.text, 'password'),
          focusNode: passwordFocusNode,
          endSuffix: state.isPasswordHidden
              ? const Icon(Icons.remove_red_eye_outlined, size:AppDimens.padding20)
              : const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FaIcon(FontAwesomeIcons.eyeSlash, size:AppDimens.x3s),
            ],
          ),
          onSuffixTap: () => context.read<LoginCubit>().togglePasswordVisibility(),
          onTap: () {},
        );
      },
    );
  }
}
