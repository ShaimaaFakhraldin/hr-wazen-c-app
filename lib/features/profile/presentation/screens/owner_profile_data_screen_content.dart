part of 'owner_profile_data_screen.dart';
class _OwnerProfileDataContent extends StatefulWidget {
  const _OwnerProfileDataContent({super.key});

  @override
  State<_OwnerProfileDataContent> createState() => _OwnerProfileDataContentState();
}

class _OwnerProfileDataContentState extends State<_OwnerProfileDataContent> {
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
        final profile = cubit.ownerDataInfo;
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
                  ClipRRect(
                   borderRadius: BorderRadius.circular(AppDimens.x4s),
                    child: (profile?.data?.image != null && profile!.data!.image!.isNotEmpty)
                        ? _buildProfileImage(profile.data!.image!)
                        : _buildAvatar(),
                  ),

                  const SizedBox(height: AppDimens.x3s),
                  Text(
                    profile?.data?.username ?? '',
                    style: context.labelMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: AppDimens.f2XL,
                    ),
                  ),
                  // Text(
                  //   profile?.data?.companyName ?? '',
                  //   style: context.labelMedium?.copyWith(
                  //     color: context.labelMedium?.color?.withValues(
                  //       alpha: .5,
                  //     ),
                  //     fontWeight: FontWeight.w500,
                  //     fontSize: AppDimens.fL,
                  //   ),
                  // ),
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
                        hint:formatValue(profile?.data?.mobile),
                        controller: phoneController,
                        icon: Assets.svg.icCall.path,
                        readOnly: true,
                      ),
                      const SizedBox(height: AppDimens.f3XL),
                      ProfileInputField(
                        label: context.l10n.lastLogin,
                        hint: profile?.data?.lastLogin ?? '',
                        controller: nationalityController,
                        icon: Assets.svg.icLogout.path,
                        color: AppColors.grayTextTitle,
                        readOnly: true,
                      ),
                      const SizedBox(height: AppDimens.f3XL),
                      ProfileInputField(
                        label: context.l10n.companyPhone,
                        hint: profile?.data?.companyTel ?? '',
                        controller: nationalIdController,
                        icon: Assets.svg.icCall.path,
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
  Widget _buildProfileImage(String imageSource) {
    const double width = 125;
    const double height = 120;

    // 1. Check if it's a Base64 string
    if (imageSource.startsWith('data:image')) {
      try {
        // Remove the "data:image/png;base64," prefix to get the actual data
        final base64String = imageSource.split(',').last;
        return Image.memory(
          base64Decode(base64String),
          width: width,
          height: height,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _buildAvatar(),
        );
      } catch (e) {
        return _buildAvatar();
      }
    }

    // 2. Otherwise, treat it as a Network URL
    return Image.network(
      imageSource,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => _buildAvatar(),
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          width: width,
          height: height,
          color: Colors.grey[200],
          child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        );
      },
    );
  }

  Widget _buildAvatar() {
    return Assets.images.avatar.image(
      width: 125,
      height: 120,
      fit: BoxFit.cover,
    );
  }
}
