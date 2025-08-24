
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
                    padding: const EdgeInsets.symmetric(horizontal: AppDimens.x2s, vertical:AppDimens.x3s),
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
                                Image.asset(
                                  Assets.images.logoArabic.path,
                                  fit: BoxFit.contain,
                                ),
                                const SizedBox(height: AppDimens.x3s),
                                Text(
                                  context.l10n.welcomMsg,
                                  textAlign: TextAlign.center,
                                  style:const TextStyle(
                                    fontSize: AppDimens.horizontalContentPadding,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.primary,) ,

                                ),

                                const SizedBox(height: AppDimens.x2s),
                                Text(
                                  context.l10n.email,
                                  style:const TextStyle(
                                    fontSize: AppDimens.x4s,
                                    fontWeight: FontWeight.w500,
                                  )

                                ),
                                const SizedBox(height: AppDimens.x5s),
                                EmailField(),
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
                                PasswordField(),
                                const SizedBox(height: AppDimens.x4s),
                                const Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    RememberMe(),
                                    ForgetPasswordTxt()
                                  ],
                                ),

                                const SizedBox(height: AppDimens.padding20),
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
    return Row(
      children: [
        Checkbox(value: false, onChanged: (_) {}),
        const Text('Remember me'),
      ],
    );
  }
}


