import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
class TwoTextRowWidget extends StatelessWidget {
  const TwoTextRowWidget({
    required this.firstText,required this.secondText,super.key});
  final String firstText;
  final String secondText;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(firstText,style: context.labelMedium?.copyWith(
            fontSize: AppDimens.fL,
            fontFamily: 'Rubik-Medium',
            fontWeight: FontWeight.w600
        ),),
        const Spacer(),
        Text(secondText,style: context.labelMedium?.copyWith(
            color: AppColors.lightPrimary,
            fontSize: AppDimens.fL,
            fontFamily: 'Rubik-Medium',
            fontWeight: FontWeight.w600
        ),)
      ],
    );
  }
}
