import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';

class TwoTextRowWidget extends StatelessWidget {
  const TwoTextRowWidget({
    required this.firstText,
    required this.secondText,
    super.key,
    this.onTapSecond,
  });

  final String firstText;
  final String secondText;
  final VoidCallback? onTapSecond;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          firstText,
          style: context.labelMedium?.copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
        const Spacer(),
        InkWell(
          onTap: onTapSecond,
          child: Text(
            secondText,
            style: context.labelMedium?.copyWith(
              color: AppColors.lightPrimary,
              fontSize: AppDimens.fL,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
