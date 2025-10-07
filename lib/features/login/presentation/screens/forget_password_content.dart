part of 'forget_password_screen.dart';
class ForgetPasswordContent extends StatefulWidget {
  const ForgetPasswordContent({super.key});

  @override
  State<ForgetPasswordContent> createState() => _ForgetPasswordContentState();
}

class _ForgetPasswordContentState extends State<ForgetPasswordContent> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
        body: BlocConsumer<LoginCubit, LoginState>(
            listener: (context, state) {
              state.maybeWhen(
                forgetPasswordSuccess: (isPasswordHidden, isChecked) {
                 context.router.replace(const LoginRoute());
                  context.successToast(message:  l10n.loginSuccess);
                },
                forgetPasswordError: (message,_,_) {
                  context.errorToast(message: message.message
                      ?? context.l10n.unexpectedError);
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
                                      const Center(
                                        child: Text(
                                            'Forgot your password',
                                            style: TextStyle(
                                            fontSize: AppDimens.iconXL,
                                            fontWeight: FontWeight.w500,
                                            )
                                        ),
                                      ),
                                      const SizedBox(height: AppDimens.x8s),
                                      const Text(
                                        'If you have forgotten your password, you can request a new one below. Simply enter your email address to receive a one-time verification code.',
                                            style: TextStyle(
                                            fontSize: AppDimens.x7s,
                                            fontWeight: FontWeight.w500,
                                          ),textAlign: TextAlign.center,

                                      ),
                                      const SizedBox(height: AppDimens.sm),
                                      Text(
                                          context.l10n.email,
                                          style: const TextStyle(
                                            fontSize: AppDimens.x4s,
                                            fontWeight: FontWeight.w500,
                                          )

                                      ),
                                      const SizedBox(height: AppDimens.x8s),
                                      EmailField(controller: emailController),
                                      const SizedBox(height: AppDimens.sm),
                                      SendButtonWidget(isLoading:isLoading,
                                          emailController:emailController,
                                          formKey:formKey)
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
}
