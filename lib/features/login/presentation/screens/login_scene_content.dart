part of 'login_scene.dart';

class _LoginSceneContent extends StatefulWidget {
  const _LoginSceneContent({super.key});

  @override
  State<_LoginSceneContent> createState() => _LoginSceneContentState();
}

class _LoginSceneContentState extends State<_LoginSceneContent> {
  final FocusNode mobileNumberFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  dynamic phoneValidation;
  bool startPhoneValidation = false;
  //bool _passwordVisible = true;
  int counterLoginTime = 0;
  bool isRememberMe = false;
  String? language;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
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
                  vertical: AppDimens.x3s,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppDimens.x2s),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(AppDimens.x3s),
                      ),
                      child: Form(
                        key: formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Assets.images.companyLogo.image(
                              fit: BoxFit.fill,
                            ),
                            // Image.asset(
                            //   Assets.images.logoArabic.path,
                            //   fit: BoxFit.contain,
                            // ),
                            const SizedBox(height: AppDimens.x3s),
                            Text(
                              context.l10n.welcomMsg,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: AppDimens.horizontalContentPadding,
                                fontWeight: FontWeight.w500,
                                color: AppColors.lightPrimary,
                              ),
                            ),

                            const SizedBox(height: AppDimens.x2s),
                            Text(
                              context.l10n.email,
                              style: const TextStyle(
                                fontSize: AppDimens.x4s,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: AppDimens.x5s),
                            emailField(),
                            const SizedBox(height: AppDimens.x3s),
                            Text(
                              context.l10n.password,
                              style: const TextStyle(
                                //color: AppColors.subTitleGray,
                                fontWeight: FontWeight.w500,
                                fontStyle: FontStyle.normal,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(height: AppDimens.x5s),
                            passwordField(),
                            const SizedBox(height: AppDimens.x4s),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [rememberMe(), forgetPasswordTxt()],
                            ),

                            const SizedBox(height: AppDimens.padding20),
                            loginButton(),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget emailField() {
    return appTextField(
      paddingIcon: 13,
      hint: 'Enter your email',
      validator: (email) =>
          Validation.validateEmail(value: email, context: context),

      floatingLabelBehavior: FloatingLabelBehavior.always,
      onChanged: (String? value) {
        if (value == null || value.trim().isEmpty) {
          startPhoneValidation = false;
        } else {
          startPhoneValidation = true;
        }
      },
      focusNode: mobileNumberFocusNode,
      controller: phoneController,
    );
  }

  Widget passwordField() {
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
          validator: (value) =>
              Validation.validateEmpty(passwordController.text, 'password'),
          focusNode: passwordFocusNode,
          endSuffix: state.isPasswordHidden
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
          onSuffixTap: () =>
              context.read<LoginCubit>().togglePasswordVisibility(),
          onTap: () {},
        );
      },
    );
  }

  Widget loginButton() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.x3s),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppButton(
            key: UniqueKey(),
            onPressed: validateForm,
            title: 'LogIn',
          ),
        ],
      ),
    );
  }

  validateForm() {
    context.pushRoute(const HomeRoute());
    // if (formKey.currentState!.validate()) {}
  }

  Widget rememberMe() {
    return Row(
      children: [
        Checkbox(
          value: isRememberMe,
          onChanged: (_) {
            setState(() {
              isRememberMe = !isRememberMe;
            });
          },
        ),
        const Text('Remember me'),
      ],
    );
  }

  Widget forgetPasswordTxt() {
    return Align(
      // alignment: AlignmentDirectional.centerEnd,
      child: GestureDetector(
        onTap: () {},
        child: const Text(
          'Forget Password',
          style: TextStyle(
            color: AppColors.lightPrimary,
            fontSize: AppDimens.x4s,
          ),
        ),
      ),
    );
  }
}
