part of 'profile_data_screen.dart';

class _ProfileDataScreenContent extends StatefulWidget {
  const _ProfileDataScreenContent({super.key});

  @override
  State<_ProfileDataScreenContent> createState() =>
      _ProfileDataScreenContentState();
}

class _ProfileDataScreenContentState extends State<_ProfileDataScreenContent> {
  late TextEditingController phoneController = TextEditingController();
  late TextEditingController emailController = TextEditingController();
  late TextEditingController nationalityController = TextEditingController();
  late TextEditingController nationalIdController = TextEditingController();

  @override
  void initState() {
    super.initState();
    phoneController = TextEditingController();
    emailController = TextEditingController();
    nationalityController = TextEditingController();
    nationalIdController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.primary,
      body: MainScrollBody(
        header: SecondaryAppbar(title: context.l10n.profile),
        mainView: mainView(context),
        onRefresh: () async {},
      ),
    );
  }

  Widget mainView(BuildContext context) {
    return BlocConsumer<ProfileDataCubit, ProfileDataState>(
      listener: (context, state) {
        state.maybeWhen(
          loadProfileData: (data) {
            emailController.text = data.data?.email ?? '';
            phoneController.text = data.data?.phone ?? '';
            nationalityController.text = data.data?.countryNameEn ?? '';
            nationalIdController.text = data.data?.username ?? '';
          },
          imageUpdated: (msg) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Center(child: Text(msg)),
                backgroundColor: Colors.green,
                behavior: SnackBarBehavior.fixed,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(10),
                    topLeft: Radius.circular(10),
                  ),
                ),
              ),
            );
          },
          error: (message) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Center(child: Text(message)),
                backgroundColor: Colors.red,
                behavior: SnackBarBehavior.fixed,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(10),
                    topLeft: Radius.circular(10),
                  ),
                ),
              ),
            );
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        final cubit = context.watch<ProfileDataCubit>();
        final profile = cubit.profile;
        final isLoading = state.maybeWhen(
          loading: (load) => load,
          orElse: () => false,
        );
        final isImageUpdate = state.maybeWhen(
          imageUpdateLoading: () => true,
          orElse: () => false,
        );

        return Skeletonizer(
          enabled: isLoading,
          effect: ShimmerEffect(
            baseColor: context.shimmerColor,
            highlightColor: context.shimmerColor,
          ),
          child: PageContainer(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  ProfileAvatar(
                    avatarUrl: profile?.data?.image,
                    localAvatarPath: cubit.localAvatarPath,
                    isLoading: isImageUpdate,
                  ),

                  const SizedBox(height: AppDimens.x3s),
                  Text(
                    profile?.data?.employeeNameEn ?? '',
                    style: context.labelMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: AppDimens.f2XL,
                    ),
                  ),
                  Text(
                    profile?.data?.jobNameEn ?? '',
                    style: context.labelMedium?.copyWith(
                      color: context.labelMedium?.color?.withValues(
                        alpha: .5,
                      ),
                      fontWeight: FontWeight.w500,
                      fontSize: AppDimens.fL,
                    ),
                  ),
                  const SizedBox(height: AppDimens.f4XL),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ProfileInputField(
                        label: context.l10n.email,
                        hint: profile?.data?.email ?? '',
                        controller: emailController,
                        icon: Assets.svg.icMail.path,
                        readOnly: true,
                      ),
                      const SizedBox(height: AppDimens.f3XL),
                      ProfileInputField(
                        label: context.l10n.phone,
                        hint: profile?.data?.phone ?? '',
                        controller: phoneController,
                        icon: Assets.svg.icCall.path,
                        readOnly: true,
                      ),
                      const SizedBox(height: AppDimens.f3XL),
                      ProfileInputField(
                        label: context.l10n.nationality,
                        hint: profile?.data?.countryNameEn ?? '',
                        controller: nationalityController,
                        icon: Assets.svg.icNationality.path,
                        readOnly: true,
                      ),
                      const SizedBox(height: AppDimens.f3XL),
                      ProfileInputField(
                        label: context.l10n.nationalId,
                        hint: profile?.data?.username ?? '',
                        controller: nationalIdController,
                        icon: Assets.svg.icCreditCard.path,
                        readOnly: true,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    phoneController.dispose();
    emailController.dispose();
    nationalityController.dispose();
    nationalIdController.dispose();
    super.dispose();
  }
}
