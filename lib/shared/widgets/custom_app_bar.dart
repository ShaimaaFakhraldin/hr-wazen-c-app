import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class CustomAppBar extends AppBar {
   CustomAppBar({
    required this.name,
    required this.job,
    required this.image,
    super.key});
  final String name;
  final String job;
  final String image;

  @override
  State<CustomAppBar> createState() => _CustomAppBarState();
}

class _CustomAppBarState extends State<CustomAppBar> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      actionsPadding: const EdgeInsets.symmetric(
          horizontal: AppDimens.padding20),
      backgroundColor: AppColors.primary,
      title: Row(
        children: [
          if (widget.image == '') Assets.images.avatar.image()
          else Image.network(
            widget.image,
          ),
          const SizedBox(width: AppDimens.padding10,),
          SizedBox(
            width: context.screenWidth*AppDimens.alpha35,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.name,
                  style: const TextStyle(
                    fontSize: AppDimens.fontSize12,
                    color: AppColors.ghostWhite,
                    overflow: TextOverflow.ellipsis
                  ),),
                Text(widget.job,
                  style: const TextStyle(
                      fontSize: AppDimens.fontSize10,
                      color: AppColors.ghostWhite,
                      overflow: TextOverflow.ellipsis,
                  ),)
              ],
            ),
          )
        ],
      ),
      actions: [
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
            badgeContent: const Text('',style: TextStyle(fontSize: 8),),
            position: badges.BadgePosition.topStart(start: 5,top: 0.0),
            child: Center(
              child: Assets.images.message1.svg(),
            ),
          ),
        ),
        const SizedBox(width: AppDimens.padding10,),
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
            badgeContent: const Text('',style: TextStyle(fontSize: 8),),
            position: badges.BadgePosition.topStart(start: 8,top: 0.0),
            child: Center(
              child: Assets.images.notification1.svg(),
            ),
          ),
        ),
      ],
    );
  }
}
