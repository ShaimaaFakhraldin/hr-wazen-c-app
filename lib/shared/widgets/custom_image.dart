import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import '../../gen/assets.gen.dart';

Widget appImage(String image,
    {double? height,
      double? width,
      BoxFit scale = BoxFit.contain,
      bool isFromFile = false,
      Color? color}) {
  if (isFromFile == true) {
    return Image.file(
      File(image),
      height: height,
      width: width,
      fit: scale,
    );
  } else if (image.endsWith("svg")) {
    return SvgPicture.asset(
      image,
      height: height,
      width: width,
      fit: scale,
      color: color,
    );
  } else if (image.startsWith("http")) {
    return CachedNetworkImage(
      imageUrl: image,
      height: height,
      width: width,
      fit: scale,
      placeholder: (context, url) => SvgPicture.asset(Assets.images.imgPlaceHolder.path,
          color: AppColors.supportiveMedium, height: 10, width: 10, fit: BoxFit.scaleDown),
      errorWidget: (context, url, error) => SvgPicture.asset(
          Assets.images.imgPlaceHolder.path,
          color: AppColors.supportiveMedium,
          height: 10,
          width: 10,
          fit: BoxFit.scaleDown),
    );
  } else {
    return Image.asset(
      image,
      height: height,
      width: width,
      fit: scale,
      color: color,
    );
  }
}
