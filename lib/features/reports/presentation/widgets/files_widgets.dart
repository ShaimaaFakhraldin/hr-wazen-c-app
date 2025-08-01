import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_borders.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/reports/data/models/reports_model.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/flies_list_widget.dart';
import 'package:hr_wazen/shared/widgets/custom_action_app_bar.dart';
import 'package:hr_wazen/shared/widgets/custom_calender_header_widgets.dart';
import 'package:hr_wazen/shared/widgets/date_selector_widget.dart';
import 'package:intl/intl.dart';

class FilesWidgets extends StatelessWidget {
  final List<MonthAttendanceData> data;
  const FilesWidgets({super.key,required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ExpandableCalendarHeaderWidget(title:'files'
              ,backgroundColor: AppColors.primary,),
            const SizedBox(height: AppDimens.fontSize18),
            SizedBox(
                width: context.screenWidth,
                height: context.screenHeight*AppDimens.alpha35,
                child: FilesListWidget(docModel: data)),
          ],
        ),
      ));
  }


}
