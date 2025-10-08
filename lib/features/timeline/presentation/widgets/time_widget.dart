import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_borders.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';

class TimeContainer extends StatelessWidget {
  const TimeContainer({
    required this.title,
    required this.startTime,
    required this.endTime,
    super.key,
    this.textColor,
  });

  final String title;
  final String startTime;
  final String endTime;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.38,
      height: 80,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: AppBorders.borderRadiusXl,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor,
            blurRadius: 25,
            spreadRadius: 6,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: AppDimens.f2XL,
              color: textColor ?? AppColors.lightGrayColor,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Text(
              //   startTime,
              //   style: const TextStyle(
              //     fontSize: AppDimens.x3s,
              //     color: AppColors.lightGrayColor,
              //     fontWeight: FontWeight.w400,
              //   ),
              //   textAlign: TextAlign.center,
              // ),
              // // const Text(' / ',style: TextStyle(
              // //     color: Colors.black
              // // ),),
              // Text(
              //   endTime,
              //   style: const TextStyle(
              //     fontSize: AppDimens.x3s,
              //     color: AppColors.lightGrayColor,
              //     fontWeight: FontWeight.w400,
              //   ),
              //   textAlign: TextAlign.center,
              // ),
            ],
          ),
        ],
      ),
    );
  }
}
