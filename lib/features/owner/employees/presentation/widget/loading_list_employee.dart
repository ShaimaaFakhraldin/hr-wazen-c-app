import 'package:flutter/cupertino.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:flutter/material.dart';
Widget employeeLoadingList( BuildContext context){
  return ListView.separated(
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(),
    itemCount: 5,
    itemBuilder: (_, __) => Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xffCBCBDC).withAlpha(50),
        ),
      ),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: context.shimmerColor,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        title: Container(
          height: 14,
          width: 120,
          decoration: BoxDecoration(
            color: context.shimmerColor,
            borderRadius: BorderRadius.circular(10),
          ),
          margin: EdgeInsets.symmetric(vertical: 5),
        ),
        subtitle: Container(
          height: 12,
          width: 80,
          decoration: BoxDecoration(
            color: context.shimmerColor,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    ),
    separatorBuilder: (_, __) => SizedBox(height: 8),
  );
}