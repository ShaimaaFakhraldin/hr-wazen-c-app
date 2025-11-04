import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/buttons/icon_custom_button.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart'
    show MainCardWidget;

class TeamItemWidget extends StatelessWidget {
  const TeamItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MainCardWidget(
      child: Row(
        children: [
          Assets.images.avatar.image(),
          const SizedBox(
            width: AppDimens.fXS,
          ),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'أحمد حسام',
                  style: TextStyle(
                    color: const Color(0xFF333333),
                    fontSize: 16,
                    fontFamily: 'Rubik',
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(
                  height: AppDimens.pXS,
                ),
                Text(
                  'مدير قسم تصميم المنتج',
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    color: const Color(0xFF656565),
                    fontSize: 12,
                    fontFamily: 'Rubik',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          IconCustomButton(
            onTap: () {},
            svgIconPath: Assets.svg.icSetting.path,
          ),
        ],
      ),
    );
  }
}
