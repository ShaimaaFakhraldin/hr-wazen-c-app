import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/reports/reports.dart';
import 'package:hr_wazen/shared/widgets/custom_calender_header_widgets.dart';

class FilesWidgets extends StatelessWidget {
  const FilesWidgets({super.key, required this.data});
  final List<ReportsDataDataEntity> data;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.x5s,
       // vertical: AppDimens.x5s,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // const ExpandableCalendarHeaderWidget(
          //   title: 'files',
          //   backgroundColor: AppColors.lightPrimary,
          // ),
          const SizedBox(height: AppDimens.f2XL),
           Text(
           context.l10n.files,
            style:const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppDimens.f2XL),
          SizedBox(
            width: context.screenWidth,
            height: context.screenHeight * .4,
            child: FilesListWidget(docModel: data),
          ),
        ],
      ),
    );
  }
}
