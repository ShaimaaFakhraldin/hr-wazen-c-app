import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/task_section_header_widget.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/widgets/GenericDropdownWidget.dart';

class TaskStatusSectionWidget extends StatelessWidget {
  const TaskStatusSectionWidget({
    required this.taskModel,
    required this.onStatusChanged,
    required this.onPriorityChanged,
    super.key,
  });

  final TaskModel taskModel;

  final void Function(TaskStatusEnum?) onStatusChanged;
  final void Function(TaskPriorityEnum?) onPriorityChanged;

  @override
  Widget build(BuildContext context) {
    return SectionBuilderCardWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TaskSectionHeader(
            title: 'حالة المهمة',
            iconPath: Assets.svg.icFlagAlt.path,
            withDirectionalSvg: false,
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: GenericDropdownWidget<StagesTaskModel>(
                  label: context.l10n.status,
                  currentValue: taskModel.stage,
                  items: taskModel.project!.stages,
                  // showLabel: false,
                  hint: context.l10n.chooseAStatus,
                  backgroundColor: colorFromHex(taskModel.stage!.color),
                  textColorOnBackground: Colors.white,
                  labelIcon: const Icon(
                    Icons.info_outline,
                    size: AppDimens.x3s,
                  ),
                  itemBuilder: (StagesTaskModel status) {
                    return Text(
                      status.name,
                      style: const TextStyle(
                        color: Color(0xFF666666),
                        fontSize: 13,
                        fontFamily: 'Bahij TheSansArabic',
                        fontWeight: FontWeight.w500,
                        height: 1.60,
                      ),
                    );
                  },
                  selectedItemBuilder: (StagesTaskModel status) {
                    return Text(
                      status.name,
                      style: const TextStyle(
                        color: Color(0xFFFFFFFF),
                        fontSize: 13,
                        fontFamily: 'Bahij TheSansArabic',
                        fontWeight: FontWeight.w500,
                        height: 1.60,
                      ),
                    );
                  },
                  onChanged: (value) {
                    context.read<TasksCubit>().updateTaskStatus(
                      TaskFormRequestModel(
                        stageId: value!.id,
                        taskId: taskModel.id,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: GenericDropdownWidget<TaskPriorityEnum>(
                  label: 'Priority',
                  currentValue: TaskPriorityEnum.getTaskPriority(
                    taskModel.priority,
                  ),
                  items: TaskPriorityEnum.values,
                  hint: 'Choose a priority',
                  labelIcon: const Icon(
                    Icons.info_outline,
                    size: 16,
                    color: AppColors.secondaryText,
                  ),
                  itemBuilder: (TaskPriorityEnum priority) {
                    return Text(
                      priority.getLocalizedTitle(context),
                      style: const TextStyle(
                        color: Color(0xFF666666),
                        fontSize: 13,
                        fontFamily: 'Bahij TheSansArabic',
                        fontWeight: FontWeight.w500,
                        height: 1.60,
                      ),
                    );
                  },
                  selectedItemBuilder: (TaskPriorityEnum priority) {
                    return Text(
                      priority.getLocalizedTitle(context),
                      style: const TextStyle(
                        color: Color(0xFF666666),
                        fontSize: 13,
                        fontFamily: 'Bahij TheSansArabic',
                        fontWeight: FontWeight.w500,
                        height: 1.60,
                      ),
                    );
                  },
                  onChanged: (p) {
                    context.read<TasksCubit>().updateTaskStatus(
                      TaskFormRequestModel(
                        priority: p!.value,
                        taskId: taskModel.id,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
