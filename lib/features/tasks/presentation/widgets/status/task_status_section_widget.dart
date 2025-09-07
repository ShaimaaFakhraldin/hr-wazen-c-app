import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/task_section_header_widget.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/widgets/GenericDropdownWidget.dart';

class TaskStatusSectionWidget extends StatelessWidget {
  const TaskStatusSectionWidget({
    required this.currentStatus,
    required this.currentPriority,
    required this.onStatusChanged,
    required this.onPriorityChanged,
    super.key,
  });
  final TaskStatusEnum currentStatus;
  final TaskPriorityEnum currentPriority;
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
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            children: [
              Expanded(
                child: GenericDropdownWidget<TaskStatusEnum>(
                  label: 'Status',
                  currentValue: currentStatus,
                  items: TaskStatusEnum.values,
                  hint: 'Choose a status',
                  labelIcon: const Icon(
                    Icons.info_outline,
                    color: AppColors.secondaryText,

                    size: 16,
                  ),
                  itemBuilder: (TaskStatusEnum status) {
                    return Text(
                      status.getLocalizedTitle(context),
                    );
                  },
                  selectedItemBuilder: (TaskStatusEnum status) {
                    return Text(status.getLocalizedTitle(context));
                  },
                  onChanged: onStatusChanged,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: GenericDropdownWidget<TaskPriorityEnum>(
                  label: 'Priority',
                  currentValue: currentPriority,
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
                  onChanged: onPriorityChanged,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
