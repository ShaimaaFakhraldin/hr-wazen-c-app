import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/core/core.dart';
class SingleContainerDate extends StatelessWidget {
  const SingleContainerDate({required this.label,required this.onPressed,super.key});
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: context.screenWidth*0.28,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: AppColors.grayBackground),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: Text(label,style: context.labelMedium,),
      ),
    );
  }
}
