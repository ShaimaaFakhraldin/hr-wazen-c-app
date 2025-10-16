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
        header: const SecondaryAppbar(title: 'Profile'),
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
            context.successToast(message: msg);
          },
          error: (message) {
            context.errorToast(message: message);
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
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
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
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                      fontSize: AppDimens.f2XL,
                    ),
                  ),
                  Text(
                    profile?.data?.jobNameEn ?? '',
                    style: const TextStyle(
                      color: Color(0xff5A5858),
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
