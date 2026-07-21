import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/domain/enum/enum_date_selection_type.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:intl/intl.dart';

class DataSectionRow extends StatefulWidget {
  DataSectionRow({
    required this.onDateChanged,
    this.startDate,
    this.endDate,
    this.visible,
    super.key,
  });

  DateTime? startDate;
  DateTime? endDate;
  bool? visible;

  final void Function({
    DateTime? fromDate,
    DateTime? toDate,
  })
  onDateChanged;

  @override
  State<DataSectionRow> createState() => _DataSectionRowState();
}

class _DataSectionRowState extends State<DataSectionRow> {
  DateSelectionType selectedType = DateSelectionType.none;

  final dateFormat = DateFormat('dd-MM-yyyy');

  // ======================
  // Notify Parent Callback
  // ======================
  void _notifyChange() {
    widget.onDateChanged(
      fromDate: widget.startDate,
      toDate: widget.endDate,
    );
  }

  // =========================
  // Date Picker (Custom Range)
  // =========================
  Future<void> _pickDate({required bool isStart}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        selectedType = DateSelectionType.customRange;

        if (isStart) {
          widget.startDate = picked;
        } else {
          widget.endDate = picked;
        }
      });

      _notifyChange();
    }
  }

  // ===========
  // Quick Dates
  // ===========
  void _selectToday() {
    final now = DateTime.now();

    setState(() {
      selectedType = DateSelectionType.today;
      widget.startDate = now;
      widget.endDate = now;
    });

    _notifyChange();
  }

  void _selectThisWeek() {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));

    setState(() {
      selectedType = DateSelectionType.thisWeek;
      widget.startDate = startOfWeek;
      widget.endDate = endOfWeek;
    });

    _notifyChange();
  }

  void _selectThisMonth() {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    final endOfMonth = DateTime(now.year, now.month + 1, 0);

    setState(() {
      selectedType = DateSelectionType.thisMonth;
      widget.startDate = startOfMonth;
      widget.endDate = endOfMonth;
    });

    _notifyChange();
  }

  void _resetDates() {
    setState(() {
      selectedType = DateSelectionType.none;
      widget.startDate = null;
      widget.endDate = null;
    });

    _notifyChange();
  }

  // ===================
  // Selection Helpers
  // ===================
  bool get isTodaySelected => selectedType == DateSelectionType.today;

  bool get isWeekSelected => selectedType == DateSelectionType.thisWeek;

  bool get isMonthSelected => selectedType == DateSelectionType.thisMonth;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TwoTextRowWidget(
          firstText: context.l10n.period,
          secondText: context.l10n.resetB,
          onTapSecond: _resetDates,
        ),

        const SizedBox(height: 25),

        // =================
        // Custom Date Range
        // =================
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () => _pickDate(isStart: true),
                child: FilterDateField(
                  date: widget.startDate != null
                      ? dateFormat.format(widget.startDate!)
                      : context.l10n.selectDate,
                  label:context.l10n.fromDate,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: GestureDetector(
                onTap: () => _pickDate(isStart: false),
                child: FilterDateField(
                  date: widget.endDate != null
                      ? dateFormat.format(widget.endDate!)
                      : context.l10n.selectDate,
                  label:context.l10n.toDate,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 20),

        // ==========
        // Quick Picks
        // ==========
        Visibility(
          visible: widget.visible ?? true,
          child: Row(
            children: [
              Expanded(
                child: SingleContainerDate(
                  label: context.l10n.todayLabel,
                  isSelected: isTodaySelected,
                  onPressed: _selectToday,
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: SingleContainerDate(
                  label: context.l10n.thisWeek,
                  isSelected: isWeekSelected,
                  onPressed: _selectThisWeek,
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: SingleContainerDate(
                  label: context.l10n.thisMonth,
                  isSelected: isMonthSelected,
                  onPressed: _selectThisMonth,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
