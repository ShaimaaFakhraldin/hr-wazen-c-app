part of 'contact_screen.dart';

class _ContactScreenContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MainScrollBody(
        header: SecondaryAppbar(
          title: context.l10n.contactUsCreateTicket,
        ),
        mainView: body(context),
        onRefresh: () async {},
      ),
    );
  }

  Widget body(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsetsGeometry.all(24),
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            height: AppDimens.p5XL,
          ),
          Center(child: Assets.images.wazenContactUs.image()),
          const SizedBox(
            height: AppDimens.p5XL,
          ),
          Center(
            child: SizedBox(
              width: context.screenWidth * AppDimens.a8,
              child: Text(
                context.l10n.wazenSystemDesc,
                style: context.labelMedium,
              ),
            ),
          ),
          const SizedBox(
            height: AppDimens.rButton,
          ),
          Text(
            context.l10n.sendEmailToUs,
            style: context.titleSmall!.copyWith(color: context.primary),
          ),
          const SizedBox(
            height: AppDimens.iM,
          ),
          Center(
            child: InkWell(
              onTap: openEmailApp,
              child: Container(
                width: context.screenWidth * AppDimens.a9,
                height: AppDimens.p5XL,
                decoration: BoxDecoration(
                  color: const Color(0xffFBFBFB),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimens.iM,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'info@wazen.sa',
                        style: TextStyle(
                          color: AppColors.permissionIcon,
                          fontSize: AppDimens.fXL,
                        ),
                      ),
                      SvgPicture.asset(
                        Assets.images.sendFill.path,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(
            height: AppDimens.p5XL,
          ),
          Text(
            context.l10n.followSocialMedia,
            style: context.titleSmall!.copyWith(color: context.primary),
          ),
          const SizedBox(
            height: AppDimens.iM,
          ),
          SizedBox(
            height: 60,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 60,
                    decoration: BoxDecoration(
                      color: const Color(0xffFBFBFB),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(
                        AppDimens.iS,
                      ),
                      child: Assets.images.twitter.svg(),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 15,
                ),
                Expanded(
                  child: Container(
                    height: 60,
                    decoration: BoxDecoration(
                      color: const Color(0xffFBFBFB),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(
                        AppDimens.iS,
                      ),
                      child: Assets.images.facebookIcon.svg(),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 15,
                ),
                Expanded(
                  child: Container(
                    height: 60,
                    decoration: BoxDecoration(
                      color: const Color(0xffFBFBFB),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(
                        AppDimens.iS,
                      ),
                      child: Assets.images.tikTok.svg(),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 15,
                ),
                Expanded(
                  child: Container(
                    height: 60,
                    decoration: BoxDecoration(
                      color: const Color(0xffFBFBFB),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(
                        AppDimens.iS,
                      ),
                      child: Assets.images.instagram.svg(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 200,
          ),
        ],
      ),
    );
  }
}
