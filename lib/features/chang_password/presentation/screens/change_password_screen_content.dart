part of 'change_password_screen.dart';

class ChangePasswordScreenContent extends StatelessWidget {
  ChangePasswordScreenContent({super.key});

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController passwordCurrentController =
      TextEditingController();
  final TextEditingController passwordNewController = TextEditingController();
  final TextEditingController passwordConfirmController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChangePasswordCubit, ChangePasswordState>(
      listener: (context, state) {
        state.maybeWhen(
          success: (_, _, _, _, _, _, _, _, _, _, _, _) {
            context.router.back();
            context.successToast(message: 'تم تحديث كلمه المرور بنجاح');
          },
          error: (_, _, _, _, _, _, _, _, _, _, _, _, message) {
            context.errorToast(
              message: message.message ?? context.l10n.unexpectedError,
            );
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          loading: (_, _, _, _, _, _, _, _, _, _, _, _) => true,
          orElse: () => false,
        );

        return Scaffold(
          backgroundColor: context.surface,
          body: MainScrollBody(
            header: SecondaryAppbar(title: context.l10n.security),
            mainView: BuildContent(
              formKey: formKey,
              passwordCurrentController: passwordCurrentController,
              passwordNewController: passwordNewController,
              passwordConfirmController: passwordConfirmController,
            ),
            onRefresh: () async {},
          ),
          bottomSheet: ConfirmButton(
            formKey: formKey,
            passwordCurrentController: passwordCurrentController,
            passwordNewController: passwordNewController,
            passwordConfirmController: passwordConfirmController,
            isLoading: isLoading,
          ),
        );
      },
    );
  }
}

class BuildContent extends StatelessWidget {
  const BuildContent({
    required this.formKey,
    required this.passwordCurrentController,
    required this.passwordNewController,
    required this.passwordConfirmController,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController passwordCurrentController;

  final TextEditingController passwordNewController;

  final TextEditingController passwordConfirmController;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChangePasswordCubit, ChangePasswordState>(
      builder: (context, state) {
        return ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(AppDimens.r3XL),
            topRight: Radius.circular(AppDimens.r3XL),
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
                  const SizedBox(height: AppDimens.r2XL),
                  InputField(
                    enabledBorderColor: Colors.transparent,
                    fillColor: const Color(0xFFF9F9FA),
                    hint: context.l10n.enterCurrentPassword,
                    suffix: InkWell(
                      onTap: () => context
                          .read<ChangePasswordCubit>()
                          .togglePasswordVisibility(),
                      child: Container(
                        padding: const EdgeInsets.all(11),
                        height: 15,
                        width: 15,
                        child: state.isPasswordHidden
                            ? Assets.svg.icEyeSlash.svg()
                            : const Icon(
                                Icons.remove_red_eye_outlined,
                                size: AppDimens.iL,
                                color: Color(0xFFA2A0A8),
                              ),
                      ),
                    ),
                    prefix: Container(
                      padding: const EdgeInsets.all(11),
                      height: 15,
                      width: 15,
                      child: Assets.svg.icLock.svg(),
                    ),
                    onChanged: context
                        .read<ChangePasswordCubit>()
                        .updateCurrentPassword,
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    obscuringCharacter: '*',
                    validator: (value) => Validation.validateEmpty(
                      passwordCurrentController.text,
                      '',
                      context,
                    ),
                    controller: passwordCurrentController,
                    obscureText: state.isPasswordHidden,
                    onTap: () {},
                  ),
                  const SizedBox(height: AppDimens.x4s),
                  InputField(
                    enabledBorderColor: Colors.transparent,
                    fillColor: const Color(0xFFF9F9F9),
                    hint: context.l10n.enterNewPassword,
                    suffix: InkWell(
                      onTap: () => context
                          .read<ChangePasswordCubit>()
                          .toggleNewPasswordVisibility(),
                      child: Container(
                        padding: const EdgeInsets.all(11),
                        height: 15,
                        width: 15,
                        child: state.isNewPasswordHidden
                            ? Assets.svg.icEyeSlash.svg()
                            : const Icon(
                                Icons.remove_red_eye_outlined,
                                size: AppDimens.iL,
                                color: Color(0xFFA2A0A8),
                              ),
                      ),
                    ),
                    prefix: Container(
                      padding: const EdgeInsets.all(11),
                      height: 15,
                      width: 15,
                      child: Assets.svg.icLock.svg(),
                    ),
                    onChanged: context
                        .read<ChangePasswordCubit>()
                        .updateNewPassword,
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    obscuringCharacter: '*',
                    validator: (value) => Validation.validateEmpty(
                      passwordNewController.text,
                      '',
                      context,
                    ),
                    controller: passwordNewController,
                    obscureText: state.isNewPasswordHidden,
                    onTap: () {},
                  ),
                  const SizedBox(height: AppDimens.x4s),
                  InputField(
                    fillColor: const Color(0xFFF9F9F9),
                    enabledBorderColor: Colors.transparent,

                    hint: context.l10n.enterConfirmPassword,
                    suffix: InkWell(
                      onTap: () => context
                          .read<ChangePasswordCubit>()
                          .toggleConfirmPasswordVisibility(),
                      child: Container(
                        padding: const EdgeInsets.all(11),
                        height: 15,
                        width: 15,
                        child: state.isConfirmPasswordHidden
                            ? Assets.svg.icEyeSlash.svg()
                            : const Icon(
                                Icons.remove_red_eye_outlined,
                                size: AppDimens.iL,
                                color: Color(0xFFA2A0A8),
                              ),
                      ),
                    ),
                    prefix: Container(
                      padding: const EdgeInsets.all(11),
                      height: 15,
                      width: 15,
                      child: Assets.svg.icLock.svg(),
                    ),
                    onChanged: context
                        .read<ChangePasswordCubit>()
                        .updateConfirmPassword,
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    obscuringCharacter: '*',
                    validator: (value) => Validation.validateEmpty(
                      passwordConfirmController.text,
                      '',
                      context,
                    ),
                    controller: passwordConfirmController,
                    obscureText: state.isConfirmPasswordHidden,
                    onTap: () {},
                  ),
                  const SizedBox(height: AppDimens.iL),
                  const ValidationContainer(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
