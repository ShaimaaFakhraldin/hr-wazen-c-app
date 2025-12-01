import 'package:flutter/material.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/request_sales_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/alert_department_widget.dart';
import 'package:intl/intl.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/filter_date_field.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/multi_select_filter.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/single_container_date.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/two_text_row_widget.dart';

class ReportFilterWidget extends StatefulWidget {
  final void Function(RequestSalesModel)? onApply;

  const ReportFilterWidget({super.key, this.onApply});

  @override
  State<ReportFilterWidget> createState() => _ReportFilterWidgetState();
}

class _ReportFilterWidgetState extends State<ReportFilterWidget> {
  String selectedValue = "Option 1";
  final List<String> options = ["Option 1", "Option 2", "Option 3"];
  DateTime? startDate;
  DateTime? endDate;
  String? lastPicked;

  final dateFormat = DateFormat('dd-MM-yyyy');

  Future<void> _pickDate({required bool isStart}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isStart
          ? startDate ?? DateTime.now()
          : endDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          startDate = picked;
          lastPicked = 'start';
        } else {
          endDate = picked;
          lastPicked = 'end';
        }
      });
    }
  }

  void _applyFilter() {
    if (widget.onApply != null) {
      final request = RequestSalesModel(
        page: 1,
        perPage: 15,
        fromDate: startDate != null
            ? DateFormat('yyyy-MM-dd').format(startDate!)
            : '',
        toDate: endDate != null
            ? DateFormat('yyyy-MM-dd').format(endDate!)
            : '',
        branchNos: [],
      );
      widget.onApply!(request);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.screenWidth,
      height: context.screenHeight * 0.84,
      decoration: BoxDecoration(
        color: context.surface,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomDepartmentWidget(
                    selectedValue: selectedValue,
                    options: options,
                    title: 'الحساب',
                    onChanged: (v) => setState(() => selectedValue = v!),
                    height: 30,
                    backgroundColor: context.adaptiveBgColor,
                    iconWidget: const Icon(Icons.keyboard_arrow_down),
                  ),
                  const SizedBox(height: 15),
                  CustomMultiSelectDropdown(title: 'الفروع'),
                  const SizedBox(height: 20),
                  const TwoTextRowWidget(
                    firstText: 'الفترة',
                    secondText: 'إعادة ضبط',
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => _pickDate(isStart: true),
                          child: FilterDateField(
                            date: startDate != null
                                ? dateFormat.format(startDate!)
                                : "اختر التاريخ",
                            label: "اختر التاريخ",
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => _pickDate(isStart: false),
                          child: FilterDateField(
                            date: endDate != null
                                ? dateFormat.format(endDate!)
                                : "اختر التاريخ",
                            label: "اختر التاريخ",
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      SingleContainerDate(label: "اليوم", onPressed: () {}),
                      SingleContainerDate(
                        label: "هذا الأسبوع",
                        onPressed: () {},
                      ),
                      SingleContainerDate(label: "هذا الشهر", onPressed: () {}),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: _applyFilter,
              child: const Text("تطبيق"),
            ),
          ),
        ],
      ),
    );
  }
}
