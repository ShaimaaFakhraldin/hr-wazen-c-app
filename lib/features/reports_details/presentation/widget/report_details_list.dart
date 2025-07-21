import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_constants.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/di/dependencies.dart';
import 'package:hr_wazen/core/eventbus/event_bus_manager.dart';
import 'package:hr_wazen/core/eventbus/report_details_event.dart';
import 'package:hr_wazen/features/language/presentation/cubit/language_cubit.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/attendence_report_details_cubit.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/empty_report_view.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/report_details_card.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/report_details/report_details_model.dart';
import 'package:intl/intl.dart';

class ReportDetailsList extends StatelessWidget {
  const ReportDetailsList({required this.reportModel, super.key});
  final List<ReportDetailsModel> reportModel;

  @override
  Widget build(BuildContext context) {
    if (reportModel.isEmpty) {
      return const EmptyReportView();
    }
    final reportDetailsCubit = getIt<AttendenceReportDetailsCubit>();
   final currentLanguage = context.read<LanguageCubit>().appLanguage;
    return Column(
      children: [
        const SizedBox(height: 20,),
        Text(DateFormat(
          ' d MMMM yyyy ',
          currentLanguage.toString(),
        ).format(reportDetailsCubit.selectedDate),style: const TextStyle(
          fontWeight: FontWeight.w700,
          color: Colors.black,fontSize: AppDimens.fontM
        ),),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(AppDimens.paddingL),
            itemCount: reportModel.length,
            itemBuilder: (context,index){
              final detail =reportModel[index];
              return ReportDetailsCard(detailsModel: detail);
            },
          ),
        ),
      ],
    );
  }
}
