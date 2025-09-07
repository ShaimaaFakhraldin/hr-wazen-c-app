import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/domain/enums/task_status_enum.dart';

class StatusDropdownWidget extends StatelessWidget {
  const StatusDropdownWidget({
    required this.label,
    required this.currentStatus,
    required this.onStatusChanged,
    super.key,
  });
  final String label;
  final TaskStatusEnum currentStatus;
  final void Function(TaskStatusEnum?) onStatusChanged;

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
            child: DropdownButton<TaskStatusEnum>(
              value: currentStatus,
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
              items: TaskStatusEnum.values.map((TaskStatusEnum status) {
                return DropdownMenuItem<TaskStatusEnum>(
                  value: status,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      // color: _getStatusColor(status),
                      borderRadius: BorderRadius.circular(7.60),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          status.getLocalizedTitle(context),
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
              onChanged: onStatusChanged,
              selectedItemBuilder: (BuildContext context) {
                return TaskStatusEnum.values.map<Widget>((
                  TaskStatusEnum status,
                ) {
                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        status.getLocalizedTitle(context),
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
