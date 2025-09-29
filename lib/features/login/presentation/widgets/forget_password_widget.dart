import 'package:flutter/cupertino.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';

class ForgetPasswordTxt extends StatelessWidget {
  const ForgetPasswordTxt({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      // alignment: AlignmentDirectional.centerEnd,
      child: GestureDetector(
        onTap: () {
        },
        child:  Text(
          context.l10n.forgetPassword,
          style: TextStyle(
            color: AppColors.lightPrimary,
            fontSize: AppDimens.x4s,
          ),

        ),
      ),
    );

  }
}