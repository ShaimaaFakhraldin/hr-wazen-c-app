
part of 'login_scene.dart';
class _LoginSceneContent extends StatefulWidget {
  const _LoginSceneContent({super.key});

  @override
  State<_LoginSceneContent> createState() => _LoginSceneContentState();
}

class _LoginSceneContentState extends State<_LoginSceneContent> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  dynamic phoneValidation;
  //bool _passwordVisible = true;
  int counterLoginTime = 0;
  String? language;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: BlocConsumer<LoginCubit, LoginState>(
            listener: (context, state) {
              state.maybeWhen(
                success: (isPasswordHidden, isChecked, data) {
                  // ✅ لو الـ login نجح
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Login successful")),
                  );
                  // ممكن تعمل navigation هنا
                  // context.router.replace(const HomeRoute());
                },
                error: (isPasswordHidden, isChecked, message) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(message)),
                  );
                },
                orElse: () {},
              );
            },
            builder: (context, state) {
              final cubit = context.read<LoginCubit>();

              // معرفة لو في loading
              final isLoading = state.maybeWhen(
                loading: (_, __) => true,
                orElse: () => false,
              );
              return Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      Assets.images.onboarding.path,
                      fit: BoxFit.cover,
                    ),
                    SafeArea(
                      child: Center(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(
                              horizontal: AppDimens.x2s,
                              vertical: AppDimens.x3s),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(AppDimens.x2s),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(
                                      AppDimens.x3s),
                                ),
                                child: Form(
                                  key: formKey,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment
                                        .stretch,
                                    children: [
                                      Image.asset(
                                        Assets.images.logoArabic.path,
                                        fit: BoxFit.contain,
                                      ),
                                      const SizedBox(height: AppDimens.x3s),
                                      Text(
                                        context.l10n.welcomMsg,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: AppDimens
                                              .horizontalContentPadding,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.primary,),

                                      ),

                                      const SizedBox(height: AppDimens.x2s),
                                      Text(
                                          context.l10n.email,
                                          style: const TextStyle(
                                            fontSize: AppDimens.x4s,
                                            fontWeight: FontWeight.w500,
                                          )

                                      ),
                                      const SizedBox(height: AppDimens.x5s),
                                      EmailField(controller: emailController),
                                      const SizedBox(height: AppDimens.x3s),
                                      Text(
                                        context.l10n.password,
                                        style: const TextStyle(
                                          //color: AppColors.subTitleGray,
                                            fontWeight: FontWeight.w500,
                                            fontStyle: FontStyle.normal,
                                            fontSize: 15),
                                      ),
                                      const SizedBox(height: AppDimens.x5s),
                                      PasswordField(controller: passwordController),
                                      const SizedBox(height: AppDimens.x4s),
                                      const Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .spaceBetween,
                                        children: [
                                          RememberMe(),
                                          ForgetPasswordTxt()
                                        ],
                                      ),

                                      const SizedBox(
                                          height: AppDimens.padding20),
                                      loginButton(cubit, isLoading)
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  ]);
            })

    );
  }


  Widget loginButton(LoginCubit cubit, bool isLoading) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.x3s),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isLoading) const CircularProgressIndicator() else AppButton(
            key: UniqueKey(),
            onPressed: validateForm,
            title: 'LogIn',
          ),
        ],
      ),
    );
  }
  Future<void> validateForm() async {
    if (formKey.currentState!.validate()) {
      final email = emailController.text.trim();
      final password = passwordController.text.trim();

      await context.read<LoginCubit>().login(
        LoginFormEntity(username: email, password: password),
      );
    }
  }



}

class ForgetPasswordTxt extends StatelessWidget {
 const ForgetPasswordTxt({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      // alignment: AlignmentDirectional.centerEnd,
      child: GestureDetector(
        onTap: () {
        },
        child: const Text(
          'Forget Password',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: AppDimens.x4s,
          ),

        ),
      ),
    );

  }
}
class RememberMe extends StatelessWidget {
  const RememberMe({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
      return Row(
      children: [
        Checkbox(value: state.isChecked,
            onChanged: (_) {
              context.read<LoginCubit>().toggleRememberMe();
            } ),
        const Text('Remember me'),
      ],
    );
  },
  );
}
}
class EmailField extends StatelessWidget {
   EmailField({required this.controller, super.key});
  final TextEditingController controller;
  bool startPhoneValidation = false;
  final FocusNode mobileNumberFocusNode = FocusNode();
 // final TextEditingController phoneController = TextEditingController();



  @override
  Widget build(BuildContext context) {
    return appTextField(
      paddingIcon: 13,
      hint: 'Enter your email',
      validator: (email) => Validation.validateEmail(value: email, context: context),

      floatingLabelBehavior: FloatingLabelBehavior.always,
      onChanged: (String? value) {
        if (value == null || value.trim().isEmpty) {
          startPhoneValidation = false;
        } else {
          startPhoneValidation = true;
        }
      },
      focusNode: mobileNumberFocusNode,
      controller: controller,
    );
  }
}
class PasswordField extends StatelessWidget {
   PasswordField({super.key, required this.controller});
  final TextEditingController controller;
  final FocusNode passwordFocusNode = FocusNode();
  // final TextEditingController passwordController = TextEditingController();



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
          controller: controller,
          obscuringCharacter: '*',
          validator: (value) => Validation.validateEmpty(
              controller.text, 'password'),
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


