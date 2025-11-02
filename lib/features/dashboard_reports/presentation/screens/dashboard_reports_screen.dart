import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendance_cubit.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendence_state.dart';
import 'package:hr_wazen/features/dashboard_reports/presentation/cubits/dashboard_reports_cubit.dart';

import 'package:hr_wazen/features/timeline/timeline.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/widgets/custom_action_app_bar.dart';
import 'package:hr_wazen/shared/widgets/custom_app_bar.dart';
import 'package:hr_wazen/shared/widgets/error_view.dart';

part 'dashboard_reports_content.dart';

@RoutePage()
class DashboardReportsScreen extends StatelessWidget {
  const DashboardReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<DashboardReportsCubit>(
      create: (_) => getIt<DashboardReportsCubit>(),
      child: Scaffold(
        body: MainScrollBody(
          onRefresh: () async {
            // await context.read<DashboardReportsCubit>();
          },
          header: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomAppBar(),
              BlocConsumer<AttendanceCubit, AttendanceState>(
                builder: (context, state) {
                  final model = context
                      .read<AttendanceCubit>()
                      .attendanceSummaryModel;
                  return CustomActionAppBarWidget(
                    statistics: [
                      {
                        'number': '${model.days}',
                        'unit': context.l10n.days,
                        'label': context.l10n.late,
                      },
                      {
                        'number': '${model.delayHours}',
                        'unit': context.l10n.hours,
                        'label': context.l10n.early,
                      },
                      {
                        'number': '${model.absenceDays}',
                        'unit': context.l10n.days,
                        'label': context.l10n.absent,
                      },
                    ],
                    onDateSelected:
                        (DateTime selectedDay, DateTime focusedDay) {
                          context.read<AttendanceCubit>().getAttendSummary(
                            false,
                            datetime: selectedDay,
                          );
                        },
                  );
                },
                listener: (BuildContext context, AttendanceState state) {},
              ),
              const StartWorkSection(),
              const SizedBox(
                height: 10,
              ),

              // Main view
            ],
          ),
          mainView: const _DashboardReportsView(),
        ),
      ),
    );
  }
}

class _DashboardReportsView extends StatelessWidget {
  const _DashboardReportsView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DashboardReportsCubit, DashboardReportsState>(
      listener: (previous, current) {
        current.maybeWhen(
          orElse: () {},
        );
      },

      buildWhen: (previous, current) => current.maybeWhen(
        orElse: () => false,
      ),
      builder: (context, state) {
        return const DashboardReportsContent();
      },
    );
  }
}
