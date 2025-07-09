import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';


class AppOutlineInputBorder extends OutlineInputBorder {
  AppOutlineInputBorder(
      {Color color = AppColors.primary,
      double width = AppDimens.activeBorderWidth,
      double radius = AppDimens.x4s,
      FocusNode? focusNode,
      bool border = true,
      bool grayBorder = false,
      bool isReadOnly = false})
      : super(
          borderSide: border
              ? BorderSide(
                  color: isReadOnly
                      ? focusNode != null
                          ? focusNode.hasFocus
                              ? AppColors.primary
                              : grayBorder
                                  ? AppColors.boxBorderGray2
                                  : AppColors.boxBorderGray2
                          : AppColors.boxBorderGray2
                      : color,
                  width: 1,
                )
              : BorderSide.none,
          borderRadius: BorderRadius.circular(radius),
        );
}
