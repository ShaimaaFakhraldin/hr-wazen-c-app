import 'dart:convert';

import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/constants/app_constants.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:hr_wazen/features/owner/add_tasks/presentation/widget/employee_list_widget.dart';
import 'package:hr_wazen/features/owner/add_tasks/presentation/widget/projects_custom_dropDown.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/widgets/filter_date_field.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/get_task_data_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/cubits/owner_timeline_cubit.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/cubits/owner_timeline_state.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/MultiSelectionDropDown.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/alert_department_widget.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/descrption_widget.dart';
import 'package:hr_wazen/features/owner/projects/projects.dart';
import 'package:hr_wazen/features/tasks/data/models/assigned_users_model.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';
import 'package:hr_wazen/features/tasks/domain/enums/task_priority_enum.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/section_builder_card_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/task_section_header_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/duration/task_duration_section_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/info/task_description_section_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/info/task_title_section_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/status/task_status_section_widget.dart';
import 'package:hr_wazen/shared/buttons/primary_button.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/project/secondary_appBar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:intl/intl.dart';
import 'package:hr_wazen/shared/widgets/GenericDropdownWidget.dart';
import 'package:skeletonizer/skeletonizer.dart';

@RoutePage()
class TaskDetailsWidgetScreen extends StatefulWidget {
  const TaskDetailsWidgetScreen({required this.taskId, super.key});
  final int taskId;

  @override
  State<TaskDetailsWidgetScreen> createState() => _TaskDetailsWidgetScreenState();
}

class _TaskDetailsWidgetScreenState extends State<TaskDetailsWidgetScreen> {
  TextEditingController titleController = TextEditingController();
  TextEditingController taskStatusController = TextEditingController();
  TextEditingController priorityController = TextEditingController();
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();
  String? desc;

  @override
  void initState() {
    super.initState();
    context.read<ProjectsCubit>().getTaskDetails(widget.taskId);
  }

  void _populateControllers(TaskModel task) {
    titleController.text = task.name;
    taskStatusController.text = task.stage?.name ?? '';
    priorityController.text = task.priority;
    startDateController.text = task.startDate;
    endDateController.text = task.endDate;
    desc = task.description;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProjectsCubit, ProjectsState>(
      listenWhen: (previous, current) =>
          previous.taskDetails != current.taskDetails,
      listener: (context, state) {
        if (state.taskDetails != null) {
          _populateControllers(state.taskDetails!);
        }
      },
      builder: (context, state) {
        final task = state.taskDetails;
        if (task == null && state.taskDetailsError != null) {
          return Scaffold(
            body: MainScrollBody(
              header: SecondaryAppbar(
                title: context.l10n.taskDetails,
                withMore: false,
              ),
              mainView: Center(child: Text(context.l10n.someErrorOccurred)),
              onRefresh: () async =>
                  context.read<ProjectsCubit>().getTaskDetails(widget.taskId),
            ),
          );
        }
        return Scaffold(
          body: MainScrollBody(
            header: SecondaryAppbar(
              title: context.l10n.taskDetails,
              withMore: false,
            ),
            mainView: Skeletonizer(
              enabled: state.isLoadingTaskDetails,
              child: _buildMainContent(
                context,
                task ?? TaskModel.mock(),
                state.isLoadingTaskDetails,
              ),
            ),
            onRefresh: () async =>
                context.read<ProjectsCubit>().getTaskDetails(widget.taskId),
          ),
        );
      },
    );
  }
  Widget _buildMainContent(
      BuildContext context, TaskModel task, bool isLoading) {

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 35),
          TaskTitleSectionWidget(
            title: context.l10n.taskTitle,
            controller: titleController,
            onEditingComplete: () {},
            isEnable: false,
            isLoading: isLoading,
          ),
          const SizedBox(height: 20),
          InkWell(
            child: TaskDescriptionSectionWidget(
                title: context.l10n.taskDescriptionTitle,
                textDescriptions: desc ??''
            ),
          ),

          const SizedBox(height: 20),
          SectionBuilderCardWidget(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TaskSectionHeader(
                  title: context.l10n.taskStatus,
                  iconPath: Assets.svg.icFlagAlt.path,
                  withDirectionalSvg: false,
                  isLoading: isLoading,
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child:  TaskTitleSectionWidget(
                        title: context.l10n.status,
                        controller: taskStatusController,
                        iconPath: Assets.svg.complatedTask.path,
                        onEditingComplete: () {},
                        isEnable: false,
                        isLoading: isLoading,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: TaskTitleSectionWidget(
                        title: context.l10n.priority,
                        controller: priorityController,
                        iconPath: Assets.svg.complatedTask.path,
                        onEditingComplete: () {},
                        isEnable: false,
                        isLoading: isLoading,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TaskSectionHeader(
              title: context.l10n.taskDuration,
              iconPath: Assets.svg.icClock.path,
              isLoading: isLoading,
            ),
          ),
          const SizedBox(height: 10,),

          /// التاريخ
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                // Row(
                //   children: [
                //     Expanded(child: Text('${context.l10n.startsAt}ⓘ',
                //       style: TextStyle(
                //           color: Color(0xff666666)
                //       ),)),
                //     const SizedBox(width: 10),
                //     Expanded(child: Text('${context.l10n.endsAt}ⓘ',
                //         style: TextStyle(
                //             color: Color(0xff666666)
                //         )))
                //   ],
                // ),
                // const SizedBox(height: 5),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => {},
                        child: FilterDateField(
                          date: startDateController.text
                          ,
                          label: context.l10n.startsAt,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: GestureDetector(
                        child: FilterDateField(
                          date: endDateController.text,
                          label: context.l10n.endsAt,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          /// الموظفين
          ///
          ///
           Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SvgPicture.asset(
                      Assets.svg.notebook.path,
                      width: 20,
                      colorFilter: isLoading
                          ? ColorFilter.mode(
                              context.shimmerColor,
                              BlendMode.srcIn,
                            )
                          : null,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      context.l10n.users,
                      style: context.labelMedium?.copyWith(fontSize: 14,
                          fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
                employeeListWidget(task.assignedUsers)
              ],
          //     title: context.l10n.users,
          //     employees: task.assignedUsers,
          //     onSelectionChanged: (selected) {
          //       _selectedItems = selected;
          //       print('emplye:${_selectedItems}');
          //     },
           ),
           ),
        ],
      ),
    );
  }
}
Widget employeeListWidget( List<AssignedUsersModel> ownerEmployees){
  return ListView.separated(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    itemCount: ownerEmployees.length,
    itemBuilder: (context, index) {
      final emp = ownerEmployees[index];
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xffCBCBDC).withAlpha(50),
          ),
        ),
        child: ListTile(
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: _buildAssignedUserAvatar(emp.avatar, size: 50),
          ),
          title: Text(
           emp.username ,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          // subtitle: Text(
          //   emp.userType ?? '',
          //   style: const TextStyle(fontSize: 12),
          // ),

        ),
      );
    },
    separatorBuilder: (_, __) => SizedBox(height: 8),
  );
}

/// Builds an assigned-user avatar, handling both plain network URLs and
/// base64 `data:image` URIs — the backend returns either shape depending
/// on the source, same as the profile avatar in the shared app bar.
Widget _buildAssignedUserAvatar(String? avatar, {required double size}) {
  if (avatar == null || avatar.isEmpty) {
    return Assets.images.avatar.image(
      width: size,
      height: size,
      fit: BoxFit.cover,
    );
  }

  if (avatar.startsWith('data:image')) {
    try {
      final base64String = avatar.split(',').last;
      return Image.memory(
        base64Decode(base64String),
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Assets.images.avatar.image(
          width: size,
          height: size,
          fit: BoxFit.cover,
        ),
      );
    } catch (_) {
      return Assets.images.avatar.image(
        width: size,
        height: size,
        fit: BoxFit.cover,
      );
    }
  }

  return Image.network(
    avatar,
    width: size,
    height: size,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) => Assets.images.avatar.image(
      width: size,
      height: size,
      fit: BoxFit.cover,
    ),
    loadingBuilder: (context, child, loadingProgress) {
      if (loadingProgress == null) return child;
      return Container(
        width: size,
        height: size,
        color: Colors.grey[200],
        child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
      );
    },
  );
}