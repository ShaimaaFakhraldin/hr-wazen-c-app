import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/language/presentation/cubit/language_cubit.dart';
import 'package:hr_wazen/features/reports_details/data/model/permission_details.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/permission_report_details_cubit.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/permission_report_details_state.dart';
import 'package:hr_wazen/features/reports_details/presentation/dummy/details_data.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/attendance/empty_report_view.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/permissions/report_permission_details_card.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/attendance/report_details_card.dart';
import 'package:hr_wazen/shared/report_details/report_details_model.dart';
import 'package:hr_wazen/shared/widgets/loading_list_view.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';


class PermissionDetailsList extends StatelessWidget {
  const PermissionDetailsList({required this.reportModel, super.key});
  final List<PermissionDetailsData> reportModel;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AttendenceReportDetailsCubit, AttendenceReportDetailsState>(
      builder: (context, state) {
        final cubit = context.watch<AttendenceReportDetailsCubit>();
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
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: PermissionDetailsCard(
                          loading: true,
                          detailsModel: PermissionDetailsData(
                            typeName: '',
                            startTime: '',
                            endTime: '',
                          ),
                        ),
                      )
                    else if (reportModel.isEmpty)
                      const EmptyReportView()
                    else
                      ...reportModel.map((detail) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: PermissionDetailsCard(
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

