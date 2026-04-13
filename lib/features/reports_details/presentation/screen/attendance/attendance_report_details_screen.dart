import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/eventbus/report_details_event.dart';
import 'package:hr_wazen/features/reports_details/data/model/attendence_details.dart';
import 'package:hr_wazen/features/reports_details/data/model/permission_details.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/attendance_report_details_cubit.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/attendance_report_details_state.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/attendance/report_details_list.dart';
import 'package:hr_wazen/features/tasks/domain/enums/task_status_enum.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/report_details/report_details_model.dart';
import 'package:hr_wazen/shared/widgets/date_selector_widget.dart';
import 'package:hr_wazen/features/reports/data/enums/reports_type.dart';

part 'attendance_report_details_screen_content.dart';

@RoutePage()
class AttendanceReportDetailsScreen extends StatelessWidget {
  const AttendanceReportDetailsScreen({super.key, this.month});
  final String? month;
  @override
  Widget build(BuildContext context) {
    final queryParams = context.routeData.queryParams;
    final newMonth = queryParams.get('month');
    return BlocProvider<AttendenceReportDetailsCubit>(
      create: (context) => getIt<AttendenceReportDetailsCubit>()
        ..fetchReportDetails(
          ReportType.attendance.value,
          newMonth.toString(),
          withLoading: true,
        ),
      child: const _AttendanceReportDetailsScreenContent(),
    );
  }
}
