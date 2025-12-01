import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';

class SwitchButton extends StatelessWidget {
  const SwitchButton({required this.context,
    required this.title,
    required this.index,
    required this.selectedIndex,
    required this.onTap,
    super.key});
  final String title;
  final int index;
  final BuildContext context;
  final int? selectedIndex;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    final bool isSelected = selectedIndex == index;
    return GestureDetector(
      onTap:onTap
      ,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        alignment: Alignment.center,
        width: context.screenWidth*0.2,
        // padding: const EdgeInsets.symmetric(horizontal: 18,vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? context.adaptiveBackground: Colors.transparent,
          borderRadius: BorderRadius.circular(40),
          //border: Border.all(color: Colors.white, width: 2),
        ),
        child: Text(
          title,
          style: context.labelMedium?.copyWith(
            color: isSelected ? context.adaptiveText : Colors.white,
            fontSize: AppDimens.fM,
            fontFamily: 'Rubik-Medium',
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}