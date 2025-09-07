import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/features/language/language.dart';

class LanguageWidget extends StatelessWidget {
  const LanguageWidget({required this.isFromSetting, super.key});
  final bool isFromSetting;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isFromSetting ? 0 : AppDimens.horizontalContentPadding,
      ),
      child: Column(
        children: [
          const SizedBox(height: AppDimens.x4s),
          const SwitchLanguageWidget(isScrollable: false),
          const SizedBox(height: AppDimens.x4s),
          ContinueLanguageButtonWidget(isFromSetting: isFromSetting),
          if (!isFromSetting) ...{const SizedBox(height: AppDimens.lg)},
        ],
      ),
    );
  }
}
