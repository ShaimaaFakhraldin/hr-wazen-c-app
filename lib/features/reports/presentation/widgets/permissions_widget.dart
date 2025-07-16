import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/features/reports/data/models/reports_model.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/date_detailes_row_widget.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/progressBar_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class PermissionsWidget extends StatelessWidget {
  final List<MonthAttendanceData> data;
  const PermissionsWidget({super.key,required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:  ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 10),
        itemCount: data.length,
        itemBuilder: (context, index) {
          final monthData = data[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DateDetailesRowWidget(monthData: monthData),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  decoration: BoxDecoration(
                    color: AppColors.containerColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      ProgressbarWidget(
                        label: 'Permissions',
                        value: '${monthData.delayValue}',
                        img:Assets.images.permissions.path,
                        totalSteps: monthData.delayTotal,
                        currentStep: monthData.delayCurrent,
                      ),
                      const SizedBox(height: 16),

                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
      // return Scaffold(
      //   backgroundColor: Colors.white,
      //   body: Column(
      //     crossAxisAlignment: CrossAxisAlignment.start,
      //     children: [
      //     //  DateDetailesRowWidget(monthData: data),
      //       const SizedBox(height: 16),
      //       Container(
      //           padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
      //           decoration: BoxDecoration(
      //             color: AppColors.containerColor,
      //             borderRadius: BorderRadius.circular(16),
      //           ),child: Column(
      //           children: [
      //             ProgressbarWidget(label: 'Holidays', value: '15/20',
      //                 img:Assets.images.drinkLight.path,
      //                 totalSteps: 20,currentStep:15 ),
      //
      //
      //           ])),
      //     ],
      //   ),
    );
  }
}
