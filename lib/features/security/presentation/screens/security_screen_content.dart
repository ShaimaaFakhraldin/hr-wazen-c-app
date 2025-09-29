part of 'security_screen.dart';

class SecurityScreenContent extends StatelessWidget {
  SecurityScreenContent({super.key});
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.surface,
      body: MainBody(
        header: const SecondaryAppbar(title: 'Privacy Security'),
        mainView: _buildContent(formKey: formKey),
      ),
      bottomSheet: ConfirmButton(formKey: formKey),
    );
  }
}

class _buildContent extends StatelessWidget {
  const _buildContent({required this.formKey, super.key});
  final GlobalKey<FormState> formKey;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(AppDimens.spaceLarge),
          topRight: Radius.circular(AppDimens.spaceLarge),
        ),

        child: Container(
          color: Colors.white,
          width: context.screenWidth,
          padding: const EdgeInsets.all(16),

          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: AppDimens.padding20),
                InputField(
                  fillColor: const Color(0xFFF9F9F9),
                  hint: 'Enter your current password',
                  suffix: Container(
                    padding: const EdgeInsets.all(11),
                    height: 15,
                    width: 15,
                    child: Assets.svg.icEyeSlash.svg(),
                  ),
                  prefix: Container(
                    padding: const EdgeInsets.all(11),
                    height: 15,
                    width: 15,
                    child: Assets.svg.icLock.svg(),
                  ),
                ),
                // PasswordCurrentField(),
                const SizedBox(height: AppDimens.x4s),
                InputField(
                  fillColor: const Color(0xFFF9F9F9),
                  hint: 'Enter your new password',
                  suffix: Container(
                    padding: const EdgeInsets.all(11),
                    height: 15,
                    width: 15,
                    child: Assets.svg.icEyeSlash.svg(),
                  ),
                  prefix: Container(
                    padding: const EdgeInsets.all(11),
                    height: 15,
                    width: 15,
                    child: Assets.svg.icLock.svg(),
                  ),
                ),
                // PasswordNewField(),
                const SizedBox(height: AppDimens.x4s),
                InputField(
                  fillColor: const Color(0xFFF9F9F9),
                  hint: 'Confirm your new password',
                  suffix: Container(
                    padding: const EdgeInsets.all(11),
                    height: 15,
                    width: 15,
                    child: Assets.svg.icEyeSlash.svg(),
                  ),
                  prefix: Container(
                    padding: const EdgeInsets.all(11),
                    height: 15,
                    width: 15,
                    child: Assets.svg.icLock.svg(),
                  ),
                ),
                // PasswordConfirmField(),
                const SizedBox(height: AppDimens.iconL),
                const ValidationContainer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class PasswordCurrentField extends StatelessWidget {
  PasswordCurrentField({super.key});
  final TextEditingController passwordCurrentController =
      TextEditingController();
  final FocusNode passwordCurrentFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SecurityCubit, SecurityState>(
      builder: (context, state) {
        return appTextField(
          hint: 'Enter your current password',
          maxLines: 1,
          onChanged: context.read<SecurityCubit>().updateCurrentPassword,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          // fillColor: AppColors.grayBackground,
          paddingIcon: AppDimens.x4s,
          obscureText: state.isPasswordHidden,
          controller: passwordCurrentController,
          obscuringCharacter: '*',
          validator: (value) => Validation.validateEmpty(
            passwordCurrentController.text,
            'password',context
          ),
          focusNode: passwordCurrentFocusNode,
          icon: const Icon(
            Icons.lock,
            size: AppDimens.iconL,
            color: Color(0xFFA2A0A8),
          ),
          endSuffix: state.isPasswordHidden
              ? const Icon(
                  Icons.remove_red_eye_outlined,
                  size: AppDimens.iconL,
                  color: Color(0xFFA2A0A8),
                )
              : const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FaIcon(
                      FontAwesomeIcons.eyeSlash,
                      size: AppDimens.padding20,
                      color: Color(0xFFA2A0A8),
                    ),
                  ],
                ),
          onSuffixTap: () =>
              context.read<SecurityCubit>().togglePasswordVisibility(),
          onTap: () {},
        );
      },
    );
  }
}

class PasswordNewField extends StatelessWidget {
  PasswordNewField({super.key});
  final TextEditingController passwordNewController = TextEditingController();
  final FocusNode passwordNewFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SecurityCubit, SecurityState>(
      builder: (context, state) {
        return appTextField(
          hint: 'Enter your new password',
          maxLines: 1,
          onChanged: context.read<SecurityCubit>().updateNewPassword,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          paddingIcon: AppDimens.x4s,
          obscureText: state.isNewPasswordHidden,
          controller: passwordNewController,
          obscuringCharacter: '*',
          validator: (value) =>
              Validation.validateEmpty(passwordNewController.text, 'password'
              ,context),
          focusNode: passwordNewFocusNode,
          icon: const Icon(
            Icons.lock,
            size: AppDimens.iconL,
            color: Color(0xFFA2A0A8),
          ),
          endSuffix: state.isNewPasswordHidden
              ? const Icon(
                  Icons.remove_red_eye_outlined,
                  size: AppDimens.iconL,
                  color: Color(0xFFA2A0A8),
                )
              : const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FaIcon(
                      FontAwesomeIcons.eyeSlash,
                      size: AppDimens.padding20,
                      color: Color(0xFFA2A0A8),
                    ),
                  ],
                ),
          onSuffixTap: () =>
              context.read<SecurityCubit>().toggleNewPasswordVisibility(),
          onTap: () {},
        );
      },
    );
  }
}

class PasswordConfirmField extends StatelessWidget {
  PasswordConfirmField({super.key});
  final TextEditingController passwordConfirmController =
      TextEditingController();
  final FocusNode passwordConfirmFocusNode = FocusNode();
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SecurityCubit, SecurityState>(
      builder: (context, state) {
        return appTextField(
          hint: 'Confirm your new password',
          maxLines: 1,
          onChanged: context.read<SecurityCubit>().updateConfirmPassword,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          paddingIcon: AppDimens.x4s,
          obscureText: state.isConfirmPasswordHidden,
          controller: passwordConfirmController,
          obscuringCharacter: '*',
          validator: (value) => Validation.validateEmpty(
            passwordConfirmController.text,
            'password',context
          ),
          focusNode: passwordConfirmFocusNode,
          icon: const Icon(
            Icons.lock,
            size: AppDimens.iconL,
            color: Color(0xFFA2A0A8),
          ),
          endSuffix: state.isConfirmPasswordHidden
              ? const Icon(
                  Icons.remove_red_eye_outlined,
                  size: AppDimens.iconL,
                  color: Color(0xFFA2A0A8),
                )
              : const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FaIcon(
                      FontAwesomeIcons.eyeSlash,
                      size: AppDimens.padding20,
                      color: Color(0xFFA2A0A8),
                    ),
                  ],
                ),
          onSuffixTap: () =>
              context.read<SecurityCubit>().toggleConfirmPasswordVisibility(),
          onTap: () {},
        );
      },
    );
  }
}
