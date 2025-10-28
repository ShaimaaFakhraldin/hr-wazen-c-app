

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/di/dependencies.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendance_cubit.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/widgets/custom_action_app_bar.dart';
import 'package:hr_wazen/shared/widgets/custom_app_bar.dart';
import 'package:hr_wazen/shared/widgets/error_view.dart';
part 'owner_timeline_content.dart';
@RoutePage()
class OwnerTimelineScreen extends StatelessWidget {
  const OwnerTimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OwnerTimelineCubit>(
      create: (_) => getIt<OwnerTimelineCubit>(),
      child: Scaffold(
        body: MainScrollBody(
          onRefresh: () async {
            //await context.read<TimelineCubit>().loadTimeLine();
          },
          header: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomAppBar(),

                   CustomActionAppBarWidget(
                    statistics: const [
                      {
                        'number': '25',
                        'unit': 'مشروع',
                        'label': 'المشاريع الحالية',
                      },
                      {
                        'number': '250',
                        'unit':'موظف',
                        'label': 'عدد الموظفين',
                      },
                      {
                        'number': '14,475',
                        'unit': ' ريال ',
                        'label': 'إجمالي الإيرادات',
                      },
                    ],
                    onDateSelected:
                        (DateTime selectedDay, DateTime focusedDay) {
                      context.read<AttendanceCubit>().getAttendSummary(
                        false,
                        datetime: selectedDay,
                      );
                    },
                  ),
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


