import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/di/dependencies.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/attendence_report_details_cubit.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/attendence_report_details_state.dart';
import 'package:hr_wazen/shared/widgets/date_selector_widget.dart';


part 'attendance_report_details_screen_content.dart';
@RoutePage()
class AttendanceReportDetailsScreen extends StatelessWidget {
  const AttendanceReportDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
