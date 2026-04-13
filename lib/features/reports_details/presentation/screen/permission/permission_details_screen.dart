import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/eventbus/report_details_event.dart';
import 'package:hr_wazen/features/reports/data/enums/reports_type.dart';
import 'package:hr_wazen/features/reports_details/data/model/permission_details.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/permission_report_details_cubit.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/permission_report_details_state.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/permissions/report_permission_details_list.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/widgets/date_selector_widget.dart';
part 'permission_details_screen_content.dart';

@RoutePage()
class PermissionDetailsScreen extends StatelessWidget {
  const PermissionDetailsScreen({super.key, this.month});
  final String? month;

  @override
  Widget build(BuildContext context) {
    final queryParams = context.routeData.queryParams;
    final newMonth = queryParams.get('month');
    return BlocProvider<PermissionReportDetailsCubit>(
      create: (context) =>
          getIt<PermissionReportDetailsCubit>()
            ..fetchReportDetails(ReportType.permissions.value, newMonth.toString(), withLoading: true),
      child: const Scaffold(body: _PermissionDetailsScreenContent()),
    );
  }
}
