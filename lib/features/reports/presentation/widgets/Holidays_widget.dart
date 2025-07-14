import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/date_detailes_row_widget.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/progressBar_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class HolidaysWidget extends StatelessWidget {
  const HolidaysWidget({super.key});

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
                ProgressbarWidget(label: 'Holidays', value: '15/20',
                    img:Assets.images.drinkLight.path,
                    totalSteps: 20,currentStep:15 ),


              ])),
        ],
      ),
    );
  }
}

