
part of 'login_scene.dart';
class _LoginSceneContent extends StatefulWidget {
  const _LoginSceneContent();

  @override
  State<_LoginSceneContent> createState() => _LoginSceneContentState();
}

class _LoginSceneContentState extends State<_LoginSceneContent> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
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
    final l10n = context.l10n;
    return Scaffold(
        body: BlocConsumer<LoginCubit, LoginState>(
            listener: (context, state) {
              state.maybeWhen(
                success: (isPasswordHidden, isChecked, data) {
                  context.router.replace(const HomeRoute());
                  context.successToast(message:  l10n.loginSuccess);
                },
                error: (message,_,_) {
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

                                       LoginButtonWidget(isLoading:isLoading,
                                          emailController:emailController,
                                          passwordController:passwordController,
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
