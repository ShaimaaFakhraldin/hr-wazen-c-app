import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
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
          Container(
            height: 40,
            width: 40,
            padding: const EdgeInsets.all(10),
            clipBehavior: Clip.antiAlias,
            decoration: ShapeDecoration(
              shape: RoundedRectangleBorder(
                side: const BorderSide(
                  color: Color(0x59CACADB),
                ),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: SizedBox(
              height: 15,
              width: 15,
              child: Assets.svg.icSetting.svg(),
            ),
          ),
        ],
      ),
    );
  }
}
