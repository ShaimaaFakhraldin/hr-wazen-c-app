import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/domain/enums/task_priority_enum.dart';

class PriorityDropdownWidget extends StatelessWidget {
  const PriorityDropdownWidget({
    required this.label,
    required this.currentPriority,
    required this.onPriorityChanged,
    super.key,
  });
  final String label;
  final TaskPriorityEnum currentPriority;
  final void Function(TaskPriorityEnum?) onPriorityChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.info_outline,
              color: AppColors.secondaryText,
              size: 16,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColors.secondaryText,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: context.primary.withValues(alpha: 0.19),
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<TaskPriorityEnum>(
              value: currentPriority,
              isDense: true,
              icon: const Icon(
                Icons.keyboard_arrow_down,
                color: Color(0xFF666666),
                size: 16,
              ),
              style: const TextStyle(
                color: Color(0xFF666666),
                fontSize: 16,
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w400,
                height: 1.43,
              ),
              dropdownColor: Colors.white,
              borderRadius: BorderRadius.circular(7.60),
              items: TaskPriorityEnum.values.map((TaskPriorityEnum priority) {
                return DropdownMenuItem<TaskPriorityEnum>(
                  value: priority,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(7.60),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          priority.getLocalizedTitle(context),
                          style: const TextStyle(
                            color: Color(0xFF666666),
                            fontSize: 16,
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.w400,
                            height: 1.43,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
              onChanged: onPriorityChanged,
              selectedItemBuilder: (BuildContext context) {
                return TaskPriorityEnum.values.map<Widget>((
                  TaskPriorityEnum priority,
                ) {
                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        priority.getLocalizedTitle(context),
                        style: const TextStyle(
                          color: Color(0xFF666666),
                          fontSize: 16,
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.w400,
                          height: 1.43,
                        ),
                      ),
                    ],
                  );
                }).toList();
              },
            ),
          ),
        ),
      ],
    );
  }
}
