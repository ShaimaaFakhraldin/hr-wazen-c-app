

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/di/dependencies.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendance_cubit.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/widgets/custom_action_app_bar.dart';
import 'package:hr_wazen/shared/widgets/custom_app_bar.dart';
import 'package:hr_wazen/shared/widgets/error_view.dart';
import 'package:skeletonizer/skeletonizer.dart';
part 'owner_timeline_content.dart';
@RoutePage()
class OwnerTimelineScreen extends StatelessWidget {
  const OwnerTimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OwnerTimelineCubit>(
      create: (_) => getIt<OwnerTimelineCubit>()
        ..getOwnerDashboardSummary(true)
        ..getActiveClosedProjects()
        ..getProjectProgress(),
      child: Scaffold(
        body: MainScrollBody(
          onRefresh: () async {
            //await context.read<TimelineCubit>().loadTimeLine();
          },
          header: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomAppBar(),
            BlocConsumer<OwnerTimelineCubit, OwnerTimelineState>(
                builder: (context, state) {
                  final model = state.dashboardSummaryData?.data;

                 return
                  CustomActionAppBarWidget(
                    statistics:  [
                      {
                        'number': '${model?.projects ??''}',
                      //  'unit': context.l10n.project,
                        'label': context.l10n.currentProjects,
                      },
                      {
                        'number':'${model?.employees ??''}',
                       // 'unit':context.l10n.employee,
                        'label': context.l10n.employeesCount,
                      },
                      {
                        'number': '${model?.sales ??''}',
                     //   'unit': context.l10n.sr,
                        'label': context.l10n.sales,
                      },
                    ],
                    onDateSelected:
                        (DateTime selectedDay, DateTime focusedDay) {
                          context.read<OwnerTimelineCubit>().
                          getOwnerDashboardSummary(
                            datetime: selectedDay,
                            false
                          );
                    },
                  );}, listener: (BuildContext context,
                       OwnerTimelineState state) {  },),
              const AddProjectSection(),
              const SizedBox(
                height: 10,
              ),

              // Main view
            ],
          ),
          mainView: const OwnerTimelineContent(),
        ),
      ),
    );
  }
}


