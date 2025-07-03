import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppText extends Text {
  AppText(
      {Key? key,
        required String title,
        double? fontSize,
        Color? color,
        FontWeight? fontWeight,
        TextAlign? textAlign,
        int? maxLines,
        TextOverflow? textOverflow,
        String? fontFamily,
        TextStyle? style,
        double? height,
        TextHeightBehavior? textHeightBehavior
      })
      : super(
      title,
      key: key,
      maxLines: maxLines,
      overflow: textOverflow,
      style: style ?? TextStyle(color: color, fontSize: fontSize,fontWeight: fontWeight, height: height,fontFamily: fontFamily ?? "Bahij"),
      textAlign: textAlign,
      textHeightBehavior: textHeightBehavior
  );
}