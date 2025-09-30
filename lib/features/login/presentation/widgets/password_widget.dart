import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/utilities/validation.dart';
import 'package:hr_wazen/features/login/presentation/cubits/login_cubit.dart';
import 'package:hr_wazen/features/login/presentation/cubits/login_state.dart';
import 'package:hr_wazen/shared/shared.dart';
import 'package:hr_wazen/shared/widgets/app_textfield.dart';

class PasswordField extends StatelessWidget {
  PasswordField({required this.controller, super.key});

  final TextEditingController controller;
  final FocusNode passwordFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        return InputField(
          hint: context.l10n.enterYourPassword,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          obscureText: state.isPasswordHidden,
          controller: controller,
          obscuringCharacter: '*',
          validator: (value) =>
              Validation.validateEmpty(controller.text, '', context),
          suffix: InkWell(
            onTap: () => context.read<LoginCubit>().togglePasswordVisibility(),
            child: state.isPasswordHidden
                ? const Icon(
                    Icons.remove_red_eye_outlined,
                    size: AppDimens.padding20,
                  )
                : const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FaIcon(FontAwesomeIcons.eyeSlash, size: AppDimens.x3s),
                    ],
                  ),
          ),
          onTap: () {},
        );
      },
    );
  }
}
