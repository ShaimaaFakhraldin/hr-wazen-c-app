import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/shared/widgets/custom_image.dart';

class AppButton extends Container {
  AppButton({
    Key? key,
    String title = "",
    Color? backgroundColor = AppColors.lightPrimary,
    Color textColor = AppColors.primaryTextLight,
    double fontSize = AppDimens.buttonPadding,
    FontWeight fontWeight = FontWeight.normal,
    double radius = AppDimens.padding10,
    double minWidth = double.infinity,
    double height = 48,
    VoidCallback? onPressed,
    String? icon,
    IconData? fontAwesomeIcon,
    double iconSize = 20,
    bool isActive = true,
    // borderColor = AppColors.hide,
    MainAxisAlignment mainAxisAlignment = MainAxisAlignment.center,
    bool horizontalGradient = true,
    bool gradient = false,
    bool shadow = true,
  }) : super(
         key: key,
         decoration: BoxDecoration(
           border: Border.all(
             color: AppColors.hide,
             style: BorderStyle.solid,
             width: AppDimens.activeBorderWidth,
           ),
           borderRadius: BorderRadius.all(Radius.circular(radius)),
           boxShadow: shadow
               ? [
                   BoxShadow(
                     color: Colors.grey.withOpacity(0.10),
                     blurRadius: 1,
                     spreadRadius: 1,
                     offset: const Offset(0, 1),
                   ),
                 ]
               : [],
         ),
         child: ClipRRect(
           borderRadius: BorderRadius.all(Radius.circular(radius)),
           child: MaterialButton(
             minWidth: minWidth,
             height: height,
             color: gradient
                 ? null
                 : isActive
                 ? backgroundColor
                 : AppColors.boxBorderGray2,
             textColor: isActive ? textColor : AppColors.grayTextTitle,
             onPressed: isActive ? onPressed : () {},
             child: text(
               icon,
               fontAwesomeIcon,
               title,
               fontSize,
               fontWeight,
               iconSize,
               mainAxisAlignment,
               key,
             ),
           ),
         ),
       );

  static Widget text(
    String? icon,
    IconData? fontAwesomeIcon,
    String title,
    double fontSize,
    FontWeight fontWeight,
    double iconSize,
    MainAxisAlignment mainAxisAlignment,
    Key? key,
  ) {
    if (icon == null && fontAwesomeIcon == null) {
      return Text(
        title,
        key: key,
        style: TextStyle(fontSize: fontSize, fontWeight: fontWeight),
      );
    } else {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) appImage(icon, height: iconSize, width: iconSize),
          if (fontAwesomeIcon != null) FaIcon(fontAwesomeIcon, size: iconSize),
          if (icon != null || fontAwesomeIcon != null)
            const SizedBox(width: 8)
          else
            const SizedBox(width: 0),
          Text(
            title,
            style: TextStyle(fontSize: fontSize, fontWeight: fontWeight),
          ),
        ],
      );
    }
  }
}
