import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/routes/app_router.dart';
import 'package:hr_wazen/features/reports/data/models/reports_model.dart';
import 'package:hr_wazen/features/reports_details/presentation/screen/attendance_report_details_screen.dart';

class DateDetailesRowWidget extends StatelessWidget {
 final MonthAttendanceData monthData;
  const DateDetailesRowWidget({super.key,required this.monthData});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          //'June',
          monthData.month,
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        const SizedBox(width: 8),
        Text(
         // '2025',
          monthData.year,
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        const Spacer(),
        InkWell(
          onTap: (){
            context.router.push(const AttendanceReportDetailsRoute());
          },
          child: const Row(
            children: [
              Text(
                'Detailes',
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
              // IconButton(
              //   icon: const Icon(
              //     Icons.arrow_downward_outlined,
              //     color: AppColors.primary,
              //     size: 20,
              //   ),
              //   onPressed: () {},
              // ),
            ],
          ),
        ),
      ],
    );
  }
}
