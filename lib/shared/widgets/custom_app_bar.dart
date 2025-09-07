import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    required this.name,
    required this.job,
    this.image = '',
    super.key,
  });
  final String name;
  final String job;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.primary,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).viewPadding.top + 20,
        right: AppDimens.horizontalPadding,
        left: AppDimens.horizontalPadding,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (image == '')
            Assets.images.avatar.image()
          else
            Image.network(
              image,
            ),
          const SizedBox(
            width: AppDimens.padding10,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: AppDimens.fontSize12,
                    color: AppColors.ghostWhite,
                    fontWeight: FontWeight.w500,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  job,
                  style: const TextStyle(
                    fontSize: AppDimens.fontSize10,
                    color: AppColors.ghostWhite,
                    overflow: TextOverflow.ellipsis,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              Container(
                height: AppDimens.padding40,
                width: AppDimens.padding40,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.notificationBorder.withValues(
                      alpha: AppDimens.alpha35,
                    ),
                  ),
                  borderRadius: AppBorders.borderRadiusSm10,
                ),
                child: badges.Badge(
                  badgeContent: const Text(
                    '',
                    style: TextStyle(fontSize: 8),
                  ),
                  position: badges.BadgePosition.topStart(start: 5, top: 0.0),
                  child: Center(
                    child: Assets.images.message1.svg(),
                  ),
                ),
              ),
              const SizedBox(
                width: AppDimens.padding10,
              ),
              Container(
                height: AppDimens.sm,
                width: AppDimens.sm,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.notificationBorder.withValues(
                      alpha: AppDimens.alpha35,
                    ),
                  ),
                  borderRadius: AppBorders.borderRadiusSm10,
                ),
                child: badges.Badge(
                  badgeContent: const Text(
                    '',
                    style: TextStyle(fontSize: 8),
                  ),
                  position: badges.BadgePosition.topStart(start: 8, top: 0.0),
                  child: Center(
                    child: Assets.images.notification1.svg(),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(65); // standard AppBar height
}
