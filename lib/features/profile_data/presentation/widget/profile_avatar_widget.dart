import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:image_picker/image_picker.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/features/profile_data/presentation/cubit/profile_data_cubit.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class ProfileAvatar extends StatelessWidget {
  final String? avatarUrl;

  const ProfileAvatar({super.key, this.avatarUrl});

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
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              color: const Color(0XffF0F1F1),
              borderRadius: BorderRadius.circular(AppDimens.radiusL),
            ),
            child: _buildAvatarImage(),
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

  Widget _buildAvatarImage() {
    final borderRadius = BorderRadius.circular(AppDimens.radiusL);
    if (avatarUrl != null && avatarUrl!.isNotEmpty) {
      if (avatarUrl!.startsWith("http")) {
        return ClipRRect(
          borderRadius: borderRadius,
          child: Image.network(
            avatarUrl!,
            width: 125,
            height: 120,
            fit: BoxFit.fill,
            errorBuilder: (context, error, stackTrace) {
              return Image.asset(
                Assets.images.editAvatar.path,
                width: 125,
                height: 120,
                fit: BoxFit.fill,
              );
            },
          ),
        );
      } else {
        return ClipRRect(
          borderRadius: borderRadius,
          child: Image.file(
            File(avatarUrl!),
            width: 125,
            height: 120,
            fit: BoxFit.fill,
          ),
        );
      }
    }
    return ClipRRect(
      borderRadius: borderRadius,
      child: Image.asset(
        Assets.images.editAvatar.path,
        width: 125,
        height: 120,
        fit: BoxFit.cover,
      ),
    );
  }
}
