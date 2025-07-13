import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/config.dart';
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
          Image.asset(
            widget.image,
          ),
          const SizedBox(width: AppDimens.padding10,),
          SizedBox(
            width: AppDimens.screenWidth(context)*AppDimens.alpha35,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.name,
                  style: const TextStyle(
                    fontSize: AppDimens.fontSize18,
                    color: AppColors.ghostWhite,
                    overflow: TextOverflow.ellipsis
                  ),),
                Text(widget.job,
                  style: const TextStyle(
                      fontSize: AppDimens.fontSize16,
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
          child: Center(child:
          SvgPicture.asset(
            Assets.images.message1.path,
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
          child: Center(
            child:
            SvgPicture.asset(
              Assets.images.notification1.path,
            ),
          ),
        ),
      ],
    );
  }
}

