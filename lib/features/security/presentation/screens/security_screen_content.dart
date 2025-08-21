part of 'security_screen.dart';
class SecurityScreenContent extends StatelessWidget {
   SecurityScreenContent({super.key});
   final GlobalKey<FormState> formKey = GlobalKey<FormState>();

   @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor:AppColors.primary,
    appBar: _buildAppBar(context),
    body: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppDimens.fontSize14),
       _buildCenterDash(),
        const SizedBox(height: AppDimens.fontSize14),
        _buildContent(formKey:formKey),
         ],
         ),
    bottomSheet: ConfirmButton(formKey:formKey)


         );
   }



   PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.primary,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () {},
      ),
      title: Text(
        context.l10n.privacySecurity,
        style:  const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: const Icon(Icons.more_vert, color: Colors.white),
          onPressed: () {},
        ),
      ],
    );
  }



   }
class _buildCenterDash extends StatelessWidget {
   const _buildCenterDash({super.key});

   @override
   Widget build(BuildContext context) {
     return  Center(
       child: Container(
         height: 6,
         width: 55,
         decoration: BoxDecoration(
           color: Colors.white.withAlpha(77),
           borderRadius: BorderRadius.circular(24),
         ),
       ),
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
                PasswordCurrentField(),
                const SizedBox(height: AppDimens.x4s),
                PasswordNewField(),
                const SizedBox(height: AppDimens.x4s),
                PasswordConfirmField(),
                const SizedBox(height: AppDimens.iconL),
                const ValidationContainer()
              ],
            ),
          ),
        ),
      ),
    );
  }
}
class PasswordCurrentField extends StatelessWidget {
  PasswordCurrentField({super.key});
  final TextEditingController passwordCurrentController = TextEditingController();
  final FocusNode passwordCurrentFocusNode = FocusNode();


  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SecurityCubit, SecurityState>(
      builder: (context, state) {
        return appTextField(
          hint: 'Enter your current password',
          maxLines: 1,
          onChanged: context.read<SecurityCubit>().updateCurrentPassword,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          // fillColor: AppColors.grayBackground,
          paddingIcon: AppDimens.x4s,
          obscureText: state.isPasswordHidden,
          controller: passwordCurrentController,
          obscuringCharacter: '*',
          validator: (value) => Validation.validateEmpty(
              passwordCurrentController.text, 'password'),
          focusNode: passwordCurrentFocusNode,
          icon:const Icon(Icons.lock,
              size:AppDimens.iconL,color:Color(0xFFA2A0A8)),
          endSuffix: state.isPasswordHidden
              ? const Icon(Icons.remove_red_eye_outlined,
              size:AppDimens.iconL,color:Color(0xFFA2A0A8))
              : const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FaIcon(FontAwesomeIcons.eyeSlash,
                  size:AppDimens.padding20,color:Color(0xFFA2A0A8)),
            ],
          ),
          onSuffixTap: () => context.read<SecurityCubit>().togglePasswordVisibility(),
          onTap: () {},
        );
      },
    );
  }
}
class PasswordNewField extends StatelessWidget {
   PasswordNewField({super.key});
   final TextEditingController passwordNewController = TextEditingController();
   final FocusNode passwordNewFocusNode = FocusNode();


  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SecurityCubit, SecurityState>(
      builder: (context, state) {
        return appTextField(
          hint: 'Enter your new password',
          maxLines: 1,
          onChanged: context.read<SecurityCubit>().updateNewPassword,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          paddingIcon: AppDimens.x4s,
          obscureText: state.isNewPasswordHidden,
          controller: passwordNewController,
          obscuringCharacter: '*',
          validator: (value) => Validation.validateEmpty(
              passwordNewController.text, 'password'),
          focusNode: passwordNewFocusNode,
          icon:const Icon(Icons.lock, size:AppDimens.iconL,color:Color(0xFFA2A0A8)),
          endSuffix: state.isNewPasswordHidden
              ? const Icon(Icons.remove_red_eye_outlined, size:AppDimens.iconL
              ,color:Color(0xFFA2A0A8))
              : const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FaIcon(FontAwesomeIcons.eyeSlash, size:AppDimens.padding20
                  ,color:Color(0xFFA2A0A8)),
            ],
          ),
          onSuffixTap: () => context.read<SecurityCubit>().toggleNewPasswordVisibility(),
          onTap: () {},
        );
      },
    );
  }
}
class PasswordConfirmField extends StatelessWidget {
   PasswordConfirmField({super.key});
  final TextEditingController passwordConfirmController = TextEditingController();
  final FocusNode passwordConfirmFocusNode = FocusNode();
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SecurityCubit, SecurityState>(
      builder: (context, state) {
        return appTextField(
          hint: 'Confirm your new password',
          maxLines: 1,
          onChanged: context.read<SecurityCubit>().updateConfirmPassword,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          paddingIcon: AppDimens.x4s,
          obscureText: state.isConfirmPasswordHidden,
          controller: passwordConfirmController,
          obscuringCharacter: '*',
          validator: (value) => Validation.validateEmpty(
              passwordConfirmController.text, 'password'),
          focusNode: passwordConfirmFocusNode,
          icon:const Icon(Icons.lock, size:AppDimens.iconL,color:Color(0xFFA2A0A8)),
          endSuffix: state.isConfirmPasswordHidden
              ? const Icon(Icons.remove_red_eye_outlined, size:AppDimens.iconL
              ,color:Color(0xFFA2A0A8))
              : const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FaIcon(FontAwesomeIcons.eyeSlash, size:AppDimens.padding20,
                  color:Color(0xFFA2A0A8)),
            ],
          ),
          onSuffixTap: () => context.read<SecurityCubit>().toggleConfirmPasswordVisibility(),
          onTap: () {},
        );
      },
    );
  }
}



