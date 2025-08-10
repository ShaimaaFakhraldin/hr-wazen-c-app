import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/home/home.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class StartWorkSection extends StatelessWidget {
  const StartWorkSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.screenWidth,
      height: context.screenHeight*AppDimens.alpha1,
      decoration: const BoxDecoration(
        color: AppColors.primary,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          InkWell(
            onTap: (){
              context.showBottomSheet(const BottomSheetWithMapScreen());
            },
            child: StartWorkWidget(
              title: context.l10n.startWork,
              image: Assets.images.signInCircle.path,
            ),
          StartWorkWidget(
            title: context.l10n.startWork,
            image: Assets.images.signInCircle.path,
            onTap: (){},
          ),
          StartWorkWidget(
            title: context.l10n.permission,
            image: Assets.images.flagAlt.path,
            onTap: (){
              context.router.pushNamed(RoutePaths.permission);
            },
          ),
        ],
      ),
    );
  }
}
