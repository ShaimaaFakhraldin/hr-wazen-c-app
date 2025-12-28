 import 'package:flutter/material.dart';
 import 'package:flutter_svg/flutter_svg.dart';
import 'package:hr_wazen/features/owner/employees/data/models/owner_employees_entity.dart';

 import 'package:hr_wazen/gen/assets.gen.dart';

Widget employeeListWidget( List<OwnerEmployeesEntityDataEmployees> ownerEmployees){
  return ListView.separated(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    itemCount: ownerEmployees.length,
    itemBuilder: (context, index) {
      final emp = ownerEmployees[index];
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xffCBCBDC).withAlpha(50),
          ),
        ),
        child: ListTile(
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Assets.images.avatar.image(
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
          ),
          title: Text(
            emp.employeeName ?? '',
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          subtitle: Text(
            emp.job?.nameEn ?? '',
            style: const TextStyle(fontSize: 12),
          ),
          trailing: SvgPicture.asset(
            Assets.svg.icMore.path,
          ),
        ),
      );
    },
    separatorBuilder: (_, __) => SizedBox(height: 8),
  );
}