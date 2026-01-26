import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/language/language.dart';
import 'package:hr_wazen/shared/widgets/page_container.dart';

class LanguageWidget extends StatelessWidget {
  const LanguageWidget({required this.isFromSetting, super.key});
  final bool isFromSetting;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: PageContainer(
        verticalPadding: 0,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           // const SizedBox(height: AppDimens.x6s),
            Text(
              context.l10n.appLanguage,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDimens.x6s),
            SizedBox(
                height: context.screenHeight * 0.3,
                child: const SwitchLanguageWidget(isScrollable: true)),
            const SizedBox(height: AppDimens.x4s),
            ContinueLanguageButtonWidget(isFromSetting: isFromSetting),
            if (!isFromSetting) ...{const SizedBox(height: AppDimens.cL)},
          ],
        ),
      ),
    );
  }
}
