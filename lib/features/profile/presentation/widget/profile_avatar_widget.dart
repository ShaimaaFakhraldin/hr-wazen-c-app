import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/profile/presentation/cubit/profile_data_cubit.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:image_picker/image_picker.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfileAvatar extends StatefulWidget {
  final String? avatarUrl;
  final String? localAvatarPath;
  final bool isLoading;

  const ProfileAvatar({
    super.key,
    this.avatarUrl,
    this.localAvatarPath,
    this.isLoading = false,
  });

  @override
  State<ProfileAvatar> createState() => _ProfileAvatarState();
}

class _ProfileAvatarState extends State<ProfileAvatar> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showPicker(context),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 125,
            height: 120,
            child: Skeletonizer(
              enabled: widget.isLoading,
              effect: ShimmerEffect(
                baseColor: context.shimmerColor,
                highlightColor: context.shimmerColor,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppDimens.x4s),
                child: _buildAvatarImage(widget.localAvatarPath ?? widget.avatarUrl),
              ),
            ),
          ),
          Positioned(
            bottom: -12,
            right: 4,
            child: Container(
              decoration: BoxDecoration(
                color: context.primary,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(8),
              child: Assets.svg.icEdit.svg(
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

  Widget _buildAvatarImage(String? displayAvatar) {
    if (displayAvatar != null && displayAvatar.isNotEmpty) {
      if (displayAvatar.startsWith("http")) {
        return Image.network(
          displayAvatar,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _placeholder(),
        );
      } else {
        return Image.file(File(displayAvatar), fit: BoxFit.cover);
      }
    }
    return _placeholder();
  }

  Widget _placeholder() => Container(
    color: Colors.grey.shade300,
    child: const Icon(Icons.person, size: 40, color: Colors.white),
  );

  void _showPicker(BuildContext context) {
    final cubit = context.read<ProfileDataCubit>();
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: Text(context.l10n.camera),
              onTap: () {
                Navigator.pop(context);
                // Wait for the bottom sheet to fully dismiss before presenting
                // the native camera picker — required on iPad to avoid crash
                Future.delayed(const Duration(milliseconds: 400), () {
                  if (!mounted) return;
                  cubit.pickImage(ImageSource.camera);
                });
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: Text(context.l10n.gallery),
              onTap: () {
                Navigator.pop(context);
                Future.delayed(const Duration(milliseconds: 400), () {
                  if (!mounted) return;
                  cubit.pickImage(ImageSource.gallery);
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
