 import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
 import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/features/owner/employees/data/models/owner_employees_entity.dart';

 import 'package:hr_wazen/gen/assets.gen.dart';

Widget employeeListWidget( List<OwnerEmployeesEntityDataEmployees> ownerEmployees){
  return ListView.separated(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    itemCount: ownerEmployees.length,
    itemBuilder: (context, index) {
      final emp = ownerEmployees[index];
      return InkWell(
        onTap: (){
          context.router.push(
              EmployeeDetailsRoute(employeeId: int.parse(emp.id.toString()))
          );
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xffCBCBDC).withAlpha(50),
            ),
          ),
          child: ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: (emp.employeeImage != null && emp.employeeImage!.isNotEmpty)
                  ? Image.network(
                emp.employeeImage!,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
                // This handles cases where the URL is invalid or the server returns 404
                errorBuilder: (context, error, stackTrace) => Assets.images.avatar.image(
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
                // Optional: Show a loading spinner while the image downloads
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    width: 50,
                    height: 50,
                    color: Colors.grey[200],
                    child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
                  );
                },
              )
                  : Assets.images.avatar.image(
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
            // trailing:InkWell(
            //   onTap: (){
            //
            //     context.router.push(
            //         EmployeeDetailsRoute(employeeId: int.parse(emp.id.toString()))
            //     );
            //   },
            //   child: const FaIcon(
            //     FontAwesomeIcons
            //         .eye,
            //     size: AppDimens.x3s,
            //   ),
            // ),
          ),
        ),
      );
    },
    separatorBuilder: (_, __) => SizedBox(height: 8),
  );
}