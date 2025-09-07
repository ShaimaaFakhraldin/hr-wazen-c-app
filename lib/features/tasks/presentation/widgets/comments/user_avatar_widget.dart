import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';

class UserAvatarWidget extends StatelessWidget {
  const UserAvatarWidget({
    required this.avatarUrl,
    required this.size,
    super.key,
  });
  final String avatarUrl;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.dividerColor,
          width: 1,
        ),
      ),
      child: ClipOval(
        child: Image.network(
          avatarUrl,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) =>
              Icon(Icons.person, size: size),
        ),
      ),
    );
  }
}
