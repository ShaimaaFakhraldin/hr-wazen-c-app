import 'package:awesome_datetime_picker/awesome_datetime_picker.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/section_builder_card_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/task_section_header_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/duration/date_field_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/widgets/date_time_picker_dialog.dart';

class TaskDurationSectionWidget extends StatelessWidget {
  const TaskDurationSectionWidget({
    required this.selectedStartDate,
    required this.selectedEndDate,
    required this.title,
    this.onStartDateSelected,
    this.onEndDateSelected,
    super.key,
  });

  final DateTime? selectedStartDate;
  final String title;
  final DateTime? selectedEndDate;
  final ValueChanged<DateTime>? onStartDateSelected;
  final ValueChanged<DateTime>? onEndDateSelected;

  @override
  Widget build(BuildContext context) {
    return SectionBuilderCardWidget(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TaskSectionHeader(
              title: title,
              iconPath: Assets.svg.icAlert.path,
              isLoading: false,
            ),
            const SizedBox(
              height: 10,
            ),

            Row(
              children: [
                Expanded(
                  child: DateFieldWidget(
                    label: context.l10n.startsAt,
                    value: selectedStartDate != null
                        ? selectedStartDate.toString().toFormattedDate()
                        : context.l10n.none,
                    onTap: () => _pickDate(
                      initialDate: convertDateTimeToAwesomeDateTime(
                        selectedStartDate,
                      ),
                      context: context,
                      onSelected: (date) {
                        onStartDateSelected?.call(convertAwesomeDateTime(date));
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: DateFieldWidget(
                    label: context.l10n.endsAt,
                    value: selectedEndDate != null
                        ? selectedEndDate.toString().toFormattedDate()
                        : context.l10n.none,
                    onTap: () => _pickDate(
                      initialDate: convertDateTimeToAwesomeDateTime(
                        selectedStartDate,
                      ),
                      context: context,
                      onSelected: (date) {
                        onEndDateSelected?.call(convertAwesomeDateTime(date));
                      },
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _pickDate({
    required BuildContext context,
    required ValueChanged<AwesomeDateTime> onSelected,
    AwesomeDateTime? initialDate,
  }) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => DateTimePickerDialog(
        initialDate: initialDate,
        onDateTimeSelected: (awesomeDateTime) {
          onSelected(awesomeDateTime);
        },
      ),
    );
  }
}
