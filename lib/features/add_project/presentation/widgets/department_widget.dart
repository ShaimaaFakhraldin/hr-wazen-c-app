import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/task_section_header_widget.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/widgets/GenericDropdownWidget.dart';

class DepartmentWidget extends StatelessWidget {
  const DepartmentWidget({
    required this.priority,
    required this.onPriorityChanged,
    super.key, required this.title,
  });

  final String priority;
  final String title;

  final void Function(TaskPriorityEnum?) onPriorityChanged;

  @override
  Widget build(BuildContext context) {
    return SectionBuilderCardWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TaskSectionHeader(
            title: title,
            iconPath: Assets.svg.notebook.path,
            isLoading: false,
          ),
          const SizedBox(
            height: 10,
          ),
          GenericDropdownWidget<TaskPriorityEnum>(
            label: '',
            showLabel: false,
            currentValue: TaskPriorityEnum.getTaskPriority(
              priority,
            ),
            items: TaskPriorityEnum.values,
            hint: context.l10n.choosePriority,
            labelIcon: const Icon(
              Icons.info_outline,
              size: 16,
            ),
            itemBuilder: (TaskPriorityEnum priority) {
              return Text(
                priority.getLocalizedTitle(context),
                style: context.labelSmall?.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  height: 1.60,
                ),
              );
            },
            selectedItemBuilder: (TaskPriorityEnum priority) {
              return Text(
                priority.getLocalizedTitle(context),
                style: context.labelSmall?.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  height: 1.60,
                ),
              );
            },
            onChanged: onPriorityChanged,
          ),
        ],
      ),
    );
  }
}
