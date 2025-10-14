part of 'contact_screen.dart';

class _ContactScreenContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.lightPrimary,
        title: Text(
          context.l10n.contactUsCreateTicket,
          style: const TextStyle(color: AppColors.white),
        ),
        centerTitle: true,
      ),
      body: Container(
        width: context.screenWidth,
        height: context.screenHeight,
        color: AppColors.lightPrimary,
        child: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Column(
            children: [
              const SizedBox(
                height: AppDimens.p4XL,
              ),
              Container(
                width: context.screenWidth,
                height: context.screenHeight,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                  color: AppColors.white,
                ),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: AppDimens.p5XL,
                      ),
                      Center(
                        child: Image.asset(
                          Assets.images.wazenContactUs.path,
                        ),
                      ),
                      const SizedBox(
                        height: AppDimens.p5XL,
                      ),
                      Center(
                        child: SizedBox(
                          width: context.screenWidth * AppDimens.a8,
                          child: Text(
                            context.l10n.wazenSystemDesc,
                            style: const TextStyle(color: AppColors.black),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: AppDimens.rButton,
                      ),
                      Text(
                        context.l10n.sendEmailToUs,
                        style: context.titleSmall!.copyWith(
                            color: context.primary),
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
                              color: AppColors.textFieldColor,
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
                        style: context.titleSmall!.copyWith(
                            color: context.primary),
                      ),
                      const SizedBox(
                        height: AppDimens.iM,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SvgPicture.asset(
                            Assets.images.twitter.path,
                          ),
                          SvgPicture.asset(
                            Assets.images.facebook.path,
                          ),
                          SvgPicture.asset(
                            Assets.images.tikTok.path,
                          ),
                          SvgPicture.asset(
                            Assets.images.instagram.path,
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 200,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
