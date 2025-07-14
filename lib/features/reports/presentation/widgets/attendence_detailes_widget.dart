import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/date_detailes_row_widget.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/progressBar_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class AttendanceDetailsScreen extends StatelessWidget {
  const AttendanceDetailsScreen({super.key});



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const DateDetailesRowWidget(),
          const SizedBox(height: 16),
          Container(
              padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.containerColor,
                borderRadius: BorderRadius.circular(16),
              ),child: Column(
              children: [
                ProgressbarWidget(label: 'Delay', value: '4 hours',
                    img:Assets.images.progressIcon.path,
                    totalSteps: 100,currentStep:80 ),
                const SizedBox(height: 16,),
                ProgressbarWidget(label:'Absence', value: '15 days',
                    img:Assets.images.criticalDuotone.path,totalSteps: 30,currentStep:19),
                const SizedBox(height: 16,),
                ProgressbarWidget(label: 'Attendance', value: '15 days',
                    img:Assets.images.check.path,totalSteps:30,currentStep:16),

              ])),
        ],
      ),
    );
  }
}