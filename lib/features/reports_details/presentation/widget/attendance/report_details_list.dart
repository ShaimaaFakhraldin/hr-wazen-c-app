import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/features/language/presentation/cubit/language_cubit.dart';
import 'package:hr_wazen/features/reports_details/data/model/attendence_details.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/attendance_report_details_cubit.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/permission_report_details_cubit.dart';
import 'package:hr_wazen/features/reports_details/presentation/dummy/details_data.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/attendance/empty_report_view.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/attendance/report_details_card.dart';
import 'package:hr_wazen/shared/report_details/report_details_model.dart';
import 'package:hr_wazen/shared/widgets/loading_list_view.dart';
import 'package:intl/intl.dart';

class ReportDetailsListScreen extends StatelessWidget {
  const ReportDetailsListScreen({required this.reportModel, super.key});

  final List<AttendenceDetailsDataAttendance> reportModel;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AttendenceReportDetailsCubit>().state;
    final isLoading = state.maybeWhen(
      loading: () => true,
      orElse: () => false,
    );

    final selectedDate = context
        .watch<AttendenceReportDetailsCubit>()
        .selectedDate;
    final currentLanguage = context.read<LanguageCubit>().appLanguage;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Center(
          child: Text(
            DateFormat(
              ' d MMMM yyyy ',
              currentLanguage.toString(),
            ).format(selectedDate),
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: Colors.black,
              fontSize: AppDimens.fL,
            ),
          ),
        ),
        // const SizedBox(height: 16),
        Expanded(
          child: isLoading
              ? const Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimens.x3s,
                  ),
                  child: LoadingListView(
                    child: ReportDetailsCard(
                      loading: true,
                      detailsModel: AttendenceDetailsDataAttendance(),
                    ),
                  ),
                )
              : reportModel.isEmpty
              ? const EmptyReportView()
              : ListView.builder(
                 // shrinkWrap: true,
                 // physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(AppDimens.x3s),
                  itemCount: reportModel.length,
                  itemBuilder: (context, index) {
                    final detail = reportModel[index];
                    return ReportDetailsCard(
                      detailsModel: detail,
                      loading: isLoading,
                    );
                  },
                ),
        ),
      ],
    );
  }
}
