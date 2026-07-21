import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
class FilterDateField extends StatelessWidget {

  const FilterDateField({required this.label,
    required this.date, this.borderColor,super.key});
  final String label;
  final String date;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: InputDecoration(
          contentPadding: const EdgeInsetsGeometry.symmetric(horizontal: 10),
           labelText: label,
          labelStyle: const TextStyle(
            fontSize: 15,
            color: AppColors.hintGray
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: borderColor ?? AppColors.grayBackground,),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: borderColor ?? AppColors.grayBackground,),
          ),
        suffixIcon: Padding(
          padding: const EdgeInsetsDirectional.only(end: 4.0),
          child: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: context.adaptiveContainerIconColor,
              borderRadius: BorderRadius.circular(7)
            ),
            child: Center(child: Assets.svg.icCalender.svg(width: 15,height: 15,colorFilter: ColorFilter.mode(context.adaptiveText, BlendMode.srcIn))),
          ),
        ),
          suffixIconConstraints: const BoxConstraints(
            minWidth: 39,
            minHeight: 39,
          )
      ),
      child: Text(date, textAlign: TextAlign.center),
    );
  }
}
