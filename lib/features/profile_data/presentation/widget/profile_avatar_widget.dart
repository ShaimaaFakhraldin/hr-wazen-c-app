import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/profile_data/presentation/cubit/profile_data_cubit.dart';
import 'package:hr_wazen/features/profile_data/presentation/cubit/profile_data_state.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:image_picker/image_picker.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfileAvatar extends StatelessWidget {
  final String? avatarUrl;       // آخر صورة مؤكدة من السيرفر
  final String? localAvatarPath; // الصورة الجديدة المختارة من الجهاز

  const ProfileAvatar({super.key, this.avatarUrl, this.localAvatarPath});

  @override
  Widget build(BuildContext context) {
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
                    title: Text(context.l10n.camera),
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
      child: BlocBuilder<ProfileDataCubit, ProfileDataState>(
        builder: (context, state) {
          final isImageUpdating = state.maybeWhen(
            imageUpdateLoading: () => true,
            orElse: () => false,
          );
          final isLoading = state.maybeWhen(
            loading: (load) => load,
            orElse: () => false,
          );

          // لو في error في الرفع، localAvatarPath يتم تجاهله → نعرض آخر avatarUrl
          final displayAvatar = state.maybeWhen<String?>(
            error: (_) => avatarUrl, // في حالة الخطأ، نستخدم الصورة القديمة
            orElse: () => localAvatarPath ?? avatarUrl,
          );

          return Skeletonizer(
            enabled: isLoading || isImageUpdating,
            effect: ShimmerEffect(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.grey.shade100,
            ),
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  width: 125,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(AppDimens.radiusL),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppDimens.radiusL),
                    child: _buildAvatarImage(displayAvatar),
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
        },
      ),
    );
  }

  Widget _buildAvatarImage(String? displayAvatar) {
    final borderRadius = BorderRadius.circular(AppDimens.radiusL);

    if (displayAvatar != null && displayAvatar.isNotEmpty) {
      if (displayAvatar.startsWith("http")) {
        return Image.network(
          displayAvatar,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => const SizedBox(),
        );
      } else {
        return Image.file(
          File(displayAvatar),
          fit: BoxFit.cover,
        );
      }
    }

    return const SizedBox(); // placeholder رمادي في Container
  }
}


