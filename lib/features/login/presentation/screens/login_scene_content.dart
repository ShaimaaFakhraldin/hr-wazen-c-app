part of 'login_scene.dart';

class _LoginSceneContent extends StatefulWidget {
  const _LoginSceneContent();

  @override
  State<_LoginSceneContent> createState() => _LoginSceneContentState();
}

class _LoginSceneContentState extends State<_LoginSceneContent> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController emailOwnerController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController passwordOwnerController = TextEditingController();
  bool isEmployee = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    emailOwnerController.dispose();
    passwordOwnerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      body: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          state.maybeWhen(
            success: (isPasswordHidden, isChecked, data) {
              context.router.replace(DashboardRoute(isFromLogin: true));
              // context.successToast(message: l10n.loginSuccess);
            },
            successOwner: (isPasswordHidden, isChecked, data) {
              context.router.replace(OwnerDashboardRoute(isFromLogin: true));

              context.successToast(message: l10n.loginSuccess);
            },
            error: (message, _, _) {
              context.errorToast(
                message: message.message ?? context.l10n.unexpectedError,
              );
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          final isLoading = state.maybeWhen(
            loading: (_, _) => true,
            orElse: () => false,
          );
          return Stack(
            fit: StackFit.expand,
            children: [
              if (context.isDarkMode)
                Assets.images.darkBackground.image(
                  fit: BoxFit.cover,
                )
              else
                Assets.images.onboarding.image(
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
                        MainCardWidget(
                          padding: const EdgeInsets.all(AppDimens.x2s),
                          child: Form(
                            key: formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Assets.images.bgLogo.image(
                                  fit: BoxFit.fill,
                                ),
                                const SizedBox(height: AppDimens.x3s),
                                Text(
                                  context.l10n.welcomMsg,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: AppDimens.f5XL,
                                    fontWeight: FontWeight.w500,
                                    color: context.primary,
                                  ),
                                ),
                                const SizedBox(height: AppDimens.xs),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 9,
                                  ),
                                  decoration: BoxDecoration(
                                    color: context.adaptiveTabColor,
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: _toggleButton(
                                          title: "دخول موظف",
                                          isActive: isEmployee,
                                          onTap: () =>
                                              setState(() => isEmployee = true),
                                        ),
                                      ),
                                      Expanded(
                                        child: _toggleButton(
                                          title: "دخول مدير",
                                          isActive: !isEmployee,
                                          onTap: () =>
                                              setState(
                                                    () => isEmployee = false,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: AppDimens.xs),
                                if (isEmployee)
                                  LoginForm(
                                    emailController: emailController,
                                    passwordController: passwordController,
                                    onSubmit: () async {
                                      if (formKey.currentState?.validate() ??
                                          false) {
                                        final email = emailController.text
                                            .trim();
                                        final password = passwordController.text
                                            .trim();

                                        await context.read<LoginCubit>().login(
                                          LoginFormModel(
                                            username: email,
                                            password: password,
                                            deviceIp: await FlutterUdid
                                                .consistentUdid,
                                          ),
                                        );
                                      }
                                    },
                                    isLoading: isLoading,
                                  ),
                                if (!isEmployee)
                                  LoginForm(
                                    emailController: emailOwnerController,
                                    passwordController: passwordOwnerController,
                                    onSubmit: () async {
                                      if (formKey.currentState?.validate() ??
                                          false) {
                                        final email = emailOwnerController.text
                                            .trim();
                                        final password = passwordOwnerController
                                            .text
                                            .trim();

                                        await context
                                            .read<LoginCubit>()
                                            .loginOwner(
                                            LoginFormModel(
                                              username: email,
                                              password: password,
                                              deviceIp: await FlutterUdid
                                                  .consistentUdid,
                                            )
                                        );
                                      }
                                    },
                                    isLoading: isLoading,
                                  ),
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
          );
        },
      ),
    );
  }

  Widget _toggleButton({
    required String title,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        //height: 30,
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 6),
        decoration: BoxDecoration(
          color: isActive ? context.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: TextStyle(
            color: isActive ? Colors.white : context.primary,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class LoginForm extends StatelessWidget {
  const LoginForm({
    required this.emailController,
    required this.passwordController,
    required this.onSubmit,
    required this.isLoading,
    super.key,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;
  final VoidCallback onSubmit;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        EmailField(controller: emailController),
        const SizedBox(height: AppDimens.x4s),
        PasswordField(controller: passwordController),
        const SizedBox(height: AppDimens.x4s),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [RememberMe(), ForgetPasswordTxt()],
        ),

        const SizedBox(height: AppDimens.r2XL),

        LoginButtonWidget(
          isLoading: isLoading,
          emailController: emailController,
          passwordController: passwordController,
          onSubmit: onSubmit,
        ),
      ],
    );
  }
}
