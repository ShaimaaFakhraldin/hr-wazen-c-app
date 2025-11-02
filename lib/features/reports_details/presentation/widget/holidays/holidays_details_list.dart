import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/language/presentation/cubit/language_cubit.dart';
import 'package:hr_wazen/features/reports_details/data/model/holiday_details.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/holiday_report_details_cubit.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/holiday_report_details_state.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/permission_report_details_cubit.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/holidays/empty_holidays_report_view.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/holidays/holidays_details_card.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/permissions/empty_permission_report_view.dart';
import 'package:hr_wazen/shared/widgets/loading_list_view.dart';
import 'package:intl/intl.dart';

class HolidaysDetailsList extends StatelessWidget {
  const HolidaysDetailsList({required this.reportModel, super.key});
  final List<HolidayDetailsData> reportModel;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HolidayReportDetailsCubit, HolidayReportDetailsState>(
      builder: (context, state) {
        final cubit = context.watch<HolidayReportDetailsCubit>();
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
                style: context.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: AppDimens.fL,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppDimens.x3s),
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    if (isLoading)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8.0),
                        child: HolidaysDetailsCard(
                          loading: true,
                          detailsModel: HolidayDetailsData(
                            typeName: '',
                           noteAr: '',
                          ),
                        ),
                      )
                    else if (reportModel.isEmpty)
                      const EmptyReportView()
                    else

                      ...reportModel.map((detail) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: HolidaysDetailsCard(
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
