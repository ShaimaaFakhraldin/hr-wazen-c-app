
part of 'login_scene.dart';
class _LoginSceneContent extends StatefulWidget {
  const _LoginSceneContent();

  @override
  State<_LoginSceneContent> createState() => _LoginSceneContentState();
}

class _LoginSceneContentState extends State<_LoginSceneContent> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  dynamic phoneValidation;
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
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Login successful')),
                  );
                  //   navigation
                  context.router.replace(const HomeRoute());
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
              final isLoading = state.maybeWhen(
                loading: (_, _) => true,
                orElse: () => false,
              );
              return Stack(
                  fit: StackFit.expand,
                  children: [
                    Assets.images.onboarding.image(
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
                                      Assets.images.companyLogo.image(
                                        fit: BoxFit.fill,
                                      ),
                                      const SizedBox(height: AppDimens.x3s),
                                      Text(
                                        context.l10n.welcomMsg,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: AppDimens
                                              .horizontalContentPadding,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.lightPrimary,),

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
                                      PasswordField
                                        (controller:passwordController),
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
