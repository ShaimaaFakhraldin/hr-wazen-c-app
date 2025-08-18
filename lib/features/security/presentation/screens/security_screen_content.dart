part of 'security_screen.dart';
class SecurityScreenContent extends StatelessWidget {
   SecurityScreenContent({super.key});
   final TextEditingController passwordCurrentController = TextEditingController();
   final TextEditingController passwordNewController = TextEditingController();
   final TextEditingController passwordConfirmController = TextEditingController();
   final FocusNode passwordCurrentFocusNode = FocusNode();
   final FocusNode passwordNewFocusNode = FocusNode();
   final FocusNode passwordConfirmFocusNode = FocusNode();

   @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SecurityCubit>(),
      child: Scaffold(
      backgroundColor:AppColors.primary,
      appBar: _buildAppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         _buildCenterDash(),
          const SizedBox(height: AppDimens.x4s),
          Expanded(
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
                 // key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: AppDimens.padding20),
                      passwordCurrentField(),
                      const SizedBox(height: AppDimens.x4s),
                      passwordNewField(),
                      const SizedBox(height: AppDimens.x4s),
                      passwordConfirmField(),
                      const SizedBox(height: AppDimens.iconL),
                      // قائمة الشروط
                      BlocBuilder<SecurityCubit, SecurityState>(
                        builder: (context, state) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppDimens.fontSize12,
                              vertical: AppDimens.spaceSmall10,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.containerColor,
                              borderRadius: BorderRadius.circular(AppDimens.fontSize16),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildCondition("الطول الأدنى: 8 أحرف أو أكثر", state.hasMinLength),
                                _buildCondition("على الأقل حرف كبير A-Z", state.hasUppercase),
                                 _buildCondition("على الأقل حرف صغير a-z", state.hasLowerCase),
                                _buildCondition("وجود رقم (0-9)", state.hasNumber),
                                _buildCondition("وجود رمز خاص مثل @#\$%", state.hasSpecialChar),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
     ],
     ),
     ),
     );
   }

   Widget _buildCondition(String text, bool met) {
     return Padding(
       padding: const EdgeInsets.symmetric(vertical: 2),
       child: Text(
         "• $text",
         style: TextStyle(
           fontSize: 14,
           color: met ? Colors.green : Colors.grey,
           fontWeight: met ? FontWeight.bold : FontWeight.normal,
         ),
       ),
     );
   }
  Widget passwordCurrentField() {
    return BlocBuilder<SecurityCubit, SecurityState>(
      builder: (context, state) {
        return appTextField(
          hint: 'Enter your current password',
          maxLines: 1,
          // onChanged: context.read<SecurityCubit>().updateCurrentPassword,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          fillColor: AppColors.grayBackground,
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
   Widget passwordNewField() {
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
   Widget passwordConfirmField() {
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
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.primary,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () {},
      ),
      title: const Text(
        'الخصوصية و الأمان',
        style: TextStyle(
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
  Widget _buildCenterDash(){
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


