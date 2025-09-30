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
