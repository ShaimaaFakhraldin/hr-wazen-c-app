import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/language/presentation/cubit/language_cubit.dart';
import 'package:hr_wazen/features/reports_details/data/model/over_time_details.dart';
import 'package:hr_wazen/features/reports_details/data/model/permission_details.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/over_time_report_details_cubit.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/over_time_report_details_state.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/permission_report_details_cubit.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/permission_report_details_state.dart';
import 'package:hr_wazen/features/reports_details/presentation/dummy/details_data.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/attendance/empty_report_view.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/over_time/empty_over_time_report.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/over_time/over_time_details_card.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/permissions/report_permission_details_card.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';


class OverTimeDetailsList extends StatelessWidget {
  const OverTimeDetailsList({required this.reportModel, super.key});
  final OverTimeDetailsData reportModel;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OverTimeReportDetailsCubit, OverTimeReportDetailsState>(
      builder: (context, state) {
        final cubit = context.watch<OverTimeReportDetailsCubit>();
        final isLoading = state.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );

        final selectedDate = cubit.selectedDate;
        final currentLanguage = context.read<LanguageCubit>().appLanguage;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Center(
              child: Text(
                DateFormat(' d MMMM yyyy ', currentLanguage.toString())
                    .format(selectedDate),
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                  fontSize: AppDimens.fontM,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppDimens.paddingL),
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    if (isLoading)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8.0),
                        child: OverTimeDetailsCard(
                          loading: true, detailsModel: OverTimeDetailsDataOvertimes(),
                     
                        ),
                      )
                    else if (reportModel.overtimes.isEmpty)
                      const EmptyOverTimeReport()
                    else
                      ...reportModel.overtimes.map((detail) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: OverTimeDetailsCard(
                          detailsModel: detail,
                          loading: isLoading,
                        ),
                      )),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}