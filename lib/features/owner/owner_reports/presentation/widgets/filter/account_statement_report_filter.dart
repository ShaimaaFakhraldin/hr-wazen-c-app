import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/filter_date_field.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/multi_select_filter.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/single_container_date.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/two_text_row_widget.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/alert_department_widget.dart';
import 'package:intl/intl.dart';
class AccountStatementReportFilter extends StatefulWidget {
  const AccountStatementReportFilter({super.key});

  @override
  State<AccountStatementReportFilter> createState() =>
      _AccountStatementReportFilterState();
}

class _AccountStatementReportFilterState
    extends State<AccountStatementReportFilter> {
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

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.screenWidth,
      height: context.screenHeight * 0.84,
      decoration: BoxDecoration(
        color: context.surface,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(AppDimens.sm),
          topRight: Radius.circular(AppDimens.sm),
        ),
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomMultiSelectDropdown(
              title: 'الفروع',
            ),
            CustomDepartmentWidget(
              backgroundColor: context.adaptiveBgColor,

              selectedValue: selectedValue,
              title: 'الحساب', height: 30,
                iconWidget: Container(
                  height: 35,
                  width: 35,
                  decoration: BoxDecoration(
                    color: context.isDarkMode? Colors.white: context.dividerColor,
                    border:Border.all(
                        color: context.isDarkMode ?  Colors.white: Colors.transparent
                    )  ,
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.keyboard_arrow_down,
                      size: 20,
                    ),
                  ),
                ),

              onChanged: (value) {
                setState(() {
                  selectedValue = value!;
                });
              },
              options: options,
            ),
            SizedBox(
              height: 10,
            ),
            Divider(
              color: ThemeColors.multiDropDownColor,
            ),
            SizedBox(
              height: 15,
            ),
            const TwoTextRowWidget(
              firstText: 'الفترة',
              secondText: 'إعادة ضبط',
            ),
            SizedBox(
              height: 20,
            ),
            /// calender section
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'من',
                        style: context.labelMedium?.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 10),
                      GestureDetector(
                        onTap: () => _pickDate(isStart: true),
                        child: FilterDateField(
                          label: "",
                          date: startDate != null
                              ? dateFormat.format(startDate!)
                              : "اختر التاريخ",
                          borderColor: lastPicked == 'start'
                              ? Colors.red
                              : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'إلى',
                        style: context.labelMedium?.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 10),
                      GestureDetector(
                        onTap: () => _pickDate(isStart: false),
                        child: FilterDateField(
                          label: "",
                          date: endDate != null
                              ? dateFormat.format(endDate!)
                              : "اختر التاريخ",
                          borderColor: lastPicked == 'end'
                              ? Colors.red
                              : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimens.pXL),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                SingleContainerDate(
                  label: "اليوم",
                  onPressed: () {},
                ),
                SingleContainerDate(
                  label: "هذا الأسبوع",
                  onPressed: () {},
                ),
                SingleContainerDate(
                  label: "هذا الشهر",
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: AppDimens.pXL),
            Divider(
              color: ThemeColors.multiDropDownColor,
            ),
            SizedBox(
              height: 15,
            ),
            const TwoTextRowWidget(
              firstText: 'مركز التكلفة',
              secondText: 'إعادة ضبط',
            ),
            CustomDepartmentWidget(
              height: 30,
              iconWidget: Container(
                height: 35,
                width: 35,
                decoration: BoxDecoration(
                  color: context.isDarkMode? Colors.white: context.dividerColor,
                  border:Border.all(
                      color: context.isDarkMode ?  Colors.white: Colors.transparent
                  )  ,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Center(
                  child: Icon(
                    Icons.keyboard_arrow_down,
                    size: 20,
                  ),
                ),
              ),
              backgroundColor: context.adaptiveBgColor,
              selectedValue: selectedValue,
              title: '',
              onChanged: (value) {
                setState(() {
                  selectedValue = value!;
                });
              },
              options: options,
            ),
          ],
        ),
      ),
    );
  }
}
