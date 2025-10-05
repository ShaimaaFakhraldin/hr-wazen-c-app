import 'package:awesome_datetime_picker/awesome_datetime_picker.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/section_builder_card_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/builder/task_section_header_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/duration/date_field_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/widgets/date_time_picker_dialog.dart';

class TaskDurationSectionWidget extends StatefulWidget {
  const TaskDurationSectionWidget({
    required this.selectedStartDate,
    required this.selectedEndDate,
    this.onStartDateSelected,
    this.onEndDateSelected,
    super.key,
  });

  final String selectedStartDate;
  final String selectedEndDate;
  final ValueChanged<DateTime>? onStartDateSelected;
  final ValueChanged<DateTime>? onEndDateSelected;

  @override
  State<TaskDurationSectionWidget> createState() =>
      _TaskDurationSectionWidgetState();
}

class _TaskDurationSectionWidgetState extends State<TaskDurationSectionWidget> {
  late String selectedStartDate;
  late String selectedEndDate;

  @override
  void initState() {
    super.initState();
    selectedStartDate = widget.selectedStartDate;
    selectedEndDate = widget.selectedEndDate;
  }

  @override
  Widget build(BuildContext context) {
    return SectionBuilderCardWidget(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TaskSectionHeader(
              title: 'مدة المهمة',
              iconPath: Assets.svg.icAlert.path,
            ),
            const SizedBox(
              height: 10,
            ),

            Row(
              children: [
                Expanded(
                  child: DateFieldWidget(
                    label: 'تبدأ في',
                    value: selectedStartDate,
                    onTap: () => _pickDate(
                      context,
                      (date) {
                        final da = convertAwesomeDateTime(date);
                        setState(() {
                          selectedStartDate = da.toString().toFormattedDate();
                        });
                        print(_formatDate(date));
                        widget.onStartDateSelected?.call(da);
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: DateFieldWidget(
                    label: 'تنتهي في',
                    value: selectedEndDate,
                    onTap: () => _pickDate(
                      context,
                      (date) {
                        final da = convertAwesomeDateTime(date);
                        setState(() {
                          selectedEndDate = da.toString().toFormattedDate();
                        });
                        widget.onEndDateSelected?.call(da);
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

  void _pickDate(
    BuildContext context,
    ValueChanged<AwesomeDateTime> onSelected,
  ) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => DateTimePickerDialog(
        onDateTimeSelected: (awesomeDateTime) {
          onSelected(awesomeDateTime);
        },
      ),
    );
  }

  DateTime convertAwesomeDateTime(AwesomeDateTime awesome) {
    final year = awesome.date.year;
    final month = awesome.date.month;
    final day = awesome.date.day;
    final hour = awesome.time.hour;
    final minute = awesome.time.minute;

    return DateTime(
      year,
      month,
      day,
      hour,
      minute,
    );
  }

  String _formatDate(AwesomeDateTime awesomeDateTime) {
    final date = awesomeDateTime.date;
    return '${date.day} ${_getMonthName(date.month)},${date.year}';
  }

  String _getMonthName(int month) {
    const months = [
      'يناير',
      'فبراير',
      'مارس',
      'أبريل',
      'مايو',
      'يونيو',
      'يوليو',
      'أغسطس',
      'سبتمبر',
      'أكتوبر',
      'نوفمبر',
      'ديسمبر',
    ];
    return months[month - 1];
  }
}
