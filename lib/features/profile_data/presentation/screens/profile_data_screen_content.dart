part of 'profile_data_screen.dart';

class _ProfileDataScreenContent extends StatelessWidget {
  const _ProfileDataScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileDataCubit, ProfileDataState>(
      builder: (context, state) {
        return state.when(
          initial: () {
            context.read<ProfileDataCubit>().getProfileData();
            return const Center(child: CircularProgressIndicator());
          },
          error: (message) => const SizedBox(),
          loading: () => const Center(child: CircularProgressIndicator()),
          loadProfileData: (profileModel) {
            final emailController =
            TextEditingController(text: profileModel.email);
            final phoneController =
            TextEditingController(text: profileModel.phone);
            final nationalityController =
            TextEditingController(text: profileModel.nationality);
            final nationalIdController =
            TextEditingController(text: profileModel.nationalId);

            return Scaffold(
              backgroundColor: AppColors.primary,
              appBar: AppBar(
                elevation: 0,
                toolbarHeight: 80,
                backgroundColor: AppColors.primary,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () {},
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
                        borderRadius:
                        BorderRadius.circular(AppDimens.radius24),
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
                        child: Column(
                          children: [
                            buildProfileAvatar(
                              context: context,
                              avatarUrl: profileModel.image,
                            ),
                            const SizedBox(height: AppDimens.space15),
                            Text(
                              profileModel.name ?? '',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: Colors.black,
                                fontSize: AppDimens.fontSize18,
                              ),
                            ),
                            Text(
                              profileModel.jobTitle ?? '',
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
                                  hint: profileModel.email ?? '',
                                  controller: emailController,
                                  icon: Assets.svg.mail.path,
                                ),
                                const SizedBox(height: AppDimens.spaceXXL),
                                ProfileInputField(
                                  label: context.l10n.phone,
                                  hint: profileModel.phone ?? '',
                                  controller: phoneController,
                                  icon: Assets.svg.call.path,
                                ),
                                const SizedBox(height: AppDimens.spaceXXL),
                                ProfileInputField(
                                  label: context.l10n.nationality,
                                  hint: profileModel.nationality ?? '',
                                  controller: nationalityController,
                                  icon: Assets.images.flag.path,
                                ),
                                const SizedBox(height: AppDimens.spaceXXL),
                                ProfileInputField(
                                  label: context.l10n.nationalId,
                                  hint: profileModel.nationalId ?? '',
                                  controller: nationalIdController,
                                  icon: Assets.svg.creditCard.path,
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
            );
          },
        );
      },
    );
  }

  Widget buildProfileAvatar({
    required BuildContext context,
    String? avatarUrl,
  }) {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          builder: (_) {
            return SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    leading: const Icon(Icons.camera_alt),
                    title:  Text(context.l10n.camera),
                    onTap: () {
                      Navigator.pop(context);
                      context.read<ProfileDataCubit>().pickImage(ImageSource.camera);
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.photo_library),
                    title: Text(context.l10n.gallery),
                    onTap: () {
                      Navigator.pop(context);
                      context.read<ProfileDataCubit>().pickImage(ImageSource.gallery);
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              color: const Color(0XffF0F1F1),
              borderRadius: BorderRadius.circular(AppDimens.radiusL),
            ),
            child: avatarUrl != null && avatarUrl.isNotEmpty
                ? (avatarUrl.startsWith("http")
                ? Image.network(
              avatarUrl,
              width: 125,
              height: 120,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Image.asset(
                  Assets.images.editAvatar.path,
                  width: 125,
                  height: 120,
                  fit: BoxFit.cover,
                );
              },
            )
                : Image.file(
              File(avatarUrl),
              width: 125,
              height: 120,
              fit: BoxFit.cover,
            ))
                : Image.asset(
              Assets.images.editAvatar.path,
              width: 125,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            bottom: -12,
            right: 4,
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(8),
              child: Assets.svg.edit.svg(
                width: 15,
                height: 15,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
