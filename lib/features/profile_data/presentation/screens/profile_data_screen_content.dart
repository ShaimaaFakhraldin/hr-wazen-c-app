part of 'profile_data_screen.dart';

class _ProfileDataScreenContent extends StatelessWidget {
  const _ProfileDataScreenContent({super.key});

  // final EmployeeDataEntity? profileData;

  @override
  Widget build(BuildContext context) {
    final phoneController = TextEditingController();
    final emailController = TextEditingController();
    final nationalityController = TextEditingController();
    final nationalIdController = TextEditingController();
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: 80,
        backgroundColor: AppColors.primary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          context.l10n.profile,
          style: const TextStyle(
            color: AppColors.white,
            fontSize: AppDimens.fontSize18,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Center(
            child: Container(
              height: 6,
              width: 55,
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(77),
                borderRadius: BorderRadius.circular(AppDimens.radius24),
              ),
            ),
          ),
          const SizedBox(height: AppDimens.spaceL),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(AppDimens.radiusXXXXL),
                  topRight: Radius.circular(AppDimens.radiusXXXXL),
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimens.paddingXL,
                  vertical: AppDimens.paddingXXL,
                ),
                child: BlocConsumer<ProfileDataCubit, ProfileDataState>(
                  listener: (context, state) {
                    state.maybeWhen(
                      loadProfileData: (data) {
                        emailController.text = data.data?.email ?? '';
                        phoneController.text = data.data?.phone ?? '';
                        nationalityController.text =
                            data.data?.countryNameEn ?? '';
                        nationalIdController.text = data.data?.username ?? '';
                      },
                      error: (message) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(message),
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
                    final isLoading = state.maybeWhen(
                      loading: () => true,
                      orElse: () => false,
                    );

                    final profileData = state.maybeWhen<EmployeeDataEntity?>(
                      loadProfileData: (data) => data,
                      orElse: () => null,
                    );

                    final Widget skeleton = Skeletonizer(
                      enabled: isLoading,
                      effect: ShimmerEffect(
                        baseColor: Colors.grey.shade300,
                        highlightColor: Colors.grey.shade100,
                      ),
                      child: Column(
                        children: [
                          ProfileAvatar(
                            avatarUrl: profileData?.data?.employeeImage,
                          ),
                          const SizedBox(height: AppDimens.space15),
                          Text(
                            profileData?.data?.employeeNameEn ?? '',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                              fontSize: AppDimens.fontSize18,
                            ),
                          ),
                          Text(
                            profileData?.data?.jobNameEn ?? '',
                            style: const TextStyle(
                              color: Color(0xff5A5858),
                              fontWeight: FontWeight.w500,
                              fontSize: AppDimens.fontSize14,
                            ),
                          ),
                          const SizedBox(height: AppDimens.spaceXXXL),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ProfileInputField(
                                label: context.l10n.email,
                                hint: profileData?.data?.email ?? '',
                                controller: emailController,
                                icon: Assets.svg.mail.path,
                                readOnly: true,
                              ),
                              const SizedBox(height: AppDimens.spaceXXL),
                              ProfileInputField(
                                label: context.l10n.phone,
                                hint: profileData?.data?.phone ?? '',
                                controller: phoneController,
                                icon: Assets.svg.call.path,
                                readOnly: true,
                              ),
                              const SizedBox(height: AppDimens.spaceXXL),
                              ProfileInputField(
                                label: context.l10n.nationality,
                                hint: profileData?.data?.countryNameEn ?? '',
                                controller: nationalityController,
                                icon: Assets.images.flag.path,
                                readOnly: true,
                              ),
                              const SizedBox(height: AppDimens.spaceXXL),
                              ProfileInputField(
                                label: context.l10n.nationalId,
                                hint: profileData?.data?.username ?? '',
                                controller: nationalIdController,
                                icon: Assets.svg.creditCard.path,
                                readOnly: true,
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                    return skeleton;
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
