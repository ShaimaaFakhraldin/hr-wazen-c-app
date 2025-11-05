import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/core/core.dart';
class SingleContainerDate extends StatelessWidget {
  const SingleContainerDate({required this.label,required this.onPressed,super.key});
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 15),
        width: context.screenWidth*0.28,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.grayBackground
          )
        ),
        child:Center(child: Text(label,style: context.labelMedium?.copyWith(color: Color(0xff555E67)),)),
      ),
    );
  //   return SizedBox(
  //     width: context.screenWidth*0.2,
  //     child: OutlinedButton(
  //       onPressed: onPressed,
  //       style: OutlinedButton.styleFrom(
  //         side: const BorderSide(color: AppColors.grayBackground),
  //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  //       ),
  //       child: Expanded(child: Text(label,style: context.labelMedium,)),
  //     ),
  //   );
  }
}
