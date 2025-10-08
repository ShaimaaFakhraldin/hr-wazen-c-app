import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/config/constants/route_paths.dart';
import 'package:hr_wazen/config/routes/app_router.dart';
import 'package:hr_wazen/core/core.dart';

class ForgetPasswordTxt extends StatelessWidget {
  const ForgetPasswordTxt({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      child: GestureDetector(
        onTap: () {
          context.router.pushPath(
            RoutePaths.forgetPassword,
          );
        },
        child: Text(
          context.l10n.forgetPassword,
          style: const TextStyle(
            color: AppColors.lightPrimary,
            fontSize: AppDimens.x4s,
          ),
        ),
      ),
    );

  }
}
