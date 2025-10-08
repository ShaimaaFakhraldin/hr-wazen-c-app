part of 'language_screen.dart';

class _LanguageContent extends StatelessWidget {
  const _LanguageContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.ghostWhite,
      body: PageContainer(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              alignment: Alignment.center,
              height: 100,
              width: 250,
              child: Assets.images.companyLogo.image(),
            ),
            const SizedBox(height: 50),
            const SelectTextWidget(),
            const SizedBox(height: AppDimens.x2s),
            const LanguageWidget(isFromSetting: false),
          ],
        ),
      ),
    );
  }
}
