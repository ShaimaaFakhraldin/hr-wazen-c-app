import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/config/constants/route_paths.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/di/dependencies.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendance_cubit.dart';
import 'package:hr_wazen/features/dashboard/presentation/widgets/start_work_widget.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/owner_timeline_main_view.dart';
import 'package:hr_wazen/features/timeline/presentation/cubits/timeline_cubit.dart';
import 'package:hr_wazen/shared/owner_chart/switch_button_widget.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
import 'package:hr_wazen/features/owner/projects/projects.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/widgets/custom_action_app_bar.dart';
import 'package:hr_wazen/shared/widgets/custom_app_bar.dart';

part 'project_screen_content.dart';
@RoutePage()
class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<ProjectsCubit>()
      ..getTasksCount()
      ..getOwnerTasks()
      ..getTasksSummary(true);
    return Scaffold(
      body: MainScrollBody(
        onRefresh: () async {
          //await context.read<TimelineCubit>().loadTimeLine();
        },
        header: Column(
          children: [
            const CustomAppBar(),
          BlocConsumer<ProjectsCubit, ProjectsState>(
              builder: (context, state) {
                final model = context.read<ProjectsCubit>().tasksCountModel.data;
                return
            CustomActionAppBarWidget(
              statistics: [
                {
                  'number': '${model?.closed??''}',
               //   'unit': context.l10n.project,
                  'label': context.l10n.completedProject,
                },
                 {
                  'number': '${model?.active?? ''}',
              //    'unit': context.l10n.project,
                  'label': context.l10n.currentProjects,
                },
                 {
                  'number': '${model?.notStarted ??''}',
             //     'unit':  context.l10n.project,
                  'label':context.l10n.overdueProjects,
                },
              ],
              onDateSelected:
                  (DateTime selectedDay, DateTime focusedDay) {
                context.read<ProjectsCubit>().getTasksSummary(
                  false,
                  datetime: selectedDay,
                );
              },
            );}, listener: (BuildContext context, ProjectsState state) {  },),
            const SizedBox(
              height: 10,
            ),
            Row(
              children: [
                Expanded(
                  child: StartWorkWidget(
                    needToTransform: true,

                    title: context.l10n.addProject,
                    image: Assets.svg.addCircle.path,
                    onTap: () async {

                      final bool? isAdded = await context.router.pushPath(RoutePaths.addProjectScreen);

                      // إذا كانت النتيجة true، نقوم بتحديث لستة المهام
                      if (isAdded == true) {
                        final cubit = context.read<ProjectsCubit>()
                          ..getOwnerTasks()   // تحديث القائمة
                          ..getTasksCount()   // تحديث أرقام الـ Header
                          ..getTasksSummary(false); //
                      }

                    },
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: StartWorkWidget(
                    title: context.l10n.addTask,
                    image: Assets.svg.addCircle.path,
                    onTap: () async {
                      // ننتظر النتيجة من الشاشة التي ستُغلق
                      final bool? isAdded = await context.router.pushPath(RoutePaths.adTaskScreen);

                      // إذا كانت النتيجة true، نقوم بتحديث لستة المهام
                      if (isAdded == true) {
                        final cubit = context.read<ProjectsCubit>()
                        ..getOwnerTasks()   // تحديث القائمة
                        ..getTasksCount()   // تحديث أرقام الـ Header
                        ..getTasksSummary(false); //
                      }

                    },
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 20,
            ),

            // Main view
          ],
        ),
        mainView: const ProjectScreenContent(),
      ),
    );
  }
}