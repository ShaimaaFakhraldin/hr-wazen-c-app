import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/eventbus/report_details_event.dart';
import 'package:hr_wazen/features/reports/data/enums/reports_type.dart';
import 'package:hr_wazen/features/reports_details/data/model/holiday_details.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/holiday_report_details_cubit.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/holiday_report_details_state.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/holidays/holidays_details_list.dart';
import 'package:hr_wazen/features/tasks/domain/enums/task_status_enum.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/widgets/date_selector_widget.dart';

part 'holidays_details_screen_content.dart';

@RoutePage()
class HolidaysDetailsScreen extends StatelessWidget {
  const HolidaysDetailsScreen({super.key, this.month});
  final String?  month;

  @override
  Widget build(BuildContext context) {
    final queryParams = context.routeData.queryParams;
    final newMonth = queryParams.get('month');
    return BlocProvider<HolidayReportDetailsCubit>(
      create: (context) =>
          getIt<HolidayReportDetailsCubit>()..fetchReportDetails(ReportType.holidays.value,newMonth.toString(),withLoading: true),
      child: const Scaffold(body: _HolidaysDetailsScreenContent()),
    );
  }
}
