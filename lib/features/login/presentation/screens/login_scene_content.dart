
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
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical:16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Form(
                            key: formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Image.asset(
                                  Assets.images.logoArabic.path,
                                  fit: BoxFit.contain,
                                ),
                                const SizedBox(height: 16),
                                AppText(
                                  title:  'Welcome to Wazen',
                                  textAlign: TextAlign.center,
                                  fontSize: AppDimens.horizontalContentPadding,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.primary,
                                ),

                                const SizedBox(height: 24),
                                AppText(
                                  title: 'Email',
                                  //textAlign: TextAlign.right,
                                  fontSize: AppDimens.x4s,
                                  fontWeight: FontWeight.w500,
                                ),
                                const SizedBox(height: 8),
                                emailField(),
                                const SizedBox(height: 16),
                                AppText(
                                  title: 'password',
                                  style: const TextStyle(
                                    //color: AppColors.subTitleGray,
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FontStyle.normal,
                                      fontSize: 15),
                                ),
                                const SizedBox(height: 8),
                                passwordField(),
                                const SizedBox(height: 12),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Checkbox(value: false, onChanged: (_) {}),
                                        const Text('Remember me'),
                                      ],
                                    ),
                                    TextButton(
                                      onPressed: () {},
                                      child: const Text(
                                        'Forget Password ?',
                                        style: TextStyle(
                                          color: Color(0xFF00CDBE),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 20),
                                loginButton()
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )])

    );
  }
  Widget emailField() {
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
      controller: phoneController,
    );
  }

  Widget passwordField() {
      return BlocBuilder<LoginCubit, LoginState>(
        builder: (context, state) {
          return appTextField(
            hint: 'enter_your_password',
            maxLines: 1,
            floatingLabelBehavior: FloatingLabelBehavior.always,
            paddingIcon: 13,
            obscureText: state.isPasswordHidden,
            controller: passwordController,
            obscuringCharacter: '*',
            validator: (value) => Validation.validateEmpty(
                passwordController.text, 'password'),
            focusNode: passwordFocusNode,
            endSuffix: state.isPasswordHidden
                ? const Icon(Icons.remove_red_eye_outlined, size: 19)
                : const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FaIcon(FontAwesomeIcons.eyeSlash, size: 15),
              ],
            ),
            onSuffixTap: () => getIt<LoginCubit>()..togglePasswordVisibility(),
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
  Future<void> validateForm() async {
    if (formKey.currentState!.validate()) {
    }
  }
}
