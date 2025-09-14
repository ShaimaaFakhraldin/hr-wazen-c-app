part of 'profile_data_screen.dart';

class _ProfileDataScreenContent extends StatelessWidget {
  const _ProfileDataScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
        return Scaffold(
          backgroundColor: context.primary,
          body: MainBody(
            header: const SecondaryAppbar(title: 'Profile'),
            mainView: mainView(context),
          ),
        );

  }

  Widget mainView(BuildContext context) {
    final phoneController = TextEditingController();
    final emailController = TextEditingController();
    final nationalityController = TextEditingController();
    final nationalIdController = TextEditingController();
    final cubit = context.watch<ProfileDataCubit>();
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
        final isLoading = state.maybeWhen(
          loading: (load) => load,
          orElse: () => false,
        );

        final profileData = state.maybeWhen<EmployeeDataEntity?>(
          loadProfileData: (data) => data,
          orElse: () => null,
        );
        final isImageUpdating = state.maybeWhen(
          imageUpdateLoading: () => true,
          orElse: () => false,
        );
        return PageContainer(
          child:
          Skeletonizer(
            enabled: isLoading,
            effect: ShimmerEffect(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.grey.shade100,
            ),
            child: Column(
              children: [
                Center(
                  child: Container(
                    height: 6,
                    width: 55,
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(77),
                      borderRadius: BorderRadius.circular(AppDimens.x2s),
                    ),
                  ),
                ),
               // const SizedBox(height: AppDimens.spaceL),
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
                       // vertical: AppDimens.paddingXXL,
                      ),
                      child: Column(
                        children: [
                          ProfileAvatar(
                            avatarUrl: profileData?.data?.image,
                            localAvatarPath: cubit.localAvatarPath, // لو لسه مختار صورة
                          ),

                          const SizedBox(height: AppDimens.spaceXL),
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
                                icon: Assets.svg.icMail.path,
                                readOnly: true,
                              ),
                              const SizedBox(height: AppDimens.spaceXXL),
                              ProfileInputField(
                                label: context.l10n.phone,
                                hint: profileData?.data?.phone ?? '',
                                controller: phoneController,
                                icon: Assets.svg.icCall.path,
                                readOnly: true,
                              ),
                              const SizedBox(height: AppDimens.spaceXXL),
                              ProfileInputField(
                                label: context.l10n.nationality,
                                hint: profileData?.data?.countryNameEn ?? '',
                                controller: nationalityController,
                                icon: Assets.svg.icNationality.path,
                                readOnly: true,
                              ),
                              const SizedBox(height: AppDimens.spaceXXL),
                              ProfileInputField(
                                label: context.l10n.nationalId,
                                hint: profileData?.data?.username ?? '',
                                controller: nationalIdController,
                                icon: Assets.svg.icMail.path,
                                readOnly: true,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
